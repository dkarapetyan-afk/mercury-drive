"""Differential test of the Super NES picture against snes9x, on scenes generated here.

A cartridge is made whose program goes through a list of register writes kept in the cartridge: it
fills video RAM and the colours once (by DMA, from tiles, maps and colours made at random by this
file), then for each scene blanks the screen, sets every picture register, sends a full sprite table
(by DMA), names the scene in work RAM, switches the screen on and holds it for a few frames. The same
cartridge runs on the core and on snes9x (through its libretro interface), and for every scene the
two pictures are compared pixel for pixel in the console's own 15-bit colours. The scenes cover:

  the tile layers of modes 0, 1 (both places for the third layer), 2, 3 and 4: two, four and eight
    bits a pixel, all four map sizes, 8x8 and 16x16 tiles, scrolling, both flips, palettes, the
    priority bit, layers switched off; in modes 2 and 4, columns given their own scroll by the
    third layer's map (offset-per-tile);
  mode 7 with turning, enlargement and reduction, both flips of the whole picture, and the three
    things it can show outside the map;
  sprites in all eight pairs of sizes, flipped both ways, at every priority against the layers, off
    the left edge, from both name tables at every spacing, with the search starting at another
    sprite, and crowded onto few lines so that the limits of 32 sprites and 34 tiles a line apply;
  the two windows on every layer, the sprites and colour, inside and out, in the four combinations,
    on the main and the sub screen;
  colour arithmetic: adding and taking away, halved or not, the sub screen or the fixed colour,
    layer by layer, limited by the colour window, with the main screen forced to black;
  the sixteen brightnesses, and the screen forced blank;
  HDMA: tables written to one, two and four registers in the patterns used for scrolling, colour
    gradients, window shapes and mode 7 perspective, direct and indirect, repeating and not.

What a scene needs from the processor (the loader's loop, DMA from the cartridge, waiting on the
vertical-blank flag) is thereby checked on both sides too.
Colour arithmetic is tested at full brightness only: the reference dims the colours first and then
adds them, the console (and the core) adds first, and the two round differently. Scenes that halve
the result are compared with a step of leeway: the reference halves in its 16-bit colours (a six-bit
green, and the low bits of what is taken away dropped), which can be one step from the console's.
Not covered: modes 5 and 6 (not made yet), mosaic, direct colour, interlace,
the tall picture, and anything that depends on a register changing in the middle of a line.
Needs snes9x's libretro core (--reference, or SNES9X_SO). Usage: python3 tests/verify_snes_video.py --reference /path/to/snes9x_libretro.so [-v] [--save DIR] [--only TEXT] [--mask LAYERS]
"""
import argparse, ctypes as C, os, random, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
WRAM = 0x230000; MASK = [0xff]          # --mask: only these layers are let onto the screens (to find which layer a difference is in)
def program():
    """The loader: entries of four bytes (address, value, nothing) from $01:8000 on. Address $FFFF holds the picture for 'value' frames, $FFFE ends."""
    c = bytearray([0x78, 0x18, 0xfb, 0xc2, 0x10, 0xe2, 0x20, 0xa2, 0xff, 0x1f, 0x9a,        # sei / clc / xce / rep #$10 / sep #$20 / ldx #$1fff / txs
                   0xa9, 0x80, 0x8d, 0x00, 0x21, 0x9c, 0x00, 0x42,                          # lda #$80 / sta $2100 / stz $4200
                   0xa2, 0x00, 0x80, 0x86, 0x10, 0xa9, 0x01, 0x85, 0x12])                   # ldx #$8000 / stx $10 / lda #$01 / sta $12
    entry = len(c)
    c += bytes([0xa0, 0x00, 0x00, 0xb7, 0x10, 0x85, 0x14, 0xc8, 0xb7, 0x10, 0x85, 0x15, 0xc8, 0xb7, 0x10, 0x48,   # ldy #0 / lda [$10],y / sta $14 / iny / lda [$10],y / sta $15 / iny / lda [$10],y / pha
                0xc2, 0x20, 0xa5, 0x14, 0xc9, 0xff, 0xff, 0xf0, 0x00, 0xc9, 0xfe, 0xff, 0xf0, 0x00,               # rep #$20 / lda $14 / cmp #$ffff / beq wait / cmp #$fffe / beq done
                0xe2, 0x20, 0x68, 0x92, 0x14])                                                                    # sep #$20 / pla / sta ($14)
    to_wait = entry + 24; to_done = entry + 29
    advance = len(c)
    c += bytes([0xc2, 0x20, 0xa5, 0x10, 0x18, 0x69, 0x04, 0x00, 0x85, 0x10, 0xd0, 0x07, 0xa9, 0x00, 0x80, 0x85, 0x10, 0xe6, 0x12, 0xe2, 0x20, 0x80])   # the pointer moves on four, into the next bank at the end of one
    c += bytes([(entry - (len(c) + 1)) & 0xff])
    wait = len(c); c[to_wait] = wait - (to_wait + 1)
    c += bytes([0xe2, 0x20, 0x68, 0x85, 0x16])                                              # sep #$20 / pla / sta $16
    w1 = len(c)
    c += bytes([0x2c, 0x12, 0x42, 0x30, 0xfb, 0x2c, 0x12, 0x42, 0x10, 0xfb, 0xc6, 0x16, 0xd0]); c += bytes([(w1 - (len(c) + 1)) & 0xff])   # wait for the blank to end, then to start; dec $16 / bne
    c += bytes([0x80]); c += bytes([(advance - (len(c) + 1)) & 0xff])
    done = len(c); c[to_done] = done - (to_done + 1)
    c += bytes([0xe2, 0x20, 0x68, 0x80, 0xfe])
    return bytes(c)
class Build:
    def __init__(self): self.script = []; self.blobs = []; self.scenes = []; self.soft = []
    def w(self, addr, val): self.script.append((addr, val & 0xff))
    def blob(self, data):
        """Keep some bytes in the cartridge, whole within one bank; where they are comes back as a number of the blob."""
        self.blobs.append(bytes(data)); return len(self.blobs) - 1
    def dma(self, ctl, port, blob, count=None, ch=0):
        b = 0x4300 + ch * 16; self.script += [(b, ctl), (b + 1, port), ('lo', blob, b + 2), ('hi', blob, b + 3), ('bank', blob, b + 4), (b + 5, (count if count is not None else len(self.blobs[blob])) & 0xff), (b + 6, ((count if count is not None else len(self.blobs[blob])) >> 8) & 0xff), (0x420b, 1 << ch)]
    def hdma(self, ch, ctl, port, table, indirect=None):
        b = 0x4300 + ch * 16; self.script += [(b, ctl), (b + 1, port), ('lo', table, b + 2), ('hi', table, b + 3), ('bank', table, b + 4)]
        if indirect is not None: self.script.append(('bank', indirect, b + 7))
    def image(self):
        banks = (len(self.script) + 8191) // 8192; place = {}; rom = bytearray((1 + banks) * 0x8000); bank = 1 + banks; at = 0
        for n, d in enumerate(self.blobs):
            assert len(d) <= 0x8000
            if at + len(d) > 0x8000: bank += 1; at = 0
            place[n] = (bank, 0x8000 + at); need = (bank + 1) * 0x8000
            if len(rom) < need: rom += bytes(need - len(rom))
            rom[bank * 0x8000 + at:bank * 0x8000 + at + len(d)] = d; at += len(d)
        size = 0x20000
        while size < len(rom): size *= 2
        rom += bytes(size - len(rom))
        for n, e in enumerate(self.script):
            if e[0] == 'lo': addr, val = e[2], place[e[1]][1] & 0xff
            elif e[0] == 'hi': addr, val = e[2], place[e[1]][1] >> 8
            elif e[0] == 'bank': addr, val = e[2], place[e[1]][0]
            else: addr, val = e
            rom[0x8000 + n * 4:0x8000 + n * 4 + 4] = bytes([addr & 0xff, addr >> 8, val, 0])
        p = program(); rom[0:len(p)] = p; self.place = place
        rom[0x7fc0:0x7fd5] = b'MERCURY DRIVE VIDEO  '; rom[0x7fd5] = 0x20; rom[0x7fd6] = 0; rom[0x7fd7] = {0x20000: 7, 0x40000: 8, 0x80000: 9, 0x100000: 10}[size]; rom[0x7fd8] = 0; rom[0x7fd9] = 1
        for v in range(0x7fe0, 0x8000, 2): rom[v] = 0x00; rom[v + 1] = 0xff
        rom[0x7f00] = 0x80; rom[0x7f01] = 0xfe; rom[0x7ffc] = 0x00; rom[0x7ffd] = 0x80
        rom[0x7fdc:0x7fe0] = b'\xff\xff\x00\x00'; s = sum(rom) & 0xffff; rom[0x7fde] = s & 255; rom[0x7fdf] = s >> 8; rom[0x7fdc] = (s ^ 0xffff) & 255; rom[0x7fdd] = (s ^ 0xffff) >> 8
        return bytes(rom)
def twice(reg, v): return [(reg, v & 0xff), (reg, (v >> 8) & 0xff)]
DEFAULTS = ([(0x2101, 0), (0x2105, 0), (0x2106, 0), (0x2107, 0), (0x2108, 0), (0x2109, 0), (0x210a, 0), (0x210b, 0), (0x210c, 0)]
            + [e for r in range(0x210d, 0x2115) for e in twice(r, 0)] + [(0x2115, 0x80), (0x211a, 0)]
            + twice(0x211b, 0x100) + twice(0x211c, 0) + twice(0x211d, 0) + twice(0x211e, 0x100) + twice(0x211f, 0) + twice(0x2120, 0)
            + [(r, 0) for r in range(0x2123, 0x2132)] + [(0x2132, 0xe0), (0x2133, 0), (0x420c, 0)])
def oam(sprites):
    """The 544 bytes of a sprite table from (x, y, tile, attributes, large) entries; the rest are parked below the picture."""
    lo = bytearray(512); hi = bytearray(32)
    for n in range(128):
        x, y, tile, attr, large = sprites[n] if n < len(sprites) else (0, 240, 0, 0, 0)
        lo[n * 4:n * 4 + 4] = bytes([x & 0xff, y & 0xff, tile & 0xff, (attr & 0xfe) | ((tile >> 8) & 1)]); hi[n >> 2] |= (((x >> 8) & 1) | (large << 1)) << ((n & 3) * 2)
    return bytes(lo + hi)
def scenes(rng):
    b = Build(); r16 = lambda: rng.getrandbits(16)
    # video RAM: tiles in the first half (some full of pixels, some sparse, some empty), maps in the second, the last screen of it empty
    vram = []
    for t in range(0x4000 // 8):
        k = rng.random()
        if k < 0.45: vram += [r16() for _ in range(8)]
        elif k < 0.80: vram += [(r16() & r16() & r16()) if rng.random() < 0.6 else 0 for _ in range(8)]
        elif k < 0.90: vram += [0] * 8
        else: vram += [rng.choice([0xffff, 0x00ff, 0xff00, r16()])] * 8
    vram += [r16() for _ in range(0x3c00)] + [0] * 0x400
    raw = b''.join(bytes([v & 0xff, v >> 8]) for v in vram); v0 = b.blob(raw[:0x8000]); v1 = b.blob(raw[0x8000:])
    cols = [rng.getrandbits(15) for _ in range(256)]; cg = b.blob(b''.join(bytes([v & 0xff, v >> 8]) for v in cols))
    for a, v in [(0x2100, 0x80), (0x4200, 0), (0x420c, 0), (0x2115, 0x80), (0x2116, 0), (0x2117, 0)]: b.w(a, v)
    b.dma(0x01, 0x18, v0); b.dma(0x01, 0x18, v1)
    b.w(0x2121, 0); b.dma(0x00, 0x22, cg)
    def scene(name, writes, sprites=(), first=0, bright=0x0f, hdma=()):
        """One scene. hdma is a list of (channel, control, register, table bytes, indirect data or None)."""
        b.w(0x2100, 0x80)
        for a, v in DEFAULTS + list(writes): b.w(a, v & MASK[0] if a in (0x212c, 0x212d) else v)
        b.w(0x2102, 0); b.w(0x2103, 0); b.dma(0x00, 0x04, b.blob(oam(sprites)))
        b.w(0x2102, first & 0xff); b.w(0x2103, first >> 8)
        mask = 0
        for ch, ctl, port, table, ind in hdma:
            if ind is not None:
                di = b.blob(ind); t = list(table); b.blobs.append(None); ti = len(b.blobs) - 1; b.fix = getattr(b, 'fix', []) + [(ti, t, di)]
            else: ti = b.blob(table); di = None
            b.hdma(ch, ctl, port, ti, di); mask |= 1 << ch
        # HDMA is switched on at the start of a vertical blank, so that every channel begins its table at the top of the next picture
        b.script.append((0xffff, 1)); b.w(0x420c, mask)
        b.scenes.append(name); b.soft.append(any(a == 0x2131 and v & 0x40 for a, v in writes)); b.w(0x0000, len(b.scenes)); b.w(0x2100, bright); b.script.append((0xffff, 6))
    def sc(base, size): return ((base >> 10) << 2) | size
    def layers(mode, big=None, maps=None):
        """Registers for a tile mode with random maps, tile sets and scroll."""
        big = rng.getrandbits(4) if big is None else big; out = [(0x2105, mode | (big << 4))]
        for n in range(4):
            size = rng.randrange(4); span = (1, 2, 2, 4)[size]; base = 0x4000 + rng.randrange(0, 15 - span + 1) * 0x400
            if mode in (2, 4) and n == 2: base, size = 0x7c00, 0                       # the third layer's map is where the offsets come from in these modes: an empty one
            out.append((0x2107 + n, sc(base, size)))
        out += [(0x210b, rng.randrange(4) | (rng.randrange(4) << 4)), (0x210c, rng.randrange(4) | (rng.randrange(4) << 4))]
        for n in range(8): out += twice(0x210d + n, rng.getrandbits(10))
        return out
    def spr(n=128, sizes=None, band=None, left=False):
        out = []
        for i in range(n):
            x = rng.randrange(-70, 256) if left or rng.random() < 0.25 else rng.randrange(0, 250)
            y = rng.randrange(band[0], band[1]) if band else rng.choice([rng.randrange(0, 224), rng.randrange(0, 224), rng.randrange(200, 256)])
            out.append((x & 0x1ff, y, rng.getrandbits(9), rng.getrandbits(8), rng.getrandbits(1)))
        return out
    few = lambda: spr(40)
    # ---- tile modes ----
    for k in range(4): scene('mode 0, four layers (%d)' % (k + 1), layers(0) + [(0x212c, 0x0f)])
    scene('mode 0 with 8x8 tiles and sprites', layers(0, big=0) + [(0x2101, 0x00), (0x212c, 0x1f)], few())
    scene('mode 0 with 16x16 tiles and sprites', layers(0, big=15) + [(0x2101, 0x60), (0x212c, 0x1f)], few())
    scene('mode 0, layers switched off', layers(0) + [(0x212c, 0x0a)])
    for k in range(3): scene('mode 1 (%d)' % (k + 1), layers(1) + [(0x2101, 0x20 * k), (0x212c, 0x17)], few())
    for k in range(2): scene('mode 1 with the third layer in front (%d)' % (k + 1), [(a, v | 8) if a == 0x2105 else (a, v) for a, v in layers(1)] + [(0x2101, 0x03), (0x212c, 0x17)], few())
    for k in range(2): scene('mode 2 (%d)' % (k + 1), layers(2) + [(0x212c, 0x13)], few())
    for k in range(3): scene('mode 3 (%d)' % (k + 1), layers(3) + [(0x212c, 0x13)], few())
    for k in range(2): scene('mode 4 (%d)' % (k + 1), layers(4) + [(0x212c, 0x13)], few())
    def offsets(mode):
        """A mode with the third layer's map full of random words, so that columns get their own scroll from it. The third
        layer's own horizontal scroll is kept to whole tiles: with a fine scroll there the reference picks a column's word a tile
        off from where the console does."""
        out = []; first = True
        for a, v in layers(mode):
            if a == 0x2109: v = sc(0x4000 + rng.randrange(0, 12) * 0x400, rng.randrange(4))
            if a == 0x2111 and first: v &= 0xf8; first = False
            out.append((a, v))
        return out
    for k in range(3): scene('mode 2 with a scroll for every column (%d)' % (k + 1), offsets(2) + [(0x212c, 0x13)], few())
    for k in range(2): scene('mode 4 with a scroll for every column (%d)' % (k + 1), offsets(4) + [(0x212c, 0x13)], few())
    # ---- mode 7 ----
    def m7(a, bb, c, d, x, y, h, v, sel): return [(0x2105, 7), (0x211a, sel)] + twice(0x211b, a) + twice(0x211c, bb) + twice(0x211d, c) + twice(0x211e, d) + twice(0x211f, x) + twice(0x2120, y) + twice(0x210d, h) + twice(0x210e, v)
    scene('mode 7 as it lies', m7(0x100, 0, 0, 0x100, 0, 0, 0, 0, 0) + [(0x212c, 0x01)])
    scene('mode 7 scrolled, with sprites', m7(0x100, 0, 0, 0x100, 0, 0, 0x0123, 0x1f45, 0) + [(0x212c, 0x11)], few())
    scene('mode 7 turned', m7(0x00dd, 0x0080, 0xff80, 0x00dd, 0x80, 0x70, 0x40, 0x30, 0) + [(0x212c, 0x11)], few())
    scene('mode 7 enlarged', m7(0x0050, 0x0010, 0xfff0, 0x0048, 0x200, 0x180, 0x1a0, 0x120, 0) + [(0x212c, 0x01)])
    scene('mode 7 reduced, repeating', m7(0x0300, 0x0090, 0xff70, 0x02c0, 0x1ff, 0x1ff, 0x1e00, 0x1f00, 0x00) + [(0x212c, 0x01)])
    scene('mode 7 reduced, nothing outside', m7(0x0300, 0x0090, 0xff70, 0x02c0, 0x200, 0x200, 0x100, 0x180, 0x80) + [(0x212c, 0x11)], few())
    scene('mode 7 reduced, tile 0 outside', m7(0x0280, 0xff40, 0x00c0, 0x0280, 0x200, 0x200, 0x100, 0x180, 0xc0) + [(0x212c, 0x01)])
    scene('mode 7 flipped across', m7(0x00c0, 0x0040, 0xffc0, 0x00c0, 0x100, 0x100, 0x80, 0x90, 0x01) + [(0x212c, 0x01)])
    scene('mode 7 flipped both ways', m7(0x0140, 0xffa0, 0x0060, 0x0140, 0x1100, 0x0f00, 0x1f80, 0x90, 0xc3) + [(0x212c, 0x11)], few())
    for k in range(3): scene('mode 7 at random (%d)' % (k + 1), m7(r16(), r16(), r16(), r16(), rng.getrandbits(13), rng.getrandbits(13), rng.getrandbits(13), rng.getrandbits(13), rng.choice([0, 0x80, 0xc0, 1, 2])) + [(0x212c, 0x01)])
    # ---- sprites ----
    for sel in range(8): scene('sprites, sizes %d' % sel, layers(1) + [(0x2101, (sel << 5) | (rng.randrange(4) << 3) | rng.randrange(4)), (0x212c, 0x13)], spr(128 if sel < 2 else 48, left=True))
    scene('sprites alone', [(0x2105, 1), (0x2101, 0x62), (0x212c, 0x10)], spr(60, left=True))
    scene('sprites, the search starting elsewhere', layers(1) + [(0x2101, 0x20), (0x212c, 0x11)], spr(128, band=(60, 100)), first=0x8000 | (37 * 2))
    scene('sprites crowded: 32 on a line', [(0x2105, 1), (0x2101, 0x00), (0x212c, 0x10)], spr(128, band=(100, 108)))
    scene('sprites crowded: 34 tiles on a line', [(0x2105, 1), (0x2101, 0x60), (0x212c, 0x10)], spr(64, band=(80, 100)))
    scene('sprites crowded, large, with layers', layers(1) + [(0x2101, 0xa0), (0x212c, 0x13)], spr(40, band=(60, 90), left=True))
    scene('sprites crowded, the search starting elsewhere', [(0x2105, 1), (0x2101, 0x20), (0x212c, 0x10)], spr(128, band=(120, 132)), first=0x8000 | (90 * 2))
    # ---- windows ----
    def windows(): return [(0x2123, rng.getrandbits(8)), (0x2124, rng.getrandbits(8)), (0x2125, rng.getrandbits(8)), (0x2126, rng.randrange(0, 150)), (0x2127, rng.randrange(60, 256)),
                           (0x2128, rng.randrange(40, 200)), (0x2129, rng.randrange(100, 256)), (0x212a, rng.getrandbits(8)), (0x212b, rng.getrandbits(4))]
    for k in range(4): scene('windows on the main screen, mode 1 (%d)' % (k + 1), layers(1) + windows() + [(0x2101, 0x20), (0x212c, 0x17), (0x212e, rng.getrandbits(5))], few())
    for k in range(2): scene('windows on the main screen, mode 0 (%d)' % (k + 1), layers(0) + windows() + [(0x212c, 0x1f), (0x212e, 0x1f)], few())
    scene('a window with its left past its right', layers(1) + [(0x2123, 0x22), (0x2126, 200), (0x2127, 50), (0x212c, 0x13), (0x212e, 0x03)])
    scene('windows on mode 7', m7(0x00dd, 0x0080, 0xff80, 0x00dd, 0x80, 0x70, 0x40, 0x30, 0) + windows() + [(0x212c, 0x11), (0x212e, 0x11)], few())
    # ---- colour arithmetic ----
    def fixed(): return [(0x2132, 0x20 | rng.getrandbits(5)), (0x2132, 0x40 | rng.getrandbits(5)), (0x2132, 0x80 | rng.getrandbits(5))]
    for k, (cw, ca) in enumerate([(0x00, 0x3f), (0x00, 0x7f), (0x00, 0xbf), (0x00, 0xff), (0x02, 0x3f), (0x02, 0x7f), (0x02, 0xbf), (0x02, 0xff)]):
        scene('colour arithmetic %s, %s%s' % ('with the sub screen' if cw & 2 else 'with the fixed colour', 'taking away' if ca & 0x80 else 'adding', ', halved' if ca & 0x40 else ''),
              layers(1) + fixed() + [(0x2101, 0x20), (0x212c, rng.choice([0x17, 0x13, 0x15])), (0x212d, rng.choice([0x17, 0x06, 0x12, 0x01])), (0x2130, cw), (0x2131, ca)], few())
    for k in range(6):
        scene('colour arithmetic at random (%d)' % (k + 1), layers(rng.choice([0, 1, 1, 3])) + fixed() + windows() + [(0x2101, 0x20), (0x212c, rng.getrandbits(5)), (0x212d, rng.getrandbits(5)), (0x212e, rng.getrandbits(5)), (0x212f, rng.getrandbits(5)),
              (0x2130, rng.getrandbits(8) & 0xf2), (0x2131, rng.getrandbits(8))], few())
    scene('colour arithmetic on mode 7', m7(0x00c0, 0x0040, 0xffc0, 0x00c0, 0x100, 0x100, 0x80, 0x90, 0) + fixed() + [(0x212c, 0x11), (0x212d, 0x10), (0x2130, 0x02), (0x2131, 0x61)], few())
    scene('the main screen forced black inside the colour window', layers(1) + fixed() + [(0x2125, 0x20), (0x2126, 60), (0x2127, 180), (0x212c, 0x17), (0x212d, 0x02), (0x2130, 0x82), (0x2131, 0x33)], few())
    scene('the main screen forced black outside it, arithmetic inside only', layers(1) + fixed() + [(0x2125, 0x20), (0x2126, 60), (0x2127, 180), (0x212c, 0x17), (0x212d, 0x02), (0x2130, 0x52), (0x2131, 0x73)], few())
    scene('the main screen forced black everywhere', layers(1) + fixed() + [(0x212c, 0x17), (0x212d, 0x04), (0x2130, 0xc2), (0x2131, 0x7f)], few())
    # ---- brightness ----
    for br in (0, 1, 2, 3, 5, 7, 8, 10, 12, 13, 14):
        scene('brightness %d' % br, layers(1) + [(0x2101, 0x20), (0x212c, 0x17)], few(), bright=br)
    scene('forced blank', layers(1) + [(0x212c, 0x17)], few(), bright=0x8f)
    # ---- HDMA ----
    def table(rows, width, repeat=False):
        """An HDMA table: rows of (lines, values); with repeat, every line of a row has its own values."""
        out = bytearray()
        for n, vals in rows:
            if repeat: out += bytes([0x80 | n]) + bytes(v & 0xff for line in vals for v in line)
            else: out += bytes([n]) + bytes(v & 0xff for v in vals)
        return bytes(out + b'\x00')
    wave = [(1 + rng.randrange(20), [rng.getrandbits(8), rng.getrandbits(2)]) for _ in range(40)]
    scene('HDMA: a layer scrolled in bands', layers(1) + [(0x212c, 0x13)], few(), hdma=[(0, 0x02, 0x0d, table(wave, 2), None)])
    lines = [(100, [[rng.getrandbits(8), rng.getrandbits(1)] for _ in range(100)]), (124, [[rng.getrandbits(8), rng.getrandbits(1)] for _ in range(124)])]
    scene('HDMA: a layer scrolled line by line', layers(1) + [(0x212c, 0x13)], few(), hdma=[(1, 0x02, 0x0f, table(lines, 2, repeat=True), None)])
    grad = [(4, [0x20 | (n // 2), 0x40 | (31 - n // 2)]) for n in range(56)]
    scene('HDMA: the fixed colour in a gradient', layers(1) + [(0x212c, 0x13), (0x2130, 0x00), (0x2131, 0x33), (0x2132, 0x88)], few(), hdma=[(2, 0x02, 0x32, table(grad, 2), None)])
    import math
    circle = [(1, [128 - int(math.sqrt(max(0, 90 * 90 - (y - 112) ** 2))), 128 + int(math.sqrt(max(0, 90 * 90 - (y - 112) ** 2)))]) if abs(y - 112) < 90 else (1, [255, 0]) for y in range(224)]
    circ = [(100, [c[1] for c in circle[:100]]), (124, [c[1] for c in circle[100:]])]
    scene('HDMA: a round window', layers(1) + [(0x2123, 0x33), (0x2125, 0x03), (0x212c, 0x17), (0x212e, 0x13)], few(), hdma=[(3, 0x01, 0x26, table(circ, 2, repeat=True), None)])
    four = [(1 + rng.randrange(12), [rng.randrange(0, 120), rng.randrange(100, 256), rng.randrange(60, 160), rng.randrange(140, 256)]) for _ in range(40)]
    scene('HDMA: both windows from one table', layers(1) + [(0x2123, 0xaa), (0x2124, 0x0a), (0x2125, 0x0a), (0x212a, rng.getrandbits(8)), (0x212b, rng.getrandbits(4)), (0x212c, 0x17), (0x212e, 0x17)], few(), hdma=[(4, 0x04, 0x26, table(four, 4), None)])
    persp = [[(0x100 + 6 * (223 - y)) & 0xff, (0x100 + 6 * (223 - y)) >> 8, 0, 0] for y in range(224)]
    persp2 = [[0, 0, (0x100 + 6 * (223 - y)) & 0xff, (0x100 + 6 * (223 - y)) >> 8] for y in range(224)]
    scene('HDMA: mode 7 in perspective', m7(0x100, 0, 0, 0x100, 0x80, 0x100, 0x00, 0x80, 0) + [(0x212c, 0x11)], few(),
          hdma=[(5, 0x03, 0x1b, table([(100, persp[:100]), (124, persp[100:])], 4, repeat=True), None), (6, 0x03, 0x1d, table([(100, persp2[:100]), (124, persp2[100:])], 4, repeat=True), None)])
    # indirect: the table holds line counts and addresses; the values are elsewhere (their bank given separately)
    vals = bytes(rng.getrandbits(8) if i % 2 == 0 else rng.getrandbits(2) for i in range(2 * 224))
    ind = [(1 + rng.randrange(16), rng.randrange(0, 200) * 2) for _ in range(30)] + [(0x80 | 60, 100)]
    scene('HDMA: indirect, in bands and line by line', layers(1) + [(0x212c, 0x13)], few(), hdma=[(7, 0x42, 0x0d, ind, vals)])
    scene('HDMA: three channels at once', layers(1) + [(0x2123, 0x03), (0x212c, 0x13), (0x212e, 0x01), (0x2130, 0x00), (0x2131, 0x22)], few(),
          hdma=[(0, 0x02, 0x0f, table(wave, 2), None), (2, 0x02, 0x32, table(grad, 2), None), (3, 0x01, 0x26, table(circ, 2, repeat=True), None)])
    b.script.append((0x0000, 0xee)); b.script.append((0xfffe, 0))
    return b
def cartridge(b):
    """Lay the cartridge out; indirect HDMA tables need to know where their values are, so they are made once that is known."""
    fix = getattr(b, 'fix', [])
    for ti, t, di in fix: b.blobs[ti] = bytes(3 * len(t) + 1)
    b.image()
    for ti, t, di in fix:
        base = b.place[di][1]; out = bytearray()
        for n, off in t: out += bytes([n, (base + off) & 0xff, (base + off) >> 8])
        b.blobs[ti] = bytes(out + b'\x00')
    return b.image()
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', default=os.environ.get('SNES9X_SO')); ap.add_argument('--seed', type=int, default=5); ap.add_argument('-v', action='store_true'); ap.add_argument('--save'); ap.add_argument('--only'); ap.add_argument('--mask', type=lambda v: int(v, 0), default=0xff)
    a = ap.parse_args(); MASK[0] = a.mask
    if not a.reference: sys.exit('give the path to snes9x_libretro.so with --reference or SNES9X_SO')
    b = scenes(random.Random(a.seed)); bad = []
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t); path = tmp / 'video.sfc'; path.write_bytes(cartridge(b))
        if a.save: Path(a.save, 'video.sfc').write_bytes(path.read_bytes())
        ref = Reference(a.reference, path); ref.lib.retro_reset(); m = Machine(path); assert int(m.debug[55]) == 7, 'not taken for a Super NES cartridge'
        def pictures(step, scene_now, picture):
            """The picture of each scene, taken on the third frame the scene has been up."""
            out = {}; last = 0; held = 0
            for f in range(len(b.scenes) * 12 + 400):
                step(); s = scene_now()
                if s == 0xee: break
                held = held + 1 if s == last else 1; last = s
                if held == 3 and s: out[s] = picture()
            return out
        theirs = pictures(lambda: ref.step(0), lambda: C.c_uint8.from_address(ref.memory).value, lambda: (ref.pic[:224, :256] >> 3).astype(np.uint8))
        ours = pictures(lambda: m.step(0), lambda: int(m.debug[WRAM]), lambda: (np.ascontiguousarray(m.picture[:224, :256, :3]) >> 3).astype(np.uint8))
        ref.close()
        if int(m.debug[19]): bad.append('the core stopped'); print('FAIL the core stopped: %x at %06x' % (int(m.debug[19]), int(m.debug[20])))
        for k, name in enumerate(b.scenes, 1):
            if a.only and a.only not in name: continue
            if k not in ours or k not in theirs: bad.append(name); print('FAIL %s: no picture (core %s, reference %s)' % (name, k in ours, k in theirs)); continue
            if ours[k].shape != theirs[k].shape: bad.append(name); print('FAIL %s: picture sizes differ (%s, %s)' % (name, ours[k].shape, theirs[k].shape)); continue
            # halved arithmetic: the reference, in the 16-bit colours its libretro core is built for, halves a six-bit green and drops the low bits of what it takes away,
            # so its result can be one step from the console's; one step is allowed in the scenes that halve
            diff = (np.abs(ours[k].astype(int) - theirs[k].astype(int)) > (1 if b.soft[k - 1] else 0)).any(axis=2); n = int(diff.sum())
            if n:
                bad.append(name); ys, xs = np.nonzero(diff); y, x = int(ys[0]), int(xs[0])
                print('FAIL %s: %d pixels differ, rows %d-%d, columns %d-%d; at (%d,%d) ours %s theirs %s' % (name, n, ys.min(), ys.max(), xs.min(), xs.max(), x, y, tuple(int(v) for v in ours[k][y, x]), tuple(int(v) for v in theirs[k][y, x])))
            elif a.v: print('ok   %s (%d colours)' % (name, len(np.unique(ours[k].reshape(-1, 3), axis=0))))
            if a.save:
                from PIL import Image
                both = np.concatenate([ours[k] << 3, theirs[k] << 3, (diff[:, :, None] * 255).astype(np.uint8).repeat(3, axis=2)], axis=1); Image.fromarray(both).save(os.path.join(a.save, 'scene%02d.png' % k))
    print('scenes: %d, differing: %d' % (len(b.scenes), len(bad))); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
