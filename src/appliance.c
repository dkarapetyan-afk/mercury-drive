/* Storage and host ABI only. All console behavior is implemented in Mercury. */
#include "md_host.h"
uint32_t md_cells[MD_CELL_COUNT];
unsigned char md_rom[4*1024*1024];
uint32_t md_rom_size;
uint32_t md_toc[102];
uint32_t md_disc_sectors;
static unsigned char *md_disc_ptr = md_rom;
static uint64_t md_disc_bytes = 0;

typedef int (*md_sector_fn)(uint32_t lba, unsigned char *dst2048);
typedef int (*md_cdda_fn)(uint32_t lba, unsigned char *dst2352);
static md_sector_fn md_stream_sector = 0;
static md_cdda_fn md_stream_cdda = 0;

#define MD_CACHE_SLOTS 128u
static uint32_t md_cache_tag[MD_CACHE_SLOTS];
static unsigned char md_cache_data[MD_CACHE_SLOTS][2048];
static uint32_t md_cdda_tag = 0xffffffffu;
static unsigned char md_cdda_sec[2352];
static uint32_t md_cdda_sample_pos = 0;
static uint32_t md_cdda_prev_start = 0;

const int16_t md_sine[1024] = {
#include "sine.inc"
};
/* Constant tables of the FM sound chip (built by tools/build_core.py). */
const int16_t md_fm[] = {
#include "fm.inc"
};
/* Interpolation weights of the PlayStation sound chip (listed in tools/build_core.py). */
const int16_t md_gauss[512] = {
#include "gauss.inc"
};
/* The Super NES sound chip's interpolation weights and its registers at power-on (listed in tools/build_core.py). */
const int16_t md_sn_gauss[512] = {
#include "sn_gauss.inc"
};
const uint8_t md_sn_power[128] = {
#include "sn_power.inc"
};
extern void md_reset(void);
extern void md_frame(int64_t buttons);

/* Whole 2352-byte sectors, for discs whose sectors carry more than 2048 data bytes (PlayStation
   movie and streamed-audio sectors). In memory the image is either kept raw (md_disc_raw is its
   sector header length: data bytes start there) or held as data bytes only. */
#define MD_RAW_SLOTS 64u
static uint32_t md_raw_tag[MD_RAW_SLOTS];
static unsigned char md_raw_data[MD_RAW_SLOTS][2352];
static uint32_t md_disc_raw = 0;
static uint64_t md_disc_raw_bytes = 0;

static void md_clear_cache(void) {
    for (uint32_t i = 0; i < MD_CACHE_SLOTS; i++) md_cache_tag[i] = 0xffffffffu;
    for (uint32_t i = 0; i < MD_RAW_SLOTS; i++) md_raw_tag[i] = 0xffffffffu;
    md_cdda_tag = 0xffffffffu;
    md_cdda_sample_pos = 0;
    md_cdda_prev_start = 0;
}

static void md_default_toc(uint32_t total_sectors) {
    for (uint32_t i = 0; i < 99; i++) md_toc[i] = 0xffffffffu;
    md_toc[0] = 0x41000096u; /* Track 1: MODE1 data at FAD 150 */
    md_toc[99] = 0x41010000u;
    md_toc[100] = 0x41010000u;
    md_toc[101] = 0x01000000u | ((total_sectors + 150u) & 0xffffffu);
}

unsigned char md_cart_byte(uint64_t offset) {
    if (offset >= md_disc_bytes) return 255;
    if (md_stream_sector) {
        uint32_t lba = (uint32_t)(offset >> 11);
        uint32_t slot = lba & (MD_CACHE_SLOTS - 1u);
        if (md_cache_tag[slot] != lba) {
            if (md_stream_sector(lba, md_cache_data[slot])) md_cache_tag[slot] = lba;
            else return 255;
        }
        return md_cache_data[slot][(uint32_t)offset & 2047u];
    }
    if (md_disc_raw) return md_disc_ptr[(offset >> 11) * 2352u + md_disc_raw + ((uint32_t)offset & 2047u)];
    return md_disc_ptr[offset];
}
/* Two and four bytes of the image, lowest first: straight from memory when the image is whole and in one piece. */
uint32_t md_cart_le16(uint64_t offset) {
    if (!md_stream_sector && !md_disc_raw && offset + 2u <= md_disc_bytes) { const unsigned char *p = md_disc_ptr + offset; return (uint32_t)p[0] | ((uint32_t)p[1] << 8); }
    return (uint32_t)md_cart_byte(offset) | ((uint32_t)md_cart_byte(offset + 1u) << 8);
}
uint32_t md_cart_le32(uint64_t offset) {
    if (!md_stream_sector && !md_disc_raw && offset + 4u <= md_disc_bytes) { const unsigned char *p = md_disc_ptr + offset; return (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24); }
    return md_cart_le16(offset) | (md_cart_le16(offset + 2u) << 16);
}

static unsigned char md_bcd(uint32_t v) { return (unsigned char)(((v / 10u) << 4) | (v % 10u)); }
unsigned char md_raw_byte(uint32_t lba, uint32_t offset) {
    if (offset >= 2352u) return 0;
    if (md_disc_raw) {
        uint64_t at = (uint64_t)lba * 2352u + offset;
        return at < md_disc_raw_bytes ? md_disc_ptr[at] : 0;
    }
    uint32_t slot = lba & (MD_RAW_SLOTS - 1u);
    if (md_raw_tag[slot] != lba) {
        unsigned char *d = md_raw_data[slot];
        if (!(md_stream_cdda && md_stream_cdda(lba, d))) {
            /* Only the data bytes are known: make up the sync pattern, the address and a plain
               data subheader around them. */
            uint32_t f = lba + 150u;
            for (uint32_t i = 0; i < 2352u; i++) d[i] = 0;
            for (uint32_t i = 1; i < 11u; i++) d[i] = 255;
            d[12] = md_bcd(f / 4500u); d[13] = md_bcd((f / 75u) % 60u); d[14] = md_bcd(f % 75u); d[15] = 2;
            d[18] = d[22] = 8;
            for (uint32_t i = 0; i < 2048u; i++) d[24 + i] = md_cart_byte(((uint64_t)lba << 11) + i);
        }
        md_raw_tag[slot] = lba;
    }
    return md_raw_data[slot][offset];
}

uint32_t md_toc_entry(uint32_t index) {
    return index < 102u ? md_toc[index] : 0xffffffffu;
}

unsigned char *md_cart_ptr(void) { return md_rom; }
uint32_t *md_video_ptr(void) { return md_cells + 0x24000; }
/* The picture at the machine's own size. Cells 23 and 63 are its width and height, cell 61 the cells a row is
   stored in (0 means 320). Only the PlayStation keeps it apart from the 320x224 frame. */
uint32_t *md_picture_ptr(void) { return md_cells + (md_cells[55] == 4 ? 0x16b000 : 0x24000); }
int32_t *md_audio_ptr(void) { return (int32_t *)(md_cells + 0x48000); }
uint32_t *md_debug_ptr(void) { return md_cells; }
uint32_t *md_toc_ptr(void) { return md_toc; }

/* The host may say what machine the next image is for (a cartridge without a header that tells): the machine's
   number, or -1 to leave it to the core. It holds for that one load and the resets within it. */
static int md_hw_next, md_hw_now;
void md_hint(int hw) { md_hw_next = hw + 1; }
int md_hw_hint(void) { return md_hw_now; }
static void md_take_hint(void) { md_hw_now = md_hw_next; md_hw_next = 0; }

int md_load(unsigned length) {
    if (length < 512 || length > sizeof(md_rom)) return 0;
    md_take_hint();
    for (unsigned i = 0; i < MD_CELL_COUNT; i++) md_cells[i] = 0;
    md_clear_cache();
    md_stream_sector = 0;
    md_stream_cdda = 0;
    md_disc_ptr = md_rom;
    md_rom_size = length;
    md_disc_bytes = length;
    md_disc_sectors = (length + 2047u) >> 11;
    md_default_toc(md_disc_sectors);
    md_reset();
    return 1;
}

int md_load_disc(md_sector_fn sector_fn, md_cdda_fn cdda_fn, uint32_t total_sectors, int has_custom_toc) {
    if (!sector_fn || total_sectors == 0) return 0;
    for (unsigned i = 0; i < MD_CELL_COUNT; i++) md_cells[i] = 0;
    md_clear_cache();
    md_stream_sector = sector_fn;
    md_stream_cdda = cdda_fn;
    md_disc_raw = 0;
    md_disc_ptr = md_rom;
    md_rom_size = (total_sectors > 2048u) ? (uint32_t)sizeof(md_rom) : total_sectors * 2048u;
    md_disc_sectors = total_sectors;
    md_disc_bytes = (uint64_t)total_sectors * 2048ull;
    if (!has_custom_toc) md_default_toc(total_sectors);
    md_take_hint();
    md_reset();
    return 1;
}

#ifndef __wasm__
/* A large image the caller keeps in memory (a cartridge of many ROM chips): bytes are read straight from it. */
int md_load_blob(const unsigned char *data, uint32_t bytes) {
    if (!data || bytes < 512u) return 0;
    for (unsigned i = 0; i < MD_CELL_COUNT; i++) md_cells[i] = 0;
    md_clear_cache();
    md_stream_sector = 0;
    md_stream_cdda = 0;
    md_disc_raw = 0;
    md_disc_ptr = (unsigned char *)data;
    md_rom_size = bytes;
    md_disc_bytes = bytes;
    md_disc_sectors = (bytes + 2047u) >> 11;
    md_default_toc(md_disc_sectors);
    md_take_hint();
    md_reset();
    return 1;
}
#endif
#ifdef __wasm__
static unsigned char *md_wasm_disc = 0;
static uint32_t md_wasm_cap = 0;
unsigned char *md_alloc_disc(uint32_t bytes) {
    if (bytes > 0x38000000u) return 0;
    if (bytes > md_wasm_cap || !md_wasm_disc) {
        uint32_t pages = (bytes + 65535u) >> 16;
        int prev = __builtin_wasm_memory_grow(0, pages);
        if (prev < 0) return 0;
        md_wasm_disc = (unsigned char *)((uint32_t)prev << 16);
        md_wasm_cap = pages << 16;
    }
    return md_wasm_disc;
}
int md_load_large(uint32_t bytes, int has_custom_toc) {
    if (!md_wasm_disc || bytes < 512u || bytes > md_wasm_cap) return 0;
    for (unsigned i = 0; i < MD_CELL_COUNT; i++) md_cells[i] = 0;
    md_clear_cache();
    md_stream_sector = 0;
    md_stream_cdda = 0;
    md_disc_ptr = md_wasm_disc;
    md_rom_size = bytes;
    md_disc_bytes = bytes;
    md_disc_sectors = (bytes + 2047u) >> 11;
    md_disc_raw = 0;
    /* An image left in raw 2352-byte sectors (it starts with the sector sync pattern). */
    if (bytes >= 2352u && bytes % 2352u == 0 && md_wasm_disc[0] == 0 && md_wasm_disc[1] == 255 && md_wasm_disc[10] == 255 && md_wasm_disc[11] == 0) {
        md_disc_raw = md_wasm_disc[15] == 1 ? 16u : 24u;
        md_disc_raw_bytes = bytes;
        md_disc_sectors = bytes / 2352u;
        md_disc_bytes = (uint64_t)md_disc_sectors * 2048ull;
    }
    if (!has_custom_toc) md_default_toc(md_disc_sectors);
    md_take_hint();
    md_reset();
    return 1;
}
#endif

static void md_mix_cdda_frame(void) {
    if (!md_stream_cdda || (md_cells[55] != 3 && md_cells[55] != 4 && md_cells[55] != 6) || !md_cells[0x49400 + 50]) {
        md_cdda_prev_start = 0;
        return;
    }
    uint32_t start_fad = md_cells[0x49400 + 51];
    uint32_t end_fad = md_cells[0x49400 + 52];
    if (start_fad != md_cdda_prev_start) {
        md_cdda_prev_start = start_fad;
        md_cdda_sample_pos = 0;
    }
    if (end_fad <= start_fad) return;
    int32_t *aud = (int32_t *)(md_cells + 0x48000);
    for (uint32_t i = 0; i < 800u; i++) {
        uint32_t sidx = (md_cdda_sample_pos * 441u) / 480u;
        uint32_t fad = start_fad + (sidx / 588u);
        if (fad >= end_fad) {
            if (md_cells[0x49400 + 53]) {
                md_cdda_sample_pos = 0;
                sidx = 0;
                fad = start_fad;
            } else {
                md_cells[0x49400 + 50] = 0;
                break;
            }
        }
        if (fad >= 150u) {
            uint32_t lba = fad - 150u;
            if (md_cdda_tag != lba) {
                if (md_stream_cdda(lba, md_cdda_sec)) md_cdda_tag = lba;
                else continue;
            }
            uint32_t off = (sidx % 588u) * 4u;
            int16_t l16 = (int16_t)((uint16_t)md_cdda_sec[off] | ((uint16_t)md_cdda_sec[off + 1] << 8));
            int16_t r16 = (int16_t)((uint16_t)md_cdda_sec[off + 2] | ((uint16_t)md_cdda_sec[off + 3] << 8));
            int32_t nl = aud[2u * i] + (l16 >> 1);
            int32_t nr = aud[2u * i + 1u] + (r16 >> 1);
            if (nl > 32767) nl = 32767; else if (nl < -32767) nl = -32767;
            if (nr > 32767) nr = 32767; else if (nr < -32767) nr = -32767;
            aud[2u * i] = nl;
            aud[2u * i + 1u] = nr;
        }
        md_cdda_sample_pos++;
    }
    md_cells[0x49400 + 54] = start_fad + ((md_cdda_sample_pos * 441u) / (480u * 588u));
}

/* Task execution for the core's par_begin / par_join (see md_host.h). */
#if defined(MD_PAR_LAZY)
/* Check build: a task runs only when something waits for it. Output must equal the default build. */
#define MD_TASKS 4
static int md_par_pending[MD_TASKS], md_par_arg[MD_TASKS];
void md_par_join(int t) { if (md_par_pending[t]) { md_par_pending[t] = 0; md_task(t, md_par_arg[t]); } }
void md_par_begin(int t, int a) { md_par_join(t); md_par_arg[t] = a; md_par_pending[t] = 1; }
#elif defined(MD_THREADS)
/* One helper thread per task. Hand-over spins briefly (a task is posted thousands of times a second),
   then the helper sleeps until the next post so an idle emulator does not burn a core. Until a helper
   has reported in, or when none can be had, the task simply runs on the calling thread. */
#include <stdatomic.h>
#define MD_TASKS 4
enum { MD_IDLE = 0, MD_POSTED = 1, MD_ASLEEP = 2 };
static atomic_int md_par_state[MD_TASKS];
static atomic_int md_par_ready[MD_TASKS];
static int md_par_arg[MD_TASKS];
#if defined(__x86_64__) || defined(__i386__)
#define md_relax() __builtin_ia32_pause()
#else
#define md_relax() ((void)0)
#endif
static void md_par_sleep(int t);
static void md_par_wake(int t);
static void md_par_start(int t);
void md_par_worker(int t) {
    unsigned idle = 0;
    atomic_store(&md_par_ready[t], 1);
    for (;;) {
        if (atomic_load_explicit(&md_par_state[t], memory_order_acquire) == MD_POSTED) {
            md_task(t, md_par_arg[t]);
            atomic_store_explicit(&md_par_state[t], MD_IDLE, memory_order_release);
            idle = 0;
        } else if (++idle < 40000u) md_relax();
        else { md_par_sleep(t); idle = 0; }
    }
}
void md_par_begin(int t, int a) {
    if (!atomic_load_explicit(&md_par_ready[t], memory_order_acquire)) { md_par_start(t); md_task(t, a); return; }
    md_par_arg[t] = a;
    if (atomic_exchange_explicit(&md_par_state[t], MD_POSTED, memory_order_acq_rel) == MD_ASLEEP) md_par_wake(t);
}
static void md_par_yield(void);
void md_par_join(int t) {
    unsigned spins = 0;
    while (atomic_load_explicit(&md_par_state[t], memory_order_acquire) == MD_POSTED) {
        if (++spins < 20000u) md_relax();
        else { md_par_yield(); spins = 0; }      /* the helper lost its core: let it run */
    }
}
#ifdef __wasm__
/* The page starts one worker per task; each instantiates this module on the shared memory, moves its
   stack to md_par_stack_top(task) and calls md_par_worker(task). */
static unsigned char md_par_stacks[MD_TASKS][1 << 18];
unsigned char *md_par_stack_top(int t) { return md_par_stacks[t] + sizeof md_par_stacks[t]; }
static void md_par_start(int t) { (void)t; }
static void md_par_sleep(int t) {
    int idle = MD_IDLE;
    if (atomic_compare_exchange_strong(&md_par_state[t], &idle, MD_ASLEEP))
        __builtin_wasm_memory_atomic_wait32((int *)&md_par_state[t], MD_ASLEEP, -1);
}
static void md_par_wake(int t) { __builtin_wasm_memory_atomic_notify((int *)&md_par_state[t], 1); }
static void md_par_yield(void) {}
#else
#include <pthread.h>
#include <sched.h>
#include <unistd.h>
static void md_par_yield(void) { sched_yield(); }
static pthread_mutex_t md_par_mu = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t md_par_cv = PTHREAD_COND_INITIALIZER;
static int md_par_started[MD_TASKS];
static void *md_par_entry(void *p) { md_par_worker((int)(intptr_t)p); return 0; }
static void md_par_start(int t) {
    pthread_t th;
    if (md_par_started[t]) return;
    md_par_started[t] = 1;
    if (sysconf(_SC_NPROCESSORS_ONLN) < 2) return;      /* spinning hand-over needs a second core */
    if (pthread_create(&th, 0, md_par_entry, (void *)(intptr_t)t) == 0) pthread_detach(th);
}
static void md_par_sleep(int t) {
    int idle = MD_IDLE;
    pthread_mutex_lock(&md_par_mu);
    if (atomic_compare_exchange_strong(&md_par_state[t], &idle, MD_ASLEEP))
        while (atomic_load(&md_par_state[t]) == MD_ASLEEP) pthread_cond_wait(&md_par_cv, &md_par_mu);
    pthread_mutex_unlock(&md_par_mu);
}
static void md_par_wake(int t) { (void)t; pthread_mutex_lock(&md_par_mu); pthread_cond_broadcast(&md_par_cv); pthread_mutex_unlock(&md_par_mu); }
#endif
#endif

void md_step(int buttons) {
    md_frame(buttons & 0x3fff);
    md_mix_cdda_frame();
}
