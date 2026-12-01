/* Storage shared by the GameCube module's C runtime and its devices in Mercury. */
#ifndef GC_HOST_H
#define GC_HOST_H
#include <stdint.h>
#define GC_CELL_COUNT  0x900000u     /* device registers, graphics memories, pictures */
#define GC_TIMER_COUNT 16u
#define GC_REAL_COUNT  0x10000u
extern uint32_t gc_cells[GC_CELL_COUNT];
extern int64_t gc_times[GC_TIMER_COUNT];
extern double gc_reals[GC_REAL_COUNT];
extern uint32_t gc_mem[];
int64_t gc_time(void);
void gc_schedule(uint32_t id, int64_t due);
void gc_irq(uint32_t bit, uint32_t on);
void gc_stop(uint32_t code, uint32_t a, uint32_t b);
void gc_set_clock(int64_t ticks);
void gc_dec_due(void);
void gc_run_until(int64_t end);
uint32_t gc_guest_call(uint32_t pc, uint32_t a, uint32_t b, uint32_t c);
int gc_disc_to_mem(uint32_t off, uint32_t len, uint32_t dst);      /* 0: the host has not got it yet, and nothing was written */
void gc_fifo_flush(void);
/* the page's drawing (see gv_flush in gamecube.m) and the disc: in WebAssembly the page provides them */
#ifdef __wasm__
#define GC_IMPORT(n) __attribute__((import_module("env"), import_name(n)))
#else
#define GC_IMPORT(n)
#endif
GC_IMPORT("gc_host_draw") void gc_host_draw(uint32_t mask, uint32_t first_word, uint32_t vertices, uint32_t first_index, uint32_t indices);
GC_IMPORT("gc_host_copy") void gc_host_copy(uint32_t reg);
GC_IMPORT("gc_host_disc") int gc_host_disc(uint32_t off, uint32_t len, uint8_t *dst);
void gc_start_cpu(uint32_t pc);
uint32_t gc_stop_info(uint32_t k);
/* in src/gamecube.m */
void gc_reset(void);
void gc_run_field(void);
void gc_events(int64_t now);
int64_t gc_io_read(int64_t off, int64_t size);
void gc_io_write(int64_t off, int64_t size, int64_t v);
int64_t gc_efb_read(int64_t p);
void gc_efb_write(int64_t p, int64_t v);
void gc_gather(int64_t n);
#endif
