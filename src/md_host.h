#ifndef MD_HOST_H
#define MD_HOST_H
#include <stdint.h>
#define MD_CELL_COUNT 0x600000u
extern uint32_t md_cells[MD_CELL_COUNT];
extern unsigned char md_rom[4*1024*1024];
extern uint32_t md_rom_size;
extern uint32_t md_toc[102];
extern uint32_t md_disc_sectors;
extern const int16_t md_sine[1024];
extern const int16_t md_fm[];
extern const int16_t md_gauss[512];
extern const int16_t md_sn_gauss[512];
extern const uint8_t md_sn_power[128];
unsigned char md_cart_byte(uint64_t offset);
uint32_t md_cart_le16(uint64_t offset);
uint32_t md_cart_le32(uint64_t offset);
unsigned char md_raw_byte(uint32_t lba, uint32_t offset);
uint32_t md_toc_entry(uint32_t index);
int md_hw_hint(void);
void md_hint(int hw);
/* Optional tracing hooks for scratch debug builds; they vanish from normal builds. */
#ifdef MD_DEBUG
void md_dbg_pc(int cpu, uint32_t pc);
void md_dbg_w(int cpu, uint32_t addr, int size, uint32_t value);
#define MD_DBG_PC(c,p) md_dbg_pc((int)(c),(uint32_t)(p))
#define MD_DBG_W(c,a,s,v) md_dbg_w((int)(c),(uint32_t)(a),(int)(s),(uint32_t)(v))
#else
#define MD_DBG_PC(c,p) ((void)0)
#define MD_DBG_W(c,a,s,v) ((void)0)
#endif
/* Tasks the core hands to the host (see par_begin in the core). By default a task runs inside
   MD_PAR_BEGIN on the calling thread. MD_THREADS runs it on a helper thread instead; MD_PAR_LAZY is a
   single-threaded check build that runs it as late as allowed, which exposes any missing join. */
void md_task(int64_t task, int64_t arg);
#if defined(MD_THREADS) || defined(MD_PAR_LAZY)
void md_par_begin(int task, int arg);
void md_par_join(int task);
#define MD_PAR_BEGIN(t,a) md_par_begin((int)(t),(int)(a))
#define MD_PAR_JOIN(t) md_par_join((int)(t))
#else
#define MD_PAR_BEGIN(t,a) md_task((t),(a))
#define MD_PAR_JOIN(t) ((void)0)
#endif
#endif
