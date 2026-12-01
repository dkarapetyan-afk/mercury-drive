/* Runtime of the GameCube module: the dispatcher around the translated program, the processor's slow paths and
   special registers, storage, and the host's interface. The machine's devices are in src/gamecube.m. */
#include "gc_cpu.h"
#include "gc_host.h"
GcCpu C;
u32 gc_mem[GC_MEM_SIZE / 4u];
u32 gc_cells[GC_CELL_COUNT];
s64 gc_times[GC_TIMER_COUNT];
__attribute__((visibility("default"))) double gc_reals[GC_REAL_COUNT];
s64 gc_now_base; s32 gc_slice;
u32 gc_stop_code, gc_stop_a, gc_stop_b;

extern const u32 gc_func_count, gc_text_lo, gc_text_hi, gc_func_start[];
extern void (*const gc_func[])(void);
void gc_step1(void);
static u16 gc_func_map[0x200000];       /* which translated function holds each word of the program (0: none) */

s64 gc_time(void) { return gc_now_base + (s64)gc_slice - (s64)C.cycles; }
/* End the running slice so that at most left cycles remain of it. */
static void gc_cut(s32 left) { if (C.cycles > left) { gc_slice -= C.cycles - left; C.cycles = left; } }
void gc_schedule(u32 id, s64 due) {
    gc_times[id] = due;
    s64 left = due - gc_time();
    if (left < 0) left = 0;
    if (left < (s64)C.cycles) gc_cut((s32)left);
}
void gc_irq(u32 bit, u32 on) {
    if (on) C.pending |= bit; else C.pending &= ~bit;
    if (C.pending && (C.msr & 0x8000u)) gc_cut(-1);
}
void gc_stop(u32 code, u32 a, u32 b) { if (!gc_stop_code) { gc_stop_code = code; gc_stop_a = a; gc_stop_b = b; } gc_cut(-1); }
void gc_bad(u32 pc, u32 w) { C.pc = pc; gc_stop(1, pc, w); }

/* ---- instruction fetch and dispatch ---- */
u32 gc_fetch(u32 pc) {
    u32 p = pc & 0x3fffffffu;
    if (p < GC_RAM_SIZE) return gc_mem[p >> 2];
    if (pc >= 0xe0000000u && pc < 0xe0004000u) return gc_mem[(GC_LC_BASE + (pc & 0x3fffu)) >> 2];
    gc_stop(2, pc, C.lr); return 0x60000000u;
}
int gc_in_text(u32 pc) { return pc >= gc_text_lo && pc < gc_text_hi && gc_func_map[(pc - gc_text_lo) >> 2] != 0; }
void gc_call(void) {
    u32 pc = C.pc;
    if (pc >= gc_text_lo && pc < gc_text_hi) { u32 k = gc_func_map[(pc - gc_text_lo) >> 2]; if (k) gc_func[k - 1u](); }
}
static void gc_map_functions(void) {
    u32 k, a;
    for (k = 0; k < gc_func_count; k++) {
        u32 s = gc_func_start[k], e = k + 1u < gc_func_count ? gc_func_start[k + 1u] : gc_text_hi;
        for (a = s; a < e; a += 4u) gc_func_map[(a - gc_text_lo) >> 2] = (u16)(k + 1u);
    }
}
static void gc_exception(u32 vector, u32 ret) {
    C.srr0 = ret; C.srr1 = C.msr & 0x87c0ffffu;
    C.msr &= ~0x04ef36u; C.msr = (C.msr & ~1u) | ((C.msr >> 16) & 1u);
    C.pc = vector;
}
void gc_rfi(void) {
    C.msr = (C.msr & ~0x87c0ffffu) | (C.srr1 & 0x87c0ffffu); C.msr &= ~0x40000u; C.pc = C.srr0 & ~3u;
    if (C.pending && (C.msr & 0x8000u)) gc_cut(-1);
}
void gc_sc(u32 next) { gc_exception(0xc00u, next); }
void gc_fpu_off(void) { gc_exception(0x800u, C.pc); }
void gc_mtmsr(u32 v) { C.msr = v; if (C.pending && (v & 0x8000u)) gc_cut(-1); }

#ifdef GC_TRACE
u32 gc_trace[4096], gc_trace_n;
#endif
/* Run until the given time. Devices run between slices, in src/gamecube.m. */
void gc_run_until(s64 end) {
    while (gc_now_base < end && !gc_stop_code) {
        s64 next = end; u32 k;
        for (k = 0; k < GC_TIMER_COUNT; k++) if (gc_times[k] < next) next = gc_times[k];
        if (next > gc_now_base) {
            s64 n = next - gc_now_base;
            gc_slice = C.cycles = (s32)(n > 200000 ? 200000 : n);
            if (C.pending && (C.msr & 0x8000u)) {
                if (C.pending & 1u) gc_exception(0x500u, C.pc);
                else if (C.pending & 2u) { C.pending &= ~2u; gc_exception(0x900u, C.pc); }
            }
            while (C.cycles >= 0) {
#ifdef GC_TRACE
                gc_trace[gc_trace_n++ & 4095u] = C.pc;
#endif
                if (gc_in_text(C.pc)) gc_call(); else gc_interp();
            }
            gc_now_base += (s64)gc_slice - (s64)C.cycles; gc_slice = C.cycles = 0;
        }
        gc_fifo_flush();
        gc_events(gc_now_base);
    }
}
/* Call a guest function on its own (the disc's loader, before the program runs). */
u32 gc_guest_call(u32 pc, u32 a, u32 b, u32 c) {
    u32 n = 0;
    C.r[3] = a; C.r[4] = b; C.r[5] = c; C.lr = 0x8ffffff0u; C.pc = pc;
    C.cycles = gc_slice = 0x7fffffff;
    while (C.pc != 0x8ffffff0u && !gc_stop_code && n++ < 200000000u) { gc_step1(); C.cycles = gc_slice; }
    C.cycles = gc_slice = 0;
    return C.r[3];
}

/* ---- memory outside the fast path ---- */
/* Command bytes are staged at GC_FIFO_BASE: first what is left of an unfinished command (the devices keep its length in cell
   0x140), then what the processor has written since. They go on in pieces of 32 bytes, as the hardware gathers them. */
#define GC_FIFO_LEFT gc_cells[0x140]
static u32 gc_fifo_n;
static inline void gc_fifo_byte(u32 v) { ((u8 *)gc_mem)[(GC_FIFO_BASE + GC_FIFO_LEFT + gc_fifo_n++) ^ 3u] = (u8)v; }
static void gc_fifo_put(u32 size, u32 v) {
    u32 at = GC_FIFO_BASE + GC_FIFO_LEFT + gc_fifo_n;
    if (gc_fifo_n >= 0x10000u) { gc_fifo_flush(); at = GC_FIFO_BASE + GC_FIFO_LEFT + gc_fifo_n; }
    if (size == 4u && !(at & 3u)) { gc_mem[at >> 2] = v; gc_fifo_n += 4u; return; }
    while (size--) gc_fifo_byte(v >> (8u * size));
}
void gc_fifo_flush(void) {
    u32 n = gc_fifo_n & ~31u, tail = gc_fifo_n - n, from, k;
    if (!n) return;
    from = GC_FIFO_BASE + GC_FIFO_LEFT + n;                 /* the last few bytes wait for a full piece */
    gc_fifo_n = 0;
    { u8 keep[32]; for (k = 0; k < tail; k++) keep[k] = ((u8 *)gc_mem)[(from + k) ^ 3u];
      gc_gather((s64)n);
      for (k = 0; k < tail; k++) gc_fifo_byte(keep[k]); }
}
u32 gc_fifo_pending(void) { return gc_fifo_n; }
void gc_fifo_reset(void) { gc_fifo_n = 0; }
static u32 gc_ram8(u32 p) { return ((u8 *)gc_mem)[p ^ 3u]; }
static int gc_plain(u32 ea, u32 *p) {
    u32 top = ea >> 28, q = ea & 0x0fffffffu;
    if ((top == 0x8u || top == 0xcu || top == 0u) && q < GC_RAM_SIZE) { *p = q; return 1; }
    if (ea >= 0xe0000000u && ea < 0xe0004000u) { *p = GC_LC_BASE + (ea & 0x3fffu); return 1; }
    return 0;
}
u32 gc_slow_ld(u32 ea, u32 size) {
    u32 p, v = 0;
    if (gc_plain(ea, &p)) { while (size--) v = (v << 8) | gc_ram8(p++); return v; }
    p = ea & 0x0fffffffu;
    if (((ea >> 28) == 0xcu || (ea >> 28) == 0u) && (p >> 16) == 0x0c00u) {
        if ((p & 0xffffu) < 0x4000u || (p & 0xf000u) == 0x8000u) gc_fifo_flush();
        return (u32)gc_io_read((s64)(p & 0xffffu), (s64)size);
    }
    if ((ea >> 28) == 0xcu && (p >> 24) == 0x08u) { gc_fifo_flush(); return (u32)gc_efb_read((s64)p); }
    gc_stop(3, ea, C.pc); return 0;
}
void gc_slow_st(u32 ea, u32 size, u32 v) {
    u32 p;
    if ((ea & 0xfffff000u) == 0xcc008000u) { gc_fifo_put(size, v); return; }
    if (gc_plain(ea, &p)) { while (size--) { ((u8 *)gc_mem)[p ^ 3u] = (u8)(v >> (8u * size)); p++; } return; }
    p = ea & 0x0fffffffu;
    if (((ea >> 28) == 0xcu || (ea >> 28) == 0u) && (p >> 16) == 0x0c00u) {
        if ((p & 0xf000u) == 0x8000u) { gc_fifo_put(size, v); return; }
        if ((p & 0xffffu) < 0x4000u) gc_fifo_flush();
        gc_io_write((s64)(p & 0xffffu), (s64)size, (s64)v); return;
    }
    if ((ea >> 28) == 0xcu && (p >> 24) == 0x08u) { gc_fifo_flush(); gc_efb_write((s64)p, (s64)v); return; }
    gc_stop(4, ea, C.pc);
}
void gc_dcbz(u32 ea) { u32 k; ea &= ~31u; for (k = 0; k < 32u; k += 4u) ST32(ea + k, 0); }

/* ---- special registers ---- */
static s64 gc_dec_base; static u32 gc_dec_value;
static s64 gc_tb_offset;
static u64 gc_tb(void) { return (u64)(gc_time() / 12 + gc_tb_offset); }
void gc_set_clock(s64 ticks) { gc_tb_offset = ticks - gc_time() / 12; }
u32 gc_mftb(u32 n) { u64 t = gc_tb(); return n == 269u ? (u32)(t >> 32) : (u32)t; }
static void gc_set_dec(u32 v) {
    gc_dec_base = gc_time(); gc_dec_value = v;
    if (v >> 31) { gc_schedule(0, gc_dec_base); gc_times[0] = 0x7fffffffffffffffll; gc_irq(2u, 1u); }
    else { C.pending &= ~2u; gc_schedule(0, gc_dec_base + ((s64)v + 1) * 12); }
}
void gc_dec_due(void) { gc_times[0] = 0x7fffffffffffffffll; gc_irq(2u, 1u); }
u32 gc_mfspr(u32 n) {
    switch (n) {
    case 1: return (C.so << 31) | (C.ca << 29) | C.xer_low;
    case 8: return C.lr;
    case 9: return C.ctr;
    case 22: return gc_dec_value - (u32)((gc_time() - gc_dec_base) / 12);
    case 26: return C.srr0;
    case 27: return C.srr1;
    case 268: case 269: return gc_mftb(n);
    case 287: return 0x00083214u;
    case 912: case 913: case 914: case 915: case 916: case 917: case 918: case 919: return C.gqr[n - 912u];
    case 921: return (C.spr[921] & ~31u) | (gc_fifo_n ? 1u : 0u);
    case 922: return C.spr[922];
    case 923: return C.spr[923] & ~3u;
    case 1017: return C.spr[1017] & ~1u;
    default: return C.spr[n & 1023u];
    }
}
void gc_mtspr(u32 n, u32 v) {
    switch (n) {
    case 1: C.so = v >> 31; C.ca = (v >> 29) & 1u; C.xer_low = v & 0x7fu; break;
    case 8: C.lr = v; break;
    case 9: C.ctr = v; break;
    case 22: gc_set_dec(v); break;
    case 26: C.srr0 = v; break;
    case 27: C.srr1 = v; break;
    case 284: gc_tb_offset += (s64)((gc_tb() & 0xffffffff00000000ull) | v) - (s64)gc_tb(); break;
    case 285: gc_tb_offset += (s64)(((u64)v << 32) | (u32)gc_tb()) - (s64)gc_tb(); break;
    case 912: case 913: case 914: case 915: case 916: case 917: case 918: case 919: C.gqr[n - 912u] = v; break;
    case 921: C.spr[921] = v; gc_fifo_reset(); break;
    case 923:
        C.spr[923] = v;
        if (v & 2u) {                                   /* locked cache transfer: done at once */
            u32 lines = ((C.spr[922] & 31u) << 2) | ((v >> 2) & 3u), m = C.spr[922] & ~31u, l = v & ~31u, k;
            if (!lines) lines = 128u;
            for (k = 0; k < lines * 32u; k += 4u) { if (v & 0x10u) ST32(l + k, LD32(m + k)); else ST32(m + k, LD32(l + k)); }
        }
        break;
    case 1008: C.spr[1008] = v & ~0xc00u; break;        /* the caches' invalidate bits clear themselves */
    default: C.spr[n & 1023u] = v;
    }
}

/* ---- floating point that is more than one operation ---- */
u32 gc_fctiw(double d, int zero) {
    if (d != d) return 0x80000000u;
    if (d >= 2147483648.0) return 0x7fffffffu;
    if (d <= -2147483649.0) return 0x80000000u;
    if (zero || (C.fpscr & 3u) == 1u) return (u32)(s32)d;
    { double t = (double)(s64)d, x = d - t;
      switch (C.fpscr & 3u) {
      case 2: return (u32)(s32)(x > 0.0 ? t + 1.0 : t);
      case 3: return (u32)(s32)(x < 0.0 ? t - 1.0 : t);
      default: if (x > 0.5 || (x == 0.5 && ((s64)t & 1))) t += 1.0; else if (x < -0.5 || (x == -0.5 && ((s64)t & 1))) t -= 1.0;
               return t >= 2147483648.0 ? 0x7fffffffu : (u32)(s32)t; } }
}
/* The estimate instructions interpolate in small tables that are part of the chip. */
static const u16 gc_res_base[32] = {0x3ffc,0x3c1c,0x3875,0x3504,0x31c4,0x2eb1,0x2bc8,0x2904,0x2664,0x23e5,0x2184,0x1f40,0x1d16,0x1b04,0x190a,0x1725,0x1554,0x1396,0x11eb,0x104f,0xec4,0xd48,0xbd7,0xa7c,0x922,0x7df,0x69c,0x56f,0x442,0x328,0x20e,0x106};
static const u16 gc_res_dec[32] = {0x3e1,0x3a7,0x371,0x340,0x313,0x2ea,0x2c4,0x2a0,0x27f,0x261,0x245,0x22a,0x212,0x1fb,0x1e5,0x1d1,0x1be,0x1ac,0x19b,0x18b,0x17c,0x16e,0x15b,0x15b,0x143,0x143,0x12d,0x12d,0x11a,0x11a,0x108,0x106};
double gc_fres(double d) {
    u64 v = gc_bits(d), m = v & 0xfffffffffffffull, s = v & 0x8000000000000000ull; u32 e = (u32)(v >> 52) & 0x7ffu, i;
    if (!e && !m) return gc_dbl(s | 0x7ff0000000000000ull);
    if (e == 0x7ffu) return m ? gc_dbl(v | 0x8000000000000ull) : gc_dbl(s);
    if (e < 895u) return gc_dbl(s | 0x47efffffe0000000ull);
    if (e >= 1149u) return gc_dbl(s);
    i = (u32)(m >> 37);
    m = (u64)(((u32)gc_res_base[i >> 10] << 9) - ((u32)gc_res_dec[i >> 10] * (i & 1023u) + 1u) / 2u) << 29;
    return gc_dbl(s | ((u64)(0x7fdu - e) << 52) | m);
}
static const u16 gc_rsq_base[32] = {0x34fd,0x2f97,0x2aa5,0x2618,0x21e4,0x1dfe,0x1a5c,0x16f8,0x13ca,0x10ce,0xdfe,0xb57,0x8d4,0x673,0x431,0x20b,0x7ff4,0x7852,0x7154,0x6ae4,0x64f2,0x5f6e,0x5a4c,0x5580,0x5102,0x4cca,0x48d0,0x450e,0x4182,0x3e24,0x3af2,0x37e8};
static const u16 gc_rsq_dec[32] = {0x568,0x4f3,0x48d,0x435,0x3e7,0x3a2,0x365,0x32e,0x2fc,0x2d0,0x2a8,0x283,0x261,0x243,0x226,0x20b,0x7a4,0x700,0x670,0x5f2,0x584,0x524,0x4cc,0x47e,0x43a,0x3fa,0x3c2,0x38e,0x35e,0x332,0x30a,0x2e6};
double gc_frsqrte(double d) {
    u64 v = gc_bits(d), m = v & 0xfffffffffffffull, s = v >> 63; s64 e = (s64)((v >> 52) & 0x7ffu); u32 i;
    if (!e && !m) return gc_dbl((s << 63) | 0x7ff0000000000000ull);
    if (e == 0x7ff) return m ? gc_dbl(v | 0x8000000000000ull) : s ? gc_dbl(0x7ff8000000000000ull) : 0.0;
    if (s) return gc_dbl(0x7ff8000000000000ull);
    if (!e) { do { e--; m <<= 1; } while (!(m >> 52)); m &= 0xfffffffffffffull; e++; }
    i = (u32)((((u64)(e & 1) << 52) | m) >> 37);
    m = (u64)(((u32)gc_rsq_base[i >> 11] << 11) - (u32)gc_rsq_dec[i >> 11] * (i & 2047u)) << 26;
    return gc_dbl(((u64)(0x3ff - ((e - 0x3fe + 1) >> 1)) << 52) | m);
}
static double gc_scale(s32 k) { return gc_dbl((u64)(1023 + k) << 52); }
static s32 gc_s6(u32 v) { return (s32)(((v & 63u) ^ 32u)) - 32; }
static double gc_deq(u32 ea, u32 type, double k) {
    switch (type) {
    case 4: return (double)LD8(ea) * k;
    case 5: return (double)LD16(ea) * k;
    case 6: return (double)(s8)LD8(ea) * k;
    case 7: return (double)(s16)LD16(ea) * k;
    default: return LDF(ea);
    }
}
static u32 gc_psq_size(u32 type) { return type == 4u || type == 6u ? 1u : type == 5u || type == 7u ? 2u : 4u; }
double gc_psq_l0(u32 ea, u32 q) { return gc_deq(ea, (q >> 16) & 7u, gc_scale(-gc_s6(q >> 24))); }
double gc_psq_l1(u32 ea, u32 q) { return gc_deq(ea + gc_psq_size((q >> 16) & 7u), (q >> 16) & 7u, gc_scale(-gc_s6(q >> 24))); }
static void gc_quant(u32 ea, u32 type, double k, double v) {
    double lo, hi;
    if (type < 4u) { STF(ea, v); return; }
    v *= k; lo = type == 6u ? -128.0 : type == 7u ? -32768.0 : 0.0; hi = type == 4u ? 255.0 : type == 5u ? 65535.0 : type == 6u ? 127.0 : 32767.0;
    if (!(v > lo)) v = lo;
    if (v > hi) v = hi;
    if (type & 1u) ST16(ea, (u32)(s32)v & 0xffffu); else ST8(ea, (u32)(s32)v & 0xffu);
}
void gc_psq_st(u32 ea, u32 q, u32 w, double x, double y) {
    u32 type = q & 7u; double k = gc_scale(gc_s6(q >> 8));
    gc_quant(ea, type, k, x);
    if (!w) gc_quant(ea + gc_psq_size(type), type, k, y);
}

/* ---- what the devices export with results as pointers ---- */
void gc_io_read_x(s64 off, s64 size, s64 *v); void gc_efb_read_x(s64 p, s64 *v);
s64 gc_io_read(s64 off, s64 size) { s64 v = 0; gc_io_read_x(off, size, &v); return v; }
s64 gc_efb_read(s64 p) { s64 v = 0; gc_efb_read_x(p, &v); return v; }
void gc_start_cpu(u32 pc) {
    C.pc = pc; C.msr = 0x2030u; C.r[1] = 0x816ffff0u; C.r[2] = 0x81465cc0u; C.r[13] = 0x81465320u; C.spr[920] = 0xe0000000u; C.spr[1008] = 0x0011c464u; C.spr[1017] = 0x80000000u; C.fpscr = 4u;
}

#ifdef __wasm__    /* gc_wasm_mem: the compiler may ask for these, and there is no C library here */
void *memset(void *d, int v, __SIZE_TYPE__ n) { u8 *p = d; while (n--) *p++ = (u8)v; return d; }
void *memcpy(void *d, const void *s, __SIZE_TYPE__ n) { u8 *p = d; const u8 *q = s; while (n--) *p++ = *q++; return d; }
void *memmove(void *d, const void *s, __SIZE_TYPE__ n) { u8 *p = d; const u8 *q = s; if (p < q) while (n--) *p++ = *q++; else while (n--) p[n] = q[n]; return d; }
#endif
/* ---- the host ---- */
void gc_clear_all(void) {
    u32 i; __builtin_memset(&C, 0, sizeof C);
    for (i = 0; i < GC_MEM_SIZE / 4u; i++) gc_mem[i] = 0;
    for (i = 0; i < GC_CELL_COUNT; i++) gc_cells[i] = 0;
    for (i = 0; i < GC_TIMER_COUNT; i++) gc_times[i] = 0x7fffffffffffffffll;
    for (i = 0; i < GC_REAL_COUNT; i++) gc_reals[i] = 0.0;
    gc_now_base = 0; gc_slice = 0; gc_fifo_n = 0; gc_stop_code = gc_stop_a = gc_stop_b = 0; gc_tb_offset = 0; gc_dec_base = 0; gc_dec_value = 0x7fffffffu;
    gc_map_functions();
}
#ifndef __wasm__
void gc_host_draw(u32 mask, u32 v, u32 vn, u32 i, u32 n) { (void)mask; (void)v; (void)vn; (void)i; (void)n; }
void gc_host_copy(u32 reg) { (void)reg; }
static int (*gc_disc_fn)(u32, u32, u8 *);
void gc_set_disc(int (*fn)(u32, u32, u8 *)) { gc_disc_fn = fn; }
int gc_host_disc(u32 off, u32 len, u8 *dst) { return gc_disc_fn ? gc_disc_fn(off, len, dst) : 0; }
#endif
static u8 gc_disc_buf[0x20000];
int gc_disc_to_mem(u32 off, u32 len, u32 dst) {
    while (len) {
        u32 n = len < sizeof gc_disc_buf ? len : (u32)sizeof gc_disc_buf, i;
        __builtin_memset(gc_disc_buf, 0, n); if (!gc_host_disc(off, n, gc_disc_buf)) return 0;
        for (i = 0; i < n; i++) ((u8 *)gc_mem)[(dst + i) ^ 3u] = gc_disc_buf[i];
        off += n; dst += n; len -= n;
    }
    return 1;
}
u32 *gc_mem_ptr(void) { return gc_mem; }
u32 *gc_cells_ptr(void) { return gc_cells; }
GcCpu *gc_cpu_ptr(void) { return &C; }
u32 gc_stop_info(u32 k) { return k == 0u ? gc_stop_code : k == 1u ? gc_stop_a : gc_stop_b; }
int gc_boot(void) { gc_clear_all(); gc_reset(); return gc_stop_code == 0; }
int gc_frame(void) { gc_run_field(); return gc_stop_code == 0; }
#ifdef GC_TRACE
u32 *gc_trace_ptr(void) { return gc_trace; } u32 gc_trace_count(void) { return gc_trace_n; }
#endif
