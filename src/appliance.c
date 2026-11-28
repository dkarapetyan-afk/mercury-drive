/* Storage and host ABI only. All console behavior is implemented in Mercury. */
#include "md_host.h"
uint32_t md_cells[0x120000];
unsigned char md_rom[4*1024*1024];
uint32_t md_rom_size;
const int16_t md_sine[1024] = {
#include "sine.inc"
};
extern void md_reset(void);
extern void md_frame(int64_t buttons);
unsigned char *md_cart_ptr(void) { return md_rom; }
uint32_t *md_video_ptr(void) { return md_cells + 0x24000; }
int32_t *md_audio_ptr(void) { return (int32_t *)(md_cells + 0x48000); }
uint32_t *md_debug_ptr(void) { return md_cells; }
int md_load(unsigned length) {
    if (length < 512 || length > sizeof(md_rom)) return 0;
    for (unsigned i = 0; i < 0x120000; i++) md_cells[i] = 0;
    md_rom_size = length;
    md_reset();
    return 1;
}
void md_step(int buttons) { md_frame(buttons & 255); }
