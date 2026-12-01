"""Dedicated Sega CD, Sega 32X, and Sega Saturn hardware verification suite."""
import argparse, hashlib, json, math, struct, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from verify import frequency, digest_native, wasm_digest


class M68KAsm:
    def __init__(self):
        self.buf = bytearray()

    def w(self, *vals):
        for v in vals:
            self.buf.extend(struct.pack('>H', v & 0xffff))

    def l(self, *vals):
        for v in vals:
            self.buf.extend(struct.pack('>I', v & 0xffffffff))

    def move_sr(self, v): self.w(0x46fc, v)
    def moveb(self, v, a): self.w(0x13fc, v & 0xff); self.l(a)
    def movew(self, v, a): self.w(0x33fc, v & 0xffff); self.l(a)
    def movel(self, v, a): self.w(0x23fc); self.l(v, a)
    def moveal(self, an, v): self.w(0x207c | (an << 9)); self.l(v)
    def movewd(self, dn, v): self.w(0x303c | (dn << 9), v)
    def addql(self, an, imm): self.w(0x5088 | ((imm & 7) << 9) | an)
    def bra_self(self): self.w(0x60fe)


class SH2Asm:
    def __init__(self, origin=0):
        self.origin = origin
        self.buf = bytearray()
        self.fixups = []
        self.labels = {}

    @property
    def pc(self):
        return self.origin + len(self.buf)

    def label(self, name):
        self.labels[name] = self.pc

    def w(self, op):
        self.buf.extend(struct.pack('>H', op & 0xffff))

    def movi(self, n, imm): self.w(0xe000 | (n << 8) | (imm & 0xff))
    def addi(self, n, imm): self.w(0x7000 | (n << 8) | (imm & 0xff))
    def movr(self, m, n): self.w(0x6003 | (n << 8) | (m << 4))
    def addr(self, m, n): self.w(0x300c | (n << 8) | (m << 4))
    def movwl(self, n, a): self.w(0x6001 | (n << 8) | (a << 4))
    def movll(self, n, a): self.w(0x6002 | (n << 8) | (a << 4))
    def movws(self, m, n): self.w(0x2001 | (n << 8) | (m << 4))
    def movls(self, m, n): self.w(0x2002 | (n << 8) | (m << 4))
    def movbs(self, m, n): self.w(0x2000 | (n << 8) | (m << 4))
    def shll(self, n): self.w(0x4000 | (n << 8))
    def shlr8(self, n): self.w(0x4019 | (n << 8))
    def shlr16(self, n): self.w(0x4029 | (n << 8))
    def extub(self, m, n): self.w(0x600c | (n << 8) | (m << 4))
    def extuw(self, m, n): self.w(0x600d | (n << 8) | (m << 4))
    def cmpeq(self, m, n): self.w(0x3000 | (n << 8) | (m << 4))
    def tst(self, m, n): self.w(0x2008 | (n << 8) | (m << 4))
    def dt(self, n): self.w(0x4010 | (n << 8))
    def nop(self): self.w(0x0009)
    def sleep(self): self.w(0x001b)

    def bt(self, name):
        disp = (self.labels[name] - (self.pc + 4)) >> 1
        assert -128 <= disp <= 127
        self.w(0x8900 | (disp & 0xff))

    def bf(self, name):
        disp = (self.labels[name] - (self.pc + 4)) >> 1
        assert -128 <= disp <= 127
        self.w(0x8b00 | (disp & 0xff))

    def bra(self, name):
        disp = (self.labels[name] - (self.pc + 4)) >> 1
        assert -2048 <= disp <= 2047
        self.w(0xa000 | (disp & 0xfff))
        self.nop()

    def movl_lit(self, n, val):
        idx = len(self.buf)
        self.fixups.append((idx, self.pc, n, val))
        self.w(0xd000 | (n << 8))

    def finish(self):
        while len(self.buf) % 4:
            self.nop()
        lit_base = self.pc
        lit_map = {}
        for idx, pc0, n, val in self.fixups:
            if val not in lit_map:
                lit_map[val] = lit_base + 4 * len(lit_map)
            addr = lit_map[val]
            disp = (addr - ((pc0 & 0xfffffffc) + 4)) >> 2
            assert 0 <= disp <= 255
            struct.pack_into('>H', self.buf, idx, 0xd000 | (n << 8) | disp)
        for val in lit_map:
            self.buf.extend(struct.pack('>I', val & 0xffffffff))
        return bytes(self.buf)


def build_cd_probe(path):
    iso = bytearray(20 * 2048)
    iso[0:14] = b'SEGADISCSYSTEM'
    struct.pack_into('>II', iso, 0x30, 0x0800, 0x0800)
    struct.pack_into('>II', iso, 0x40, 0x1000, 0x2000)
    iso[16 * 2048:16 * 2048 + 7] = b'\x01CD001\x01'

    main = M68KAsm()
    main.move_sr(0x2700)
    for c in (0x9f, 0xbf, 0xdf, 0xff):
        main.moveb(c, 0x00c00011)
    main.movew(0x0000, 0x00a12002)
    main.movew(0x0001, 0x00a12000)
    main.bra_self()
    struct.pack_into('>II', iso, 0x0800, 0x00fffe00, 0x00000200)
    iso[0x0800 + 0x200:0x0800 + 0x200 + len(main.buf)] = main.buf

    # Sub-CPU program at cd_prg[0..] (loaded from ISO 0x1000..0x3000)
    pcm_tbl = bytearray(1028)
    for i in range(1024):
        s = round(120 * math.sin(2 * math.pi * (i % 64) / 64))
        pcm_tbl[i] = (0x80 | s) if s >= 0 else ((-s) & 0x7f)
    pcm_tbl[1024:1028] = b'\xff\xff\xff\xff'
    iso[0x1000 + 0x1000:0x1000 + 0x1000 + len(pcm_tbl)] = pcm_tbl

    sub = M68KAsm()
    sub.moveb(0x80, 0x00ff000f)  # Bank 0, sound ON
    sub.moveal(0, 0x00001000)
    sub.moveal(1, 0x00ff2001)
    sub.movewd(0, 1027)
    sub.w(0x1298)               # MOVE.B (A0)+, (A1)
    sub.addql(1, 2)             # ADDQ.L #2, A1
    sub.w(0x51c8); sub.w(0xfffa)
    s0 = round(440.0 * 64 * 2048 / 32552)
    s1 = round(523.251 * 64 * 2048 / 32552)
    # Channel 0: 440 Hz Left-only
    for reg, val in [(7, 0xc0), (0, 0xff), (1, 0x0f), (2, s0 & 255), (3, s0 >> 8), (4, 0), (5, 0), (6, 0)]:
        sub.moveb(val, 0x00ff0001 + reg * 2)
    # Channel 1: 523.251 Hz Right-only
    for reg, val in [(7, 0xc1), (0, 0xff), (1, 0xf0), (2, s1 & 255), (3, s1 >> 8), (4, 0), (5, 0), (6, 0)]:
        sub.moveb(val, 0x00ff0001 + reg * 2)
    sub.moveb(0xfc, 0x00ff0011)  # Key on ch0 + ch1
    # ASIC Stamp/Trace rotation (45 deg diagonal) on Stamp 1 in 2M Word RAM (0x080000+)
    sub.moveal(0, 0x00080080)
    sub.movewd(0, 31)
    sub.w(0x20fc); sub.l(0x12345678)
    sub.w(0x51c8); sub.w(0xfff8)
    sub.movew(0x0001, 0x00082000)
    sub.movew(0x0001, 0x00082002)
    sub.moveal(0, 0x00084000)
    for row in range(16):
        sub.w(0x30fc); sub.w(8)       # Xstart
        sub.w(0x30fc); sub.w(8 + row * 8)  # Ystart
        sub.w(0x30fc); sub.w(0x05a8)  # dX = cos(45)*2048
        sub.w(0x30fc); sub.w(0x05a8)  # dY = sin(45)*2048
    for off, val in [(0x58, 0), (0x5a, 0x0800), (0x5c, 1), (0x5e, 0x2000),
                     (0x60, 0), (0x62, 16), (0x64, 16), (0x66, 0x1000)]:
        sub.movew(val, 0x00ff8000 + off)
    sub.bra_self()
    struct.pack_into('>II', iso, 0x1000, 0x0007fe00, 0x00000200)
    iso[0x1000 + 0x200:0x1000 + 0x200 + len(sub.buf)] = sub.buf
    path.write_bytes(iso)


def build_x32_probe(path):
    rom = bytearray(0x2000)
    m68k = M68KAsm()
    m68k.move_sr(0x2700)
    for c in (0x9f, 0xbf, 0xdf, 0xff):
        m68k.moveb(c, 0x00c00011)
    for r in (0x8004, 0x8174, 0x8700, 0x8c81, 0x8f02):
        m68k.movew(r, 0x00c00004)
    loop_off = len(m68k.buf)
    m68k.w(0x4e72, 0x2300)        # STOP #0x2300 (VBlank)
    m68k.w(0x5240)                # ADDQ.W #1, D0
    m68k.w(0x33c0); m68k.l(0x00a15124)  # MOVE.W D0, MARS_COMM4
    disp = (loop_off - (len(m68k.buf) + 2)) & 0xff
    m68k.w(0x6000 | disp)

    struct.pack_into('>II', rom, 0x00, 0x00fffe00, 0x00000200)
    struct.pack_into('>I', rom, 0x78, 0x000002e0)
    rom[0x100:0x110] = b'SEGA 32X        '
    rom[0x200:0x200 + len(m68k.buf)] = m68k.buf
    struct.pack_into('>H', rom, 0x2e0, 0x4e73)  # RTE
    rom[0x3c0:0x3d0] = b'MARS CHECK      '
    # SH-2 SDRAM copy: ROM[0x400..0x1800] -> SDRAM[0..0x1400]
    struct.pack_into('>IIIIIII', rom, 0x3d4,
                     0x0400, 0x0000, 0x1400,
                     0x06000010, 0x06000000, 0x06000000, 0x06000000)

    # Slave SH-2 sleep loop at 0x06000000
    slave = SH2Asm(0x06000000)
    slave.label('sloop')
    slave.sleep()
    slave.bra('sloop')
    sbytes = slave.finish()
    rom[0x400:0x400 + len(sbytes)] = sbytes

    # Master SH-2 at 0x06000010: Divider test, RLE mode 3 video, 64-sample/frame stereo PWM
    sh = SH2Asm(0x06000010)
    sh.movl_lit(1, 0x20004000)
    sh.movl_lit(0, 0x00008000)
    sh.movws(0, 1)  # SH2_SYS = FM=1
    # Hardware Divider: 1234 / -7 -> Q=-176, Rem=2; 64-bit (1<<32) / 100000 -> 42949
    sh.movl_lit(1, 0xffffff00)
    sh.movl_lit(2, 0xfffffff9)  # -7
    sh.movls(2, 1)              # DVSR = -7
    sh.movl_lit(1, 0xffffff04)
    sh.movl_lit(2, 1234)
    sh.movls(2, 1)              # DVDNTL = 1234
    sh.movll(2, 1)              # Q in r2
    sh.movl_lit(3, 0x20004028)  # COMM8
    sh.movws(2, 3)
    sh.movl_lit(1, 0xffffff10)  # DVDNTH = Rem
    sh.movll(2, 1)
    sh.movl_lit(3, 0x2000402a)  # COMMA
    sh.movws(2, 3)
    sh.movl_lit(1, 0xffffff00); sh.movl_lit(2, 100000); sh.movls(2, 1)
    sh.movl_lit(1, 0xffffff10); sh.movi(2, 1); sh.movls(2, 1)
    sh.movl_lit(1, 0xffffff14); sh.movi(2, 0); sh.movls(2, 1)
    sh.movll(2, 1)
    sh.movl_lit(3, 0x2000402c); sh.movws(2, 3)  # COMMC

    # CRAM: color 1 = Red (0x001f), color 2 = Blue (0x7c00)
    sh.movl_lit(1, 0x20004202)
    sh.movl_lit(2, 0x001f); sh.movws(2, 1)
    sh.addi(1, 2)
    sh.movl_lit(2, 0x7c00); sh.movws(2, 1)

    # Init both Framebuffers with Mode 3 RLE scanlines (160 px color 1, 160 px color 2)
    sh.movi(6, 0)  # FB = 0 then 1
    sh.label('fb_init')
    sh.movl_lit(1, 0x2000410a)
    sh.movws(6, 1)
    sh.movl_lit(1, 0x24000000)  # Line table at 0..447 bytes
    sh.movl_lit(2, 0x24000200)  # Pixel spans at word 0x100+
    sh.movl_lit(3, 0x0100)
    sh.movl_lit(4, 224)
    sh.movl_lit(5, 0x9f01)      # Run 160 px of index 1
    sh.movl_lit(7, 0x9f02)      # Run 160 px of index 2
    sh.label('rle_row')
    sh.movws(3, 1); sh.addi(1, 2)
    sh.movws(5, 2); sh.addi(2, 2)
    sh.movws(7, 2); sh.addi(2, 2)
    sh.addi(3, 2)
    sh.dt(4); sh.bf('rle_row')
    sh.addi(6, 1); sh.movi(0, 2); sh.cmpeq(0, 6); sh.bf('fb_init')

    # Switch SuperVDP to Mode 3 (RLE) + PWM 1024 cycle L->L, R->R
    sh.movl_lit(1, 0x20004100); sh.movi(0, 3); sh.movws(0, 1)
    sh.movl_lit(1, 0x20004032); sh.movl_lit(0, 1024); sh.movws(0, 1)
    sh.movl_lit(1, 0x20004030); sh.movi(0, 5); sh.movws(0, 1)

    sh.movl_lit(1, 0x20004024)   # SH2_COMM4
    sh.movl_lit(2, 0x20004034)   # PWM_L
    sh.movl_lit(3, 0x20004036)   # PWM_R
    sh.movl_lit(4, round(440.0 * 256 * 65536 / 3840))      # 440 Hz inc at 3840 Hz sample rate
    sh.movl_lit(5, round(523.251 * 256 * 65536 / 3840))  # 523.251 Hz inc at 3840 Hz sample rate
    sh.movl_lit(6, 0x06000800)   # 256-entry sine LUT in SDRAM
    sh.movi(10, 0); sh.movi(11, 0); sh.movi(14, 0)

    sh.label('wait_tick')
    sh.movwl(0, 1); sh.extuw(0, 0)
    sh.cmpeq(14, 0); sh.bt('wait_tick')
    sh.movr(0, 14)

    sh.movl_lit(7, 64)           # 64 stereo pairs/frame = 3840 Hz
    sh.label('pwm_loop')
    sh.addr(4, 10); sh.movr(10, 0); sh.shlr16(0); sh.extub(0, 0); sh.shll(0); sh.addr(6, 0); sh.movwl(0, 0); sh.movws(0, 2)
    sh.addr(5, 11); sh.movr(11, 0); sh.shlr16(0); sh.extub(0, 0); sh.shll(0); sh.addr(6, 0); sh.movwl(0, 0); sh.movws(0, 3)
    sh.dt(7); sh.bf('pwm_loop')
    sh.bra('wait_tick')

    mbytes = sh.finish()
    assert 0x10 + len(mbytes) <= 0x800
    rom[0x410:0x410 + len(mbytes)] = mbytes
    for i in range(256):
        val = round(512 + 440 * math.sin(2 * math.pi * i / 256))
        struct.pack_into('>H', rom, 0x400 + 0x800 + 2 * i, val)
    struct.pack_into('>I', rom, 0x1a4, len(rom) - 1)
    struct.pack_into('>H', rom, 0x18e, sum(v[0] for v in struct.iter_unpack('>H', rom[512:])) & 65535)
    path.write_bytes(rom)


def verify_cd(tmp):
    # 1. Showcase CD discs
    disc_res = {}
    for g in ('solaris', 'chrono'):
        path = ROOT / 'roms' / (g + '.iso')
        raw = path.read_bytes()
        assert raw[:14] == b'SEGADISCSYSTEM', g
        assert raw[16 * 2048:16 * 2048 + 7] == b'\x01CD001\x01', (g, 'ISO9660 PVD missing')
        m = Machine(path)
        assert int(m.debug[55]) == 1
        while m.word(0) < 1: m.step(0)
        word_snaps = []; frames = []; aud = []
        for t in range(90):
            m.step(16 | (8 if t % 30 < 15 else 4))
            assert int(m.debug[19]) == 0
            frames.append(hashlib.sha256(m.video[:, :, :3].tobytes()).hexdigest())
            if t % 15 == 0:
                word_snaps.append(m.debug[0xca000:0x10a000].tobytes())
            aud.append(m.audio.copy())
        assert len(set(frames)) >= 30 and len(set(word_snaps)) >= 2
        a = np.concatenate(aud).astype(float)
        rms = [round(float(np.sqrt(np.mean(a[:, c] ** 2))), 2) for c in range(2)]
        assert min(rms) > 200
        assert digest_native(g) == wasm_digest(g)
        disc_res[g] = {'iso9660_pvd': 'CD001', 'hw_mode': 1, 'unique_frames': len(set(frames)),
                       'asic_wordram_mutated': True, 'audio_rms_LR': rms}

    # 2. Isolated RF5C164 sign-magnitude stereo PCM FFT + ASIC 45-degree Stamp Rotation
    probe = tmp / 'cd_probe.iso'
    build_cd_probe(probe)
    m = Machine(probe)
    aud = []
    for t in range(100):
        m.step(0)
        assert int(m.debug[19]) == 0
        if t >= 18: aud.append(m.audio.copy())
    wave = np.concatenate(aud)
    hz_lr = [frequency(wave[:, c], 48000) for c in range(2)]
    diff_rms = round(float(np.sqrt(np.mean((wave[:, 0].astype(float) - wave[:, 1].astype(float)) ** 2))), 2)
    assert abs(hz_lr[0] - 440.0) < 2.5, hz_lr
    assert abs(hz_lr[1] - 523.251) < 2.5, hz_lr
    assert diff_rms > 700, diff_rms
    asic_img = m.debug[0xca000 + 0x8000:0xca000 + 0x8080]
    nonzero_asic = int(np.count_nonzero(asic_img))
    assert nonzero_asic > 32, nonzero_asic
    disc_res['isolated_rf5c164_and_asic'] = {
        'rf5c164_hz_LR': hz_lr, 'expected_hz_LR': [440.0, 523.251],
        'stereo_difference_rms': diff_rms, 'asic_rotated_nonzero_bytes': nonzero_asic}
    return disc_res


def verify_32x(tmp):
    x32_res = {}
    for g in ('spire', 'helios'):
        path = ROOT / 'roms' / (g + '.32x')
        raw = path.read_bytes()
        assert raw[0x100:0x108] == b'SEGA 32X' and raw[0x3c0:0x3c4] == b'MARS', g
        m = Machine(path)
        assert int(m.debug[55]) == 2
        while m.word(0) < 1 or m.word(16) == 0: m.step(0)
        fbs = set(); pcs = set(); frames = []; max_colors = 0; row_hashes = []
        for t in range(150):
            m.step(16 | (8 if t % 30 < 15 else 4))
            assert int(m.debug[19]) == 0
            fbs.add(int(m.debug[0x49180 + 21]) & 1)
            pcs.add((int(m.debug[0x49100 + 16]) >> 16, int(m.debug[0x49140 + 16]) >> 16))
            pic = m.video[:, :, :3]
            frames.append(hashlib.sha256(pic.tobytes()).hexdigest())
            if t in (15, 60):
                max_colors = max(max_colors, len(np.unique(pic.reshape(-1, 3), axis=0)))
            if t < 48:
                row_hashes.append(hashlib.sha256(pic[190:220].tobytes()).hexdigest())
        mode = int(m.debug[0x49180 + 16]) & 3
        assert len(fbs) == 2, (g, 'framebuffer flip did not happen', fbs)
        assert len(frames) and len(set(frames)) >= 25
        if g == 'spire':
            assert mode == 1 and max_colors >= 30, (mode, max_colors)
            div_q = int(m.debug[0x49100 + 29])
            assert div_q != 0
        else:
            assert mode == 2 and max_colors > 1000, (mode, max_colors)
            assert len(set(row_hashes)) >= 4, 'Line table wave did not animate'
            # Check Bit-15 Priority Mixing: Plane B stars exist in Y=26..210 over low-priority sky
            sky = pic[32:90, 10:60]
            assert int(np.max(sky)) > int(np.min(sky)) + 80
        assert digest_native(g) == wasm_digest(g)
        x32_res[g] = {'vdp_mode': mode, 'fb_flipped': True, 'peak_colors': max_colors,
                      'unique_frames': len(set(frames))}

    # Isolated Mode 3 RLE + Divider + 440/523.251 Hz Stereo PWM FFT
    probe = tmp / 'x32_probe.32x'
    build_x32_probe(probe)
    m = Machine(probe)
    aud = []
    for t in range(100):
        m.step(0)
        assert int(m.debug[19]) == 0
        if t >= 18: aud.append(m.audio.copy())
    assert (int(m.debug[0x49180 + 16]) & 3) == 3
    q16 = int(m.debug[0x49180 + 12]) & 0xffff
    rem16 = int(m.debug[0x49180 + 13]) & 0xffff
    q64 = int(m.debug[0x49180 + 14]) & 0xffff
    assert q16 == ((-176) & 0xffff) and rem16 == 2 and q64 == 42949, (hex(q16), rem16, q64)
    pic = m.video[:, :, :3]
    assert np.all(pic[:, :156, 0] > 240) and np.all(pic[:, :156, 2] < 16)
    assert np.all(pic[:, 164:, 2] > 240) and np.all(pic[:, 164:, 0] < 16)
    wave = np.concatenate(aud)
    hz_lr = [frequency(wave[:, c], 48000) for c in range(2)]
    diff_rms = round(float(np.sqrt(np.mean((wave[:, 0].astype(float) - wave[:, 1].astype(float)) ** 2))), 2)
    assert abs(hz_lr[0] - 440.0) < 3.0, hz_lr
    assert abs(hz_lr[1] - 523.251) < 3.0, hz_lr
    assert diff_rms > 2000, diff_rms
    x32_res['isolated_rle_div_and_pwm'] = {
        'vdp_mode_rle': 3, 'rle_split_verified': True,
        'hw_divider': {'q16': q16, 'rem': rem16, 'q64': q64},
        'pwm_hz_LR': hz_lr, 'expected_hz_LR': [440.0, 523.251],
        'stereo_difference_rms': diff_rms}
    return x32_res


def verify_sat_dma_and_disc(tmp):
    """The SCU's DMA channels and the simple disc block keep their registers apart: a channel set up before a file is looked up
    still copies what it was told to, and a file looked up before a channel is set up still loads."""
    path = tmp / 'sat_dma_disc.iso'
    build_sat_probe(path)
    disc = bytearray(path.read_bytes())
    lost = []
    for case in ('copy', 'load'):
        for ch in range(3):
            sh = SH2Asm(0x06004000)
            def put(addr, v): sh.movl_lit(1, addr); sh.movl_lit(0, v); sh.movls(0, 1)
            reg = 0x25fe0000 + 0x20 * ch
            if case == 'load': put(0x25890004, 1)                                   # look file 1 up
            for k, v in enumerate((0x06004000, 0x06020000, 16)): put(reg + 4 * k, v)
            if case == 'copy': put(0x25890004, 1); put(reg + 0x10, 0x101)           # look it up, then start the channel
            else: put(0x25890010, 0x06030000); put(0x25890014, 1)                   # load it
            put(0x06040000, 0x600dcafe)
            sh.label('end'); sh.bra('end')
            code = sh.finish()
            disc[20 * 2048:20 * 2048 + len(code)] = code
            path.write_bytes(bytes(disc))
            m = Machine(path)
            for _ in range(20): m.step(0)
            ram = lambda a, n: bytes(int(m.debug[0x4b000 + (a & 0xfffff) + i]) & 255 for i in range(n))
            assert ram(0x06040000, 4) == bytes.fromhex('600dcafe'), ('did not finish', case, ch)
            got, want = (ram(0x06020000, 16), code[:16]) if case == 'copy' else (ram(0x06030000, 0x1200), bytes(disc[22 * 2048:22 * 2048 + 0x1200]))
            if got != want: lost.append((case, ch))
            m.close()
    assert not lost, ('SCU DMA and disc block overwrite each other', lost)
    return {'copy_after_file_lookup': [0, 1, 2], 'load_after_channel_set_up': [0, 1, 2]}


def build_sat_probe(path):
    def both16(v): return struct.pack('<H', v) + struct.pack('>H', v)
    def both32(v): return struct.pack('<I', v) + struct.pack('>I', v)
    def dir_ent(name, lba, size, flags=0):
        nb = name.encode('ascii')
        rec = bytearray(33 + len(nb) + (1 if len(nb) % 2 == 0 else 0))
        rec[0] = len(rec); rec[2:10] = both32(lba); rec[10:18] = both32(size)
        rec[25] = flags; rec[28:32] = both16(1); rec[32] = len(nb); rec[33:33 + len(nb)] = nb
        return bytes(rec)

    # Sound 68EC000 program + 16-bit 64-sample sine wave -> File #1 (SND.BIN)
    snd = bytearray(0x1200)
    struct.pack_into('>II', snd, 0, 0x0007fe00, 0x00000200)
    m68 = M68KAsm()
    m68.move_sr(0x2700)
    m68.movew(0x000f, 0x100400)  # MVOL = 15
    # Slot 0: 440.0 Hz hard Left (DIPAN=0x1F)
    m68.movew(0x1000, 0x100002); m68.movew(0x0000, 0x100004); m68.movew(64, 0x100006)
    m68.movew(0x0000, 0x100012); m68.movew(0x791c, 0x100018); m68.movew(0x00ff, 0x10001a)
    # Slot 1: 523.251 Hz hard Right (DIPAN=0x0F)
    m68.movew(0x1000, 0x100022); m68.movew(0x0000, 0x100024); m68.movew(64, 0x100026)
    m68.movew(0x0000, 0x100032); m68.movew(0x7a13, 0x100038); m68.movew(0x00ef, 0x10003a)
    m68.movew(0x0820, 0x100000); m68.movew(0x0820, 0x100020); m68.movew(0x1820, 0x100000)
    m68.bra_self()
    snd[0x200:0x200 + len(m68.buf)] = m68.buf
    for i in range(64):
        struct.pack_into('>h', snd, 0x1000 + 2 * i, round(28000 * math.sin(2 * math.pi * i / 64)))

    # Master SH-2 at 0x06004000, Slave SH-2 at 0x06004300, VDP1 cmd table at 0x06004400
    sh = SH2Asm(0x06004000)
    sh.movl_lit(1, 0x06000250); sh.movl_lit(2, 0x06004300); sh.movls(2, 1)
    # CD-Block DMA File #1 (SND.BIN) -> 0x25A00000
    sh.movl_lit(1, 0x25890004); sh.movi(0, 1); sh.movls(0, 1)
    sh.movl_lit(1, 0x25890010); sh.movl_lit(0, 0x25a00000); sh.movls(0, 1)
    sh.movl_lit(1, 0x25890014); sh.movi(0, 1); sh.movls(0, 1)
    # SMPC SSHON (0x02) + SNDON (0x06)
    sh.movl_lit(1, 0x2010001f); sh.movi(0, 2); sh.movbs(0, 1); sh.movi(0, 6); sh.movbs(0, 1)
    # VDP2 Display ON, backdrop only
    sh.movl_lit(1, 0x25f80000); sh.movl_lit(0, 0x8000); sh.movws(0, 1)
    sh.movl_lit(1, 0x25f80020); sh.movi(0, 0); sh.movws(0, 1)
    # VDP1 init + SCU DMA Ch0 copy of 192-byte cmd list from 0x06004400 -> VDP1_VRAM
    sh.movl_lit(1, 0x25d00000); sh.movi(0, 0)
    for _ in range(4): sh.movws(0, 1); sh.addi(1, 2)
    sh.movl_lit(1, 0x25fe0000); sh.movl_lit(0, 0x06004400); sh.movls(0, 1)
    sh.movl_lit(1, 0x25fe0004); sh.movl_lit(0, 0x25c00000); sh.movls(0, 1)
    sh.movl_lit(1, 0x25fe0008); sh.movl_lit(0, 192); sh.movls(0, 1)
    sh.movl_lit(1, 0x25fe0010); sh.movl_lit(0, 0x0101); sh.movls(0, 1)
    sh.movl_lit(1, 0x25d00004); sh.movi(0, 2); sh.movws(0, 1)
    sh.label('m_loop'); sh.bra('m_loop')

    slv = SH2Asm(0x06004300)
    slv.movl_lit(1, 0x06030000); slv.movl_lit(2, 0x534c5631); slv.movls(2, 1)
    # A literal load in the slot of a delayed branch is addressed from the branch target (target + 2), not
    # from its own address: the first would fetch E5A5, the second E65A.
    for word in (0xa002, 0x9300, 0x0009, 0xe65a, 0x0009, 0xe5a5, 0x1131): slv.w(word)
    slv.label('slv_loop'); slv.bra('slv_loop')
    slv_code = slv.finish()
    assert len(slv_code) <= 0x100, len(slv_code)

    code = sh.finish()
    assert len(code) <= 0x300, len(code)
    cmds = [
        [9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 319, 223, 0, 0, 0, 0],
        [10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
        [4, 0, 0, 0x801f, 0, 0, 0, 0, 155, 0, 155, 223, 0, 223, 0, 0],
        [4, 0, 0, 0xfc00, 0, 0, 164, 0, 319, 0, 319, 223, 164, 223, 0, 0],
        [4, 0, 3, 0x83e0, 0, 0, 100, 80, 219, 80, 219, 143, 100, 143, 0, 0],
        [0x8000] + [0] * 15,
    ]
    main = bytearray(0x400 + len(cmds) * 32)
    main[:len(code)] = code
    main[0x300:0x300 + len(slv_code)] = slv_code
    for idx, words in enumerate(cmds):
        struct.pack_into('>16H', main, 0x400 + idx * 32, *words)

    iso = bytearray(26 * 2048)
    iso[0:16] = b'SEGA SEGASATURN '
    struct.pack_into('>II', iso, 0xe0, 0, len(main))
    struct.pack_into('>I', iso, 0xf0, 0x06004000)
    rdir = bytearray(dir_ent('\x00', 18, 2048, 2) + dir_ent('\x01', 18, 2048, 2) +
                     dir_ent('0MAIN.BIN;1', 20, len(main)) + dir_ent('SND.BIN;1', 22, len(snd)))
    iso[18 * 2048:18 * 2048 + len(rdir)] = rdir
    pvd = bytearray(2048)
    pvd[0:7] = b'\x01CD001\x01'; pvd[80:88] = both32(26)
    pvd[120:124] = both16(1); pvd[124:128] = both16(1); pvd[128:132] = both16(2048)
    pvd[156:190] = dir_ent('\x00', 18, 2048, 2)
    iso[16 * 2048:17 * 2048] = pvd; iso[17 * 2048:17 * 2048 + 7] = b'\xffCD001\x01'
    iso[20 * 2048:20 * 2048 + len(main)] = main
    iso[22 * 2048:22 * 2048 + len(snd)] = snd
    path.write_bytes(iso)


def verify_saturn(tmp):
    sat_res = {}
    for g in ('radiant', 'panzer', 'knockout'):
        path = ROOT / 'roms' / (g + '.iso')
        raw = path.read_bytes()
        assert raw[:15] == b'SEGA SEGASATURN' and raw[0x8001:0x8006] == b'CD001', g
        m = Machine(path)
        assert int(m.debug[55]) == 3
        while m.word(0) < 1 or m.word(16) == 0: m.step(0)
        fbs = set(); frames = []; max_colors = 0; aud = []
        for t in range(150):
            m.step(16 | (8 if t % 30 < 15 else 4) | (1 if t % 40 < 15 else 2))
            assert int(m.debug[19]) == 0
            fbs.add(int(m.debug[0x49440 + 16]) & 1)
            pic = m.video[:, :, :3]
            frames.append(hashlib.sha256(pic.tobytes()).hexdigest())
            if t in (15, 60):
                max_colors = max(max_colors, len(np.unique(pic.reshape(-1, 3), axis=0)))
            if t >= 20:
                aud.append(m.audio.copy())
        assert int(m.debug[0x49400 + 25]) == 1 and int(m.debug[0x49400 + 26]) == 1, g
        assert len(fbs) == 2, (g, 'VDP1 FB flip did not happen', fbs)
        assert len(set(frames)) >= 50, (g, len(set(frames)))
        min_colors = 300 if g == 'radiant' else 100
        assert max_colors >= min_colors, (g, max_colors)
        if g == 'knockout':
            assert (int(m.debug[0x49500 + 0x80]) & 0x40) == 0x40, 'VDP2 CCCTL half-transparency not enabled'
        a = np.concatenate(aud).astype(float)
        rms = [round(float(np.sqrt(np.mean(a[:, c] ** 2))), 2) for c in range(2)]
        assert min(rms) > 200, (g, rms)
        assert digest_native(g) == wasm_digest(g), (g, 'wasm mismatch')
        sat_res[g] = {'hw_mode': 3, 'iso9660_pvd': 'CD001', 'smpc_ssh_snd_on': [1, 1],
                      'vdp1_fb_flipped': True, 'peak_colors': max_colors,
                      'unique_frames': len(set(frames)), 'scsp_rms_LR': rms}
        if g == 'knockout':
            sat_res[g]['vdp2_ccctl_half_trans'] = True

    probe = tmp / 'sat_probe.iso'
    build_sat_probe(probe)
    m = Machine(probe)
    aud = []
    for t in range(100):
        m.step(0)
        assert int(m.debug[19]) == 0
        if t >= 18: aud.append(m.audio.copy())
    assert int(m.debug[0x49400 + 25]) == 1 and int(m.debug[0x49400 + 26]) == 1
    assert bytes(int(m.debug[0x4b000 + 0x30000 + i]) for i in range(4)) == b'SLV1'
    slot_literal = bytes(int(m.debug[0x4b000 + 0x30004 + i]) for i in range(4))
    assert slot_literal == b'\xff\xff\xe5\xa5', ('literal load in a delay slot', slot_literal.hex())
    pic = m.video[:, :, :3]
    assert np.all(pic[20:40, 20:140, 0] > 240) and np.all(pic[20:40, 20:140, 2] < 16)
    assert np.all(pic[20:40, 180:300, 2] > 240) and np.all(pic[20:40, 180:300, 0] < 16)
    olive = pic[115:138, 105:130]
    teal = pic[84:110, 185:215]
    assert np.all((olive[:, :, 0] >= 110) & (olive[:, :, 0] <= 145)) and np.all((olive[:, :, 1] >= 110) & (olive[:, :, 1] <= 145)) and np.all(olive[:, :, 2] < 16)
    assert np.all(teal[:, :, 0] < 16) and np.all((teal[:, :, 1] >= 110) & (teal[:, :, 1] <= 145)) and np.all((teal[:, :, 2] >= 110) & (teal[:, :, 2] <= 145))
    wave = np.concatenate(aud)
    hz_lr = [frequency(wave[:, c], 48000) for c in range(2)]
    diff_rms = round(float(np.sqrt(np.mean((wave[:, 0].astype(float) - wave[:, 1].astype(float)) ** 2))), 2)
    assert abs(hz_lr[0] - 440.0) < 2.5, hz_lr
    assert abs(hz_lr[1] - 523.251) < 2.5, hz_lr
    assert diff_rms > 1000, diff_rms
    sat_res['isolated_scsp_vdp1_scu'] = {
        'slave_sh2_marker': 'SLV1', 'delay_slot_literal_from_branch_target': True, 'vdp1_half_trans_blend_verified': True,
        'scsp_hz_LR': hz_lr, 'expected_hz_LR': [440.0, 523.251],
        'stereo_difference_rms': diff_rms}
    sat_res['scu_dma_and_disc_block'] = verify_sat_dma_and_disc(tmp)
    return sat_res


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--output', default=str(ROOT / 'tests' / 'expansion-results.json'))
    a = ap.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        tmp = Path(tmp)
        res = {'sega_cd': verify_cd(tmp), 'sega_32x': verify_32x(tmp), 'sega_saturn': verify_saturn(tmp)}
    Path(a.output).write_text(json.dumps(res, indent=2) + '\n')
    print(json.dumps(res, indent=2))


if __name__ == '__main__':
    main()
