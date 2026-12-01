/* Gekko processor state and memory access for the GameCube module: shared by the translated program
   (written by tools/gc_translate.py), the interpreter made from the same templates, and the runtime. */
#ifndef GC_CPU_H
#define GC_CPU_H
#include <stdint.h>

typedef uint32_t u32; typedef int32_t s32; typedef uint64_t u64; typedef int64_t s64;
typedef uint16_t u16; typedef int16_t s16; typedef uint8_t u8; typedef int8_t s8;

typedef struct {
    u32 r[32];
    double f[32], g[32];        /* the two halves of each floating-point register (ps0, ps1) */
    u32 cr[8];                  /* condition fields: 8 less, 4 greater, 2 equal, 1 overflow */
    u32 pc, lr, ctr, msr, ca, so, xer_low, fpscr;
    s32 cycles;                 /* left in this slice; below zero means return to the dispatcher */
    u32 pending;                /* an interrupt or decrementer exception is waiting for MSR[EE] */
    u32 srr0, srr1, reserve;
    u32 gqr[8];
    u32 spr[1024];
} GcCpu;
extern GcCpu C;

/* Memory: RAM as 32-bit words in the host's own order (a byte is at its address xor 3), then the locked
   cache, the FIFO staging area and the sound RAM. Addresses beyond GC_RAM_SIZE here are this module's own. */
#define GC_RAM_SIZE   0x01800000u
#define GC_LC_BASE    0x02000000u     /* 16 KB locked cache */
#define GC_FIFO_BASE  0x02100000u     /* 1 MB of command bytes waiting to be read */
#define GC_ARAM_BASE  0x03000000u     /* 16 MB sound RAM */
#define GC_MEM_SIZE   0x04000000u
extern u32 gc_mem[GC_MEM_SIZE / 4u];

#ifdef __GNUC__
#define GC_COLD __attribute__((noinline,cold))
#define GC_LIKELY(x) __builtin_expect(!!(x), 1)
#define GC_UNLIKELY(x) __builtin_expect(!!(x), 0)
#else
#define GC_COLD
#define GC_LIKELY(x) (x)
#define GC_UNLIKELY(x) (x)
#endif
static inline u32 gc_ror(u32 v, u32 n) { return (v >> n) | (v << (32u - n)); }
static inline u32 gc_rol(u32 v, u32 n) { n &= 31u; return n ? (v << n) | (v >> (32u - n)) : v; }

GC_COLD u32 gc_slow_ld(u32 ea, u32 size);
GC_COLD void gc_slow_st(u32 ea, u32 size, u32 v);

/* One comparison covers both the range and the alignment: misaligned bits rotate to the top. */
static inline u32 LD32(u32 ea) { u32 i = gc_ror(ea ^ 0x80000000u, 2); return GC_LIKELY(i < GC_RAM_SIZE / 4u) ? gc_mem[i] : gc_slow_ld(ea, 4); }
static inline u32 LD16(u32 ea) { u32 i = gc_ror(ea ^ 0x80000000u, 1); return GC_LIKELY(i < GC_RAM_SIZE / 2u) ? ((u16 *)gc_mem)[i ^ 1u] : gc_slow_ld(ea, 2); }
static inline u32 LD8(u32 ea) { u32 i = ea ^ 0x80000000u; return GC_LIKELY(i < GC_RAM_SIZE) ? ((u8 *)gc_mem)[i ^ 3u] : gc_slow_ld(ea, 1); }
static inline void ST32(u32 ea, u32 v) { u32 i = gc_ror(ea ^ 0x80000000u, 2); if (GC_LIKELY(i < GC_RAM_SIZE / 4u)) gc_mem[i] = v; else gc_slow_st(ea, 4, v); }
static inline void ST16(u32 ea, u32 v) { u32 i = gc_ror(ea ^ 0x80000000u, 1); if (GC_LIKELY(i < GC_RAM_SIZE / 2u)) ((u16 *)gc_mem)[i ^ 1u] = (u16)v; else gc_slow_st(ea, 2, v & 0xffffu); }
static inline void ST8(u32 ea, u32 v) { u32 i = ea ^ 0x80000000u; if (GC_LIKELY(i < GC_RAM_SIZE)) ((u8 *)gc_mem)[i ^ 3u] = (u8)v; else gc_slow_st(ea, 1, v & 0xffu); }
/* Addresses known to be aligned RAM: the stack, and constant addresses of the program's own data. */
static inline u32 SLD32(u32 ea) { return gc_mem[(ea >> 2) & 0x7fffffu]; }
static inline u32 SLD16(u32 ea) { return ((u16 *)gc_mem)[((ea >> 1) & 0xffffffu) ^ 1u]; }
static inline u32 SLD8(u32 ea) { return ((u8 *)gc_mem)[(ea & 0x1ffffffu) ^ 3u]; }
static inline void SST32(u32 ea, u32 v) { gc_mem[(ea >> 2) & 0x7fffffu] = v; }
static inline void SST16(u32 ea, u32 v) { ((u16 *)gc_mem)[((ea >> 1) & 0xffffffu) ^ 1u] = (u16)v; }
static inline void SST8(u32 ea, u32 v) { ((u8 *)gc_mem)[(ea & 0x1ffffffu) ^ 3u] = (u8)v; }

static inline double gc_f2d(u32 v) { float x; __builtin_memcpy(&x, &v, 4); return (double)x; }
static inline u32 gc_d2f(double d) { float x = (float)d; u32 v; __builtin_memcpy(&v, &x, 4); return v; }
static inline u64 gc_bits(double d) { u64 v; __builtin_memcpy(&v, &d, 8); return v; }
static inline double gc_dbl(u64 v) { double d; __builtin_memcpy(&d, &v, 8); return d; }
static inline double LDF(u32 ea) { return gc_f2d(LD32(ea)); }
static inline double SLDF(u32 ea) { return gc_f2d(SLD32(ea)); }
static inline void STF(u32 ea, double d) { ST32(ea, gc_d2f(d)); }
static inline void SSTF(u32 ea, double d) { SST32(ea, gc_d2f(d)); }
static inline double LDD(u32 ea) { u64 h = LD32(ea); return gc_dbl((h << 32) | LD32(ea + 4u)); }
static inline double SLDD(u32 ea) { u64 h = SLD32(ea); return gc_dbl((h << 32) | SLD32(ea + 4u)); }
static inline void STD(u32 ea, double d) { u64 v = gc_bits(d); ST32(ea, (u32)(v >> 32)); ST32(ea + 4u, (u32)v); }
static inline void SSTD(u32 ea, double d) { u64 v = gc_bits(d); SST32(ea, (u32)(v >> 32)); SST32(ea + 4u, (u32)v); }
static inline double gc_sgl(double d) { return (double)(float)d; }

static inline u32 gc_mask(u32 mb, u32 me) { u32 x = 0xffffffffu >> mb, y = 0xffffffffu << (31u - me); return mb <= me ? (x & y) : (x | y); }
static inline u32 gc_clz(u32 v) { return v ? (u32)__builtin_clz(v) : 32u; }
static inline u32 CMPS(u32 a, u32 b) { return ((s32)a < (s32)b ? 8u : (s32)a > (s32)b ? 4u : 2u); }
static inline u32 CMPU(u32 a, u32 b) { return (a < b ? 8u : a > b ? 4u : 2u); }
static inline u32 FCMP(double a, double b) { return a < b ? 8u : a > b ? 4u : a == b ? 2u : 1u; }
static inline u32 gc_crbit(u32 n) { return (C.cr[n >> 2] >> (3u - (n & 3u))) & 1u; }
static inline void gc_crset(u32 n, u32 v) { u32 s = 3u - (n & 3u); C.cr[n >> 2] = (C.cr[n >> 2] & ~(1u << s)) | (v << s); }
static inline u32 gc_mfcr(void) { u32 v = 0, i; for (i = 0; i < 8u; i++) v = (v << 4) | (C.cr[i] & 15u); return v; }
static inline void gc_mtcrf(u32 m, u32 v) { u32 i; for (i = 0; i < 8u; i++) if (m & (0x80u >> i)) C.cr[i] = (v >> (28u - 4u * i)) & 15u; }
static inline u32 gc_divw(u32 a, u32 b) { return b == 0u || (a == 0x80000000u && b == 0xffffffffu) ? ((s32)a < 0 ? 0xffffffffu : 0u) : (u32)((s32)a / (s32)b); }
static inline u32 gc_divwu(u32 a, u32 b) { return b ? a / b : 0u; }
static inline u32 gc_mulhw(u32 a, u32 b) { return (u32)(((s64)(s32)a * (s64)(s32)b) >> 32); }
static inline u32 gc_mulhwu(u32 a, u32 b) { return (u32)(((u64)a * (u64)b) >> 32); }
static inline u32 gc_addc(u32 a, u32 b, u32 c, u32 *ca) { u64 t = (u64)a + b + c; *ca = (u32)(t >> 32); return (u32)t; }
static inline u32 gc_sraw(u32 a, u32 n, u32 *ca) { n &= 63u; if (n > 31u) { *ca = a >> 31; return (u32)((s32)a >> 31); } *ca = ((s32)a < 0 && n && (a << (32u - n))) ? 1u : 0u; return (u32)((s32)a >> n); }

u32 gc_mfspr(u32 n); void gc_mtspr(u32 n, u32 v);
u32 gc_mftb(u32 n); void gc_mtmsr(u32 v); void gc_rfi(void); void gc_sc(u32 next);
void gc_fpu_off(void); void gc_dcbz(u32 ea); void gc_bad(u32 pc, u32 w);
u32 gc_fctiw(double d, int zero); double gc_fres(double d); double gc_frsqrte(double d);
GC_COLD double gc_psq_l0(u32 ea, u32 q); GC_COLD double gc_psq_l1(u32 ea, u32 q); GC_COLD void gc_psq_st(u32 ea, u32 q, u32 w, double x, double y);
void gc_call(void);             /* run the translated function that holds C.pc (or nothing when there is none) */
void gc_interp(void);           /* interpret from C.pc until translated code can take over */
#endif
