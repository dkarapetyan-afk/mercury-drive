/* The native half of tools/translate_probe.py: the same ten-instruction R3000A loop, interpreted by the core
   and translated at run time to x86-64 machine code that works on the core's own cells. A measurement of what
   the technique could give the native library, not a translator the core uses. x86-64 with mmap only. */
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>
#include <sys/mman.h>
extern unsigned char *md_cart_ptr(void); extern int md_load(unsigned); extern void md_step(int); extern uint32_t *md_debug_ptr(void);
enum { PS = 0x4d0000, RAM = 0x390000, IDLE = PS + 3590 };
static double ms(void) { struct timespec t; clock_gettime(CLOCK_MONOTONIC, &t); return t.tv_sec * 1e3 + t.tv_nsec * 1e-6; }
static int boot(const char *path) { FILE *f = fopen(path, "rb"); if (!f) return 0; unsigned n = (unsigned)fread(md_cart_ptr(), 1, 4 << 20, f); fclose(f); return md_load(n); }
static unsigned char *c; static int n;
static void b1(int v) { c[n++] = (unsigned char)v; }
static void d4(int32_t v) { memcpy(c + n, &v, 4); n += 4; }
static int32_t reg(int r) { return 4 * (PS + r); }
static void get_a(int r) { if (r) { b1(0x8b); b1(0x86); d4(reg(r)); } else { b1(0x31); b1(0xc0); } }          /* eax = guest register (or 0) */
static void get_b(int r) { if (r) { b1(0x8b); b1(0x8e); d4(reg(r)); } else { b1(0x31); b1(0xc9); } }          /* ecx = guest register (or 0) */
static void put_a(int r) { if (r) { b1(0x89); b1(0x86); d4(reg(r)); } }                                       /* guest register = eax */
static void land(int r) { if (r) { b1(0x44); b1(0x89); b1(0x86); d4(reg(r)); } }                              /* guest register = r8d, the load in flight */
static void address(int32_t imm) { b1(0x8d); b1(0x90); d4(imm); b1(0x81); b1(0xe2); d4(0x1ffffc); }           /* edx = (eax + imm) & 0x1ffffc */
/* One instruction: operands are read before a load in flight lands, as the interpreter does. Returns the register a new load is headed for. */
static int body(uint32_t o, int was) {
    int op = o >> 26, rs = (o >> 21) & 31, rt = (o >> 16) & 31, rd = (o >> 11) & 31, sa = (o >> 6) & 31, fn = o & 63; int32_t imm = (int16_t)o;
    get_a(rs); get_b(rt); land(was);
    if (op == 0x23) { address(imm); b1(0x44); b1(0x8b); b1(0x84); b1(0x16); d4(4 * RAM); return rt; }                           /* r8d = [rsi+rdx+RAM] */
    else if (op == 0x2b) { address(imm); b1(0x89); b1(0x8c); b1(0x16); d4(4 * RAM); }                                           /* [rsi+rdx+RAM] = ecx */
    else if (op == 0x09) { b1(0x05); d4(imm); put_a(rt); }
    else if (op == 0x0d) { b1(0x0d); d4(o & 0xffff); put_a(rt); }
    else if (op == 0x0f) { b1(0xb8); d4((int32_t)((o & 0xffff) << 16)); put_a(rt); }
    else if (op == 0 && (fn == 0x21 || fn == 0x23 || fn == 0x24 || fn == 0x25 || fn == 0x26)) { b1(fn == 0x21 ? 0x01 : fn == 0x23 ? 0x29 : fn == 0x24 ? 0x21 : fn == 0x25 ? 0x09 : 0x31); b1(0xc8); put_a(rd); }
    else if (op == 0 && (fn == 0x00 || fn == 0x02 || fn == 0x03)) { b1(0x89); b1(0xc8); b1(0xc1); b1(fn == 0 ? 0xe0 : fn == 2 ? 0xe8 : 0xf8); b1(sa); put_a(rd); }
    else { fprintf(stderr, "instruction not in the prototype: %08x\n", o); exit(2); }
    return 0;
}
typedef int (*block_fn)(int);
static block_fn translate(const uint32_t *loop, int len) {
    c = mmap(0, 4096, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0); n = 0; if (c == MAP_FAILED) return 0;
    b1(0x48); b1(0xbe); uint64_t base = (uint64_t)(uintptr_t)md_debug_ptr(); memcpy(c + n, &base, 8); n += 8;                    /* rsi = the cells */
    int top = n, pending = 0;
    for (int i = 0; i < len - 2; i++) pending = body(loop[i], pending);
    uint32_t br = loop[len - 2]; get_a((br >> 21) & 31); get_b((br >> 16) & 31); land(pending); pending = 0;
    b1(0x39); b1(0xc8); b1(0x41); b1(0x0f); b1((br >> 26) == 5 ? 0x95 : 0x94); b1(0xc1); b1(0x45); b1(0x0f); b1(0xb6); b1(0xc9);  /* r9d = branch taken */
    pending = body(loop[len - 1], 0); land(pending);
    b1(0x83); b1(0xef); b1(len); b1(0x83); b1(0xff); b1(len); b1(0x7c); b1(9);                                                    /* budget -= len; fewer than len left: out */
    b1(0x45); b1(0x85); b1(0xc9); b1(0x0f); b1(0x85); d4(top - (n + 4));                                                         /* taken: round again */
    b1(0x89); b1(0xf8); b1(0xc3);
    if (mprotect(c, 4096, PROT_READ | PROT_EXEC)) return 0;
    return (block_fn)c;
}
int main(int argc, char **argv) {
    if (argc < 2) return 1; char path[1024]; uint32_t *d = md_debug_ptr();
    static const uint32_t loop[10] = { 0x8e080000, 0x26100004, 0x00481021, 0x00621826, 0x000248c0, 0x00025742, 0x012a1025, 0xae03fffc, 0x1611fff7, 0x256b0001 };
    snprintf(path, sizeof path, "%s/bench.iso", argv[1]); if (!boot(path) || d[55] != 4) { fprintf(stderr, "bench.iso did not load as a PlayStation program\n"); return 1; }
    d[IDLE + 1] = 0; for (int i = 0; i < 100; i++) md_step(0);
    uint32_t clock0 = d[IDLE + 5]; double t = ms(); for (int i = 0; i < 400; i++) md_step(0); double run = (ms() - t) / 400, per = (d[IDLE + 5] - clock0) / 400.0;
    for (int i = 0; i < 10; i++) if (d[RAM + ((0x10014 + 4 * i) >> 2)] != loop[i]) { fprintf(stderr, "the loop in the image is not the one translated here\n"); return 1; }
    snprintf(path, sizeof path, "%s/halt.iso", argv[1]); if (!boot(path)) return 1;
    for (int i = 0; i < 100; i++) md_step(0); t = ms(); for (int i = 0; i < 400; i++) md_step(0); double idle = (ms() - t) / 400, ns_i = (run - idle) * 1e6 / per;
    printf("native interpreter: %.3f ms a frame running %.0f instructions; the machine with an idle program: %.3f ms; so %.2f ns an instruction\n", run, per, idle, ns_i);
    t = ms(); block_fn f = translate(loop, 10); double made = ms() - t; if (!f) { fprintf(stderr, "no executable memory\n"); return 1; }
    /* check against a plain C model of the ten instructions, then time */
    for (int pass = 0; pass < 2; pass++) {
        for (int i = 0; i < 4096; i++) d[RAM + 0x40000 + i] = (uint32_t)(i + 1) * 0x9e3779b1u;
        d[PS + 2] = 0; d[PS + 3] = 0x1234; d[PS + 8] = 7; d[PS + 11] = 0; d[PS + 16] = 0x80100000u; d[PS + 17] = 0x80104000u;
        long total = pass ? (long)per * 400 : (4096L * 3 + 100) * 10, left = total; static uint32_t mem[4096]; uint32_t v0 = 0, v1 = 0x1234, t0 = 7, t3 = 0, s0 = 0x80100000u;
        if (!pass) { for (int i = 0; i < 4096; i++) mem[i] = d[RAM + 0x40000 + i];
            for (long k = 0; k < total / 10; k++) { if (s0 == 0x80104000u) s0 = 0x80100000u; uint32_t ld = mem[(s0 - 0x80100000u) >> 2]; s0 += 4; t0 = ld; v0 += t0; v1 ^= v0; v0 = (v0 << 3) | (v0 >> 29); mem[(s0 - 4 - 0x80100000u) >> 2] = v1; t3++; } }
        t = ms(); while (left >= 10) { if (d[PS + 16] == 0x80104000u) d[PS + 16] = 0x80100000u; left = f((int)left); } double el = ms() - t;
        if (!pass) { int same = d[PS + 2] == v0 && d[PS + 3] == v1 && d[PS + 16] == s0 && d[PS + 11] == t3 && d[PS + 8] == t0; for (int i = 0; i < 4096 && same; i++) same = d[RAM + 0x40000 + i] == mem[i];
            printf("translated to x86-64, registers in the core cells: matches the model: %s; %d bytes of code, made in %.3f ms\n", same ? "true" : "FALSE", n, made); if (!same) return 1; }
        else printf("translated to x86-64, registers in the core cells: %.2f ns an instruction (%.1f times the native interpreter)\n", el * 1e6 / total, ns_i / (el * 1e6 / total));
    }
    return 0;
}
