"""Differential test of the Game Boy Advance picture against mGBA, on scenes generated here.

A cartridge is assembled whose program loads tiles, maps, colours and bitmaps made at random by this
file, then goes through a list of scenes: each is a set of display registers and a full table of
sprite attributes, held for a few frames. The same cartridge runs on the core and on mGBA (through
its libretro interface), and for every scene the two pictures are compared pixel for pixel in the
console's own 15-bit colours. The scenes cover:

  the four tile layers in 16 and 256 colours, all four map sizes, scrolling, tile flips, palettes,
    priorities in several orders, layers switched off;
  the rotating and scaling layers (modes 1 and 2) in all four sizes, with rotation, enlargement and
    reduction, repeating and not;
  the three bitmap modes, plain and through the rotation parameters, both pages of the paged ones;
  sprites of every shape and size, flipped both ways, in 16 and 256 colours, in both ways of laying
    out their tiles, at every priority against the layers, off the edges of the screen, rotated and
    scaled in single and double-size boxes, over tile and bitmap modes;
  the two rectangular windows (including ones that wrap round an edge) and the sprite window, with
    different layers let through inside and outside;
  blending of two layers, brightening and darkening, sprites marked for blending, and the windows
    switching the effects off; the screen forced blank.

The start-up, the vertical-blank wait and the interrupt entry used by the program are the BIOS
replacement's on both sides (mGBA has its own), so this is also a check that those agree.
One scene is compared with a step of leeway: in darkening the reference rounds blue differently from
red and green (an effect of its 16-bit colour build), so no exact agreement is possible there.
Not covered: mosaic (not made yet), and anything that depends on a register changing in the middle
of a picture.
Needs mGBA's libretro core (--reference, or MGBA_SO) and the ARM assembler (ARM_PREFIX, default
arm-none-eabi-). Usage: python3 tests/verify_gba_video.py --reference /path/to/mgba_libretro.so [-v] [--save DIR]
"""
import argparse, ctypes as C, os, random, struct, subprocess, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
EW = 0x230000
PROGRAM = r"""
    .syntax unified
    .cpu arm7tdmi
    .text
    .arm
    .global _start
_start:
    b     main
    .fill 156, 1, 0
    .ascii "VIDEOTEST\0\0\0"
    .ascii "TEST"
    .ascii "00"
    .byte 0x96, 0, 0
    .fill 7, 1, 0
    .byte 0, 0, 0, 0
main:
    ldr   r0, =0x03007ffc
    ldr   r1, =irq
    str   r1, [r0]
    ldr   r0, =0x04000000
    mov   r1, #8
    strh  r1, [r0, #4]                  @ the vertical blank asks for an interrupt
    ldr   r0, =0x04000200
    mov   r1, #1
    strh  r1, [r0]
    strh  r1, [r0, #8]
    ldr   r5, =scenes
    mov   r6, #1
scene:
    ldr   r4, [r5], #4                  @ blocks to copy first: destination, source, 16-bit units
    cmp   r4, #0
    beq   2f
1:  ldr   r0, [r5], #4
    ldr   r1, [r5], #4
    ldr   r2, [r5], #4
    bl    copy16
    subs  r4, r4, #1
    bne   1b
2:  ldr   r4, [r5], #4                  @ registers: offset in the low half, value in the high
    ldr   r3, =0x04000000
3:  ldr   r0, [r5], #4
    mov   r1, r0, lsr #16
    bic   r0, r0, #0xff000000
    bic   r0, r0, #0x00ff0000
    strh  r1, [r3, r0]
    subs  r4, r4, #1
    bne   3b
    ldr   r1, [r5], #4                  @ the sprite attributes
    ldr   r0, =0x07000000
    mov   r2, #512
    bl    copy16
    ldr   r0, =0x02000000
    str   r6, [r0]                      @ which scene is showing
    mov   r4, #5
4:  swi   0x050000
    subs  r4, r4, #1
    bne   4b
    add   r6, r6, #1
    ldr   r0, =scenes_end
    cmp   r5, r0
    blo   scene
    ldr   r0, =0x02000000
    mov   r1, #0x5a00
    str   r1, [r0]
done:
    swi   0x050000
    b     done
copy16:
    ldrh  r3, [r1], #2
    strh  r3, [r0], #2
    subs  r2, r2, #1
    bne   copy16
    bx    lr
irq:
    ldr   r0, =0x04000200
    ldrh  r1, [r0, #2]
    strh  r1, [r0, #2]
    ldr   r2, =0x03007ff8
    ldrh  r3, [r2]
    orr   r3, r3, r1
    strh  r3, [r2]
    bx    lr
    .ltorg
    .balign 4
"""
def u16s(a): return np.asarray(a, dtype='<u2').tobytes()
class Build:
    """Gathers the data blocks and the scenes, and writes them out as assembly."""
    def __init__(self, rng): self.rng = rng; self.blocks = {}; self.scenes = []
    def data(self, name, raw): self.blocks[name] = bytes(raw) + (b'\0' if len(raw) & 1 else b''); return name
    def scene(self, name, regs, sprites=(), copies=()): self.scenes.append((name, list(copies), list(regs), list(sprites)))
    def text(self):
        out = [PROGRAM, 'scenes:']
        for k, (name, copies, regs, sprites) in enumerate(self.scenes):
            oam = np.zeros(512, dtype='<u2'); oam[0::4] = 0x0200                      # every sprite off unless the scene says otherwise
            for i, (a0, a1, a2) in enumerate(s for s in sprites if len(s) == 3): oam[i * 4:i * 4 + 3] = (a0, a1, a2)
            for s in sprites:
                if len(s) == 5: g = s[0]; oam[g * 16 + 3] = s[1] & 0xffff; oam[g * 16 + 7] = s[2] & 0xffff; oam[g * 16 + 11] = s[3] & 0xffff; oam[g * 16 + 15] = s[4] & 0xffff
            self.data('oam%d' % k, oam.tobytes())
            out.append('    .word %d' % len(copies)); out += ['    .word 0x%08x, %s, %d' % (dst, src, len(self.blocks[src]) // 2) for dst, src in copies]
            out.append('    .word %d' % len(regs)); out += ['    .word 0x%08x' % (off | ((val & 0xffff) << 16)) for off, val in regs]
            out.append('    .word oam%d' % k)
        out.append('scenes_end:')
        for name, raw in self.blocks.items(): out += ['    .balign 4', name + ':', '    .incbin "%s.bin"' % name]
        return '\n'.join(out) + '\n'
def assemble(tmp, b):
    for name, raw in b.blocks.items(): (tmp / (name + '.bin')).write_bytes(raw)
    (tmp / 'v.s').write_text(b.text())           # the blocks named in text() must exist first: text() adds the sprite tables
    for name, raw in b.blocks.items(): (tmp / (name + '.bin')).write_bytes(raw)
    pref = os.environ.get('ARM_PREFIX', 'arm-none-eabi-')
    for args in (['as', '-mcpu=arm7tdmi', '-o', 'v.o', 'v.s'], ['ld', '-Ttext=0x08000000', '-e', '_start', '-o', 'v.elf', 'v.o'], ['objcopy', '-O', 'binary', 'v.elf', 'v.bin']):
        subprocess.run([pref + args[0]] + args[1:], cwd=tmp, check=True)
    rom = bytearray((tmp / 'v.bin').read_bytes()); rom[0xbd] = (-(sum(rom[0xa0:0xbd]) + 0x19)) & 0xff
    return bytes(rom).ljust(0x100000, b'\0')
def sprite(x, y, shape, size, tile, prio=0, pal=0, deep=0, hflip=0, vflip=0, mode=0, rot=None, double=0):
    a0 = (y & 255) | (0x100 if rot is not None else 0) | ((0x200 if double else 0) if rot is not None else 0) | (mode << 10) | (deep << 13) | (shape << 14)
    a1 = (x & 511) | ((rot << 9) if rot is not None else (hflip << 12) | (vflip << 13)) | (size << 14)
    return (a0, a1, (tile & 0x3ff) | (prio << 10) | (pal << 12))
def scenes(rng):
    b = Build(rng); r = lambda n: [rng.getrandbits(15) for _ in range(n)]
    # colours: 256 for the layers (colour 0 the backdrop), 256 for the sprites
    b.data('pal_bg', u16s([0x2108] + r(255))); b.data('pal_obj', u16s(r(256)))
    # 16-colour tiles at the first tile block: tile 0 empty, the rest uneven patterns with holes; 256-colour tiles at the second
    t4 = bytearray(32 * 64)
    for t in range(1, 64):
        for i in range(32): t4[t * 32 + i] = rng.getrandbits(8) if rng.random() < 0.8 else rng.choice([0, rng.getrandbits(4), rng.getrandbits(4) << 4])
    b.data('tiles4', t4)
    t8 = bytearray(64 * 32)
    for t in range(1, 32):
        for i in range(64): t8[t * 64 + i] = rng.randrange(1, 256) if rng.random() < 0.85 else 0
    b.data('tiles8', t8)
    # maps: four screens of 16-colour entries (tile, flips, palette) at screen blocks 24-27, four of 256-colour entries at 28-31, 8-bit maps for the rotating layers at 16-23
    b.data('map4', u16s([(rng.randrange(64) if rng.random() < 0.7 else 0) | (rng.getrandbits(2) << 10) | (rng.randrange(16) << 12) for _ in range(4096)]))
    b.data('map8', u16s([(rng.randrange(32) if rng.random() < 0.6 else 0) | (rng.getrandbits(2) << 10) for _ in range(4096)]))
    b.data('maprot', bytes(rng.randrange(32) if rng.random() < 0.8 else 0 for _ in range(0x4000)))
    # sprite tiles: 16-colour and 256-colour, in the first half and (for the bitmap modes) the second half of the sprite tile space
    ot = bytearray(0x8000)
    for i in range(len(ot)): ot[i] = rng.getrandbits(8) if rng.random() < 0.75 else 0
    b.data('objtiles', ot)
    base = [(0x06000000, 'tiles4'), (0x06004000, 'tiles8'), (0x0600c000, 'map4'), (0x0600e000, 'map8'), (0x06008000, 'maprot'), (0x06010000, 'objtiles'), (0x05000000, 'pal_bg'), (0x05000200, 'pal_obj')]
    BG = lambda n, prio, deep, scr, size, extra=0: (0x08 + n * 2, prio | ((1 if deep else 0) << 2) | ((1 if deep else 0) << 7) | (scr << 8) | (size << 14) | extra)
    def scroll(n, x, y): return [(0x10 + n * 4, x), (0x12 + n * 4, y)]
    def rot(n, pa, pb, pc, pd, x, y): o = 0x20 if n == 2 else 0x30; return [(o, pa), (o + 2, pb), (o + 4, pc), (o + 6, pd), (o + 8, x & 0xffff), (o + 10, (x >> 16) & 0xfff), (o + 12, y & 0xffff), (o + 14, (y >> 16) & 0xfff)]
    clear = [(0x40, 0), (0x42, 0), (0x44, 0), (0x46, 0), (0x48, 0), (0x4a, 0), (0x4c, 0), (0x50, 0), (0x52, 0), (0x54, 0)]
    four = [BG(0, 0, 0, 24, 0), BG(1, 1, 0, 24, 1), BG(2, 2, 1, 28, 2), BG(3, 3, 0, 24, 3)] + scroll(0, 3, 5) + scroll(1, 260, 17) + scroll(2, 9, 300) + scroll(3, 300, 290)
    # ---- tile layers ----
    b.scene('four tile layers', [(0, 0x0f00)] + four + clear, copies=base)
    b.scene('priorities reversed', [(0, 0x0f00), BG(0, 3, 0, 24, 0), BG(1, 2, 1, 28, 1), BG(2, 1, 0, 25, 2), BG(3, 0, 1, 28, 3)] + scroll(0, 500, 250) + scroll(1, 7, 255) + scroll(2, 255, 7) + scroll(3, 129, 400) + clear)
    b.scene('two layers off, equal priorities', [(0, 0x0500), BG(0, 1, 1, 30, 3), BG(2, 1, 0, 26, 1)] + scroll(0, 77, 77) + scroll(2, 400, 3) + clear)
    # ---- sprites over tile layers ----
    shapes = [(sh, sz) for sh in range(3) for sz in range(4)]
    many = [sprite(8 + (i % 6) * 38 - (30 if i == 0 else 0), 4 + (i // 6) * 70 + (rng.randrange(40)), sh, sz, rng.randrange(0, 200), prio=i % 4, pal=rng.randrange(16), deep=i % 2, hflip=(i >> 1) & 1, vflip=(i >> 2) & 1) for i, (sh, sz) in enumerate(shapes)]
    many += [sprite(230, 150, 0, 3, 40, prio=0), sprite(-20, -20, 0, 2, 9, prio=1, deep=1), sprite(100, 60, 0, 3, 77, prio=2), sprite(110, 70, 0, 3, 78, prio=2), sprite(120, 80, 1, 3, 79, prio=1)]
    b.scene('sprites, tiles in a row', [(0, 0x1f40)] + four + clear, many)
    b.scene('sprites, tiles in a grid', [(0, 0x1f00)] + four + clear, many)
    turned = [sprite(20 + i * 52, 10 + (i % 3) * 40, sh, sz, rng.randrange(200), prio=i % 4, pal=i, deep=i & 1, rot=i, double=(i >> 1) & 1) for i, (sh, sz) in enumerate([(0, 2), (0, 3), (1, 2), (2, 3), (1, 3)])]
    mats = [(0, 0x100, 0, 0, 0x100), (1, 0x00e0, 0x0050, -0x0050, 0x00e0), (2, 0x0200, 0, 0, 0x0200), (3, 0x0080, 0x0020, -0x0020, 0x0080), (4, 0, 0x0100, -0x0100, 0)]
    b.scene('sprites rotated and scaled', [(0, 0x1340)] + four + clear, turned + mats)
    # ---- rotating layers ----
    b.scene('mode 1: two tile layers and a rotating one', [(0, 0x0701), BG(0, 1, 0, 24, 0), BG(1, 2, 1, 28, 0), (0x0c, 0 | (1 << 2) | (16 << 8) | (0 << 14))] + scroll(0, 11, 22) + scroll(1, 33, 44) + rot(2, 0x00e0, 0x0050, -0x0050 & 0xffff, 0x00e0, 0x1234, -0x0800) + clear)
    b.scene('mode 1: rotating layer enlarged, repeating', [(0, 0x0401), (0x0c, 1 | (1 << 2) | (16 << 8) | (1 << 14) | 0x2000)] + rot(2, 0x0080, 0x0010, 0xfff0, 0x0080, 0x40000, 0x7000) + clear)
    b.scene('mode 2: two rotating layers', [(0, 0x0c02), (0x0c, 0 | (1 << 2) | (16 << 8) | (2 << 14)), (0x0e, 1 | (1 << 2) | (18 << 8) | (3 << 14) | 0x2000)] + rot(2, 0x0180, 0, 0, 0x0180, 0, 0) + rot(3, 0x0100, 0x0100, 0xff00, 0x0100, -0x3000, 0x2000) + clear)
    b.scene('mode 2 with sprites', [(0, 0x1c42), (0x0c, 2 | (1 << 2) | (16 << 8) | (1 << 14)), (0x0e, 0 | (1 << 2) | (20 << 8) | (0 << 14))] + rot(2, 0x0100, 0, 0, 0x0100, 0x800, 0x800) + rot(3, 0x0090, 0xffd0, 0x0030, 0x0090, 0, 0) + clear, many[:8])
    # ---- windows ----
    win = [(0x40, (30 << 8) | 150), (0x44, (20 << 8) | 100), (0x42, (200 << 8) | 60), (0x46, (120 << 8) | 40)]       # the second window wraps round both edges
    b.scene('two windows', [(0, 0x7f40)] + four + clear + win + [(0x48, 0x1b05), (0x4a, 0x0012)], many)
    objwin = many[:6] + [sprite(60, 30, 0, 3, 5, mode=2), sprite(150, 90, 1, 3, 17, mode=2, deep=1)]
    b.scene('sprite window', [(0, 0x9f40)] + four + clear + [(0x4a, 0x1f03)], objwin)
    b.scene('all three windows', [(0, 0xff40)] + four + clear + win + [(0x48, 0x0e11), (0x4a, 0x1704)], objwin)
    # ---- colour effects ----
    b.scene('two layers blended', [(0, 0x0f00)] + four + clear + [(0x50, 0x0041 | 0x2200), (0x52, 0x080a)])
    b.scene('blend with the levels over full', [(0, 0x0f00)] + four + clear + [(0x50, 0x0043 | 0x2c00), (0x52, 0x1f0d)])
    b.scene('brightening', [(0, 0x1f40)] + four + clear + [(0x50, 0x0092), (0x54, 9)], many)
    b.scene('darkening', [(0, 0x1f40)] + four + clear + [(0x50, 0x00e5), (0x54, 7)], many)
    semi = [sprite(40 + i * 45, 30 + i * 20, 0, 3, 30 + i, prio=i % 3, pal=i, mode=1) for i in range(4)] + many[:5]
    b.scene('sprites marked for blending', [(0, 0x1f40)] + four + clear + [(0x50, 0x2f00), (0x52, 0x0a09)], semi)
    b.scene('marked sprites with brightening set', [(0, 0x1f40)] + four + clear + [(0x50, 0x2090 | 0x0f00), (0x52, 0x0610), (0x54, 12)], semi)
    b.scene('window switching effects off', [(0, 0x3f40)] + four + clear + [(0x40, (50 << 8) | 190), (0x44, (30 << 8) | 130), (0x48, 0x001f), (0x4a, 0x003f), (0x50, 0x00bf), (0x54, 10)], many)
    b.scene('forced blank', [(0, 0x1fc0)] + four + clear, many)
    # ---- bitmap modes ----
    b.data('bitmap3', u16s(r(240 * 160))); b.data('bitmap4', bytes(rng.randrange(256) for _ in range(0x14000))); b.data('bitmap5', u16s(r(160 * 128 * 2)))
    ident = rot(2, 0x100, 0, 0, 0x100, 0, 0)
    hi = [sprite(10 + (i % 6) * 38, 10 + (i // 6) * 60, sh, sz, 512 + rng.randrange(0, 200), prio=i % 4, pal=rng.randrange(16), deep=i % 2) for i, (sh, sz) in enumerate(shapes)] + [sprite(100, 100, 0, 3, 100)]
    b.scene('mode 3', [(0, 0x0403), (0x0c, 0)] + ident + clear, copies=[(0x06000000, 'bitmap3')])
    b.scene('mode 3 enlarged and turned, with sprites', [(0, 0x1443), (0x0c, 1)] + rot(2, 0x00b0, 0x0030, 0xffd0, 0x00b0, 0x1000, 0x2000) + clear, hi)
    b.scene('mode 4, first page', [(0, 0x0404), (0x0c, 0)] + ident + clear, copies=[(0x06000000, 'bitmap4')])
    b.scene('mode 4, second page, reduced', [(0, 0x1454), (0x0c, 2)] + rot(2, 0x0180, 0, 0, 0x0180, 0, 0) + clear, hi)
    b.scene('mode 5, first page', [(0, 0x0405), (0x0c, 0)] + ident + clear, copies=[(0x06000000, 'bitmap5')])
    b.scene('mode 5, second page, turned', [(0, 0x0415), (0x0c, 0)] + rot(2, 0x00c0, 0x0040, 0xffc0, 0x00c0, -0x1000 & 0xfffffff, 0x0800) + clear)
    return b
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', default=os.environ.get('MGBA_SO')); ap.add_argument('--seed', type=int, default=3); ap.add_argument('-v', action='store_true'); ap.add_argument('--save')
    a = ap.parse_args()
    if not a.reference: sys.exit('give the path to mgba_libretro.so with --reference or MGBA_SO')
    b = scenes(random.Random(a.seed)); bad = []
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t); path = tmp / 'video.gba'; path.write_bytes(assemble(tmp, b))
        ref = Reference(a.reference, path); ram = [m for m in ref.maps if m[0] == 0x02000000][0]; m = Machine(path); assert int(m.debug[55]) == 8, 'not taken for a Game Boy Advance cartridge'
        def pictures(step, scene_now, picture):
            """The picture of each scene, taken on the third frame the scene has been up."""
            out = {}; last = 0; held = 0
            for f in range(len(b.scenes) * 6 + 200):
                step(); s = scene_now()
                if s == 0x5a00: break
                held = held + 1 if s == last else 1; last = s
                if held == 3 and s: out[s] = picture()
            return out
        theirs = pictures(lambda: ref.step(0), lambda: struct.unpack('<I', C.string_at(ram[2], 4))[0], lambda: (ref.pic >> 3).astype(np.uint8))
        ours = pictures(lambda: m.step(0), lambda: int(m.debug[EW]), lambda: (np.ascontiguousarray(m.picture[:, :, :3]) >> 3).astype(np.uint8))
        ref.close()
        if int(m.debug[19]): bad.append('the core stopped'); print('FAIL the core stopped: %x at %08x' % (int(m.debug[19]), int(m.debug[20])))
        for k, (name, _, _, _) in enumerate(b.scenes, 1):
            if k not in ours or k not in theirs: bad.append(name); print('FAIL %s: no picture (core %s, reference %s)' % (name, k in ours, k in theirs)); continue
            # darkening: the reference, in the 16-bit colours its libretro core is built for, rounds red and green down and blue up; the core rounds all three as the documentation gives it, so one step is allowed there
            diff = (np.abs(ours[k].astype(int) - theirs[k].astype(int)) > (1 if name == 'darkening' else 0)).any(axis=2); n = int(diff.sum())
            if n:
                bad.append(name); ys, xs = np.nonzero(diff); y, x = int(ys[0]), int(xs[0])
                print('FAIL %s: %d pixels differ, rows %d-%d, columns %d-%d; at (%d,%d) ours %s theirs %s' % (name, n, ys.min(), ys.max(), xs.min(), xs.max(), x, y, tuple(int(v) for v in ours[k][y, x]), tuple(int(v) for v in theirs[k][y, x])))
            elif a.v: print('ok   %s (%d colours)' % (name, len(np.unique(ours[k].reshape(-1, 3), axis=0))))
            if a.save:
                from PIL import Image
                both = np.concatenate([ours[k] << 3, theirs[k] << 3, (diff[:, :, None] * 255).astype(np.uint8).repeat(3, axis=2)], axis=1); Image.fromarray(both).save(os.path.join(a.save, 'scene%02d.png' % k))
    print('scenes: %d, differing: %d' % (len(b.scenes), len(bad))); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
