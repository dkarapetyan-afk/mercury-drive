#ifndef MD_HOST_H
#define MD_HOST_H
#include <stdint.h>
extern uint32_t md_cells[0x120000];
extern unsigned char md_rom[4*1024*1024];
extern uint32_t md_rom_size;
extern const int16_t md_sine[1024];
#endif
