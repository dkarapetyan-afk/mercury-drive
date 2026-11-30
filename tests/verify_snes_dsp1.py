"""The DSP-1, the mathematics chip on some Super NES cartridges, against snes9x.

Generated cartridges whose headers name the chip (assembled with ca65) give it every command with
parameters drawn at random and at the edges, and leave what it answers in work RAM, which must be the
same on the core and on snes9x: products, reciprocals, sine and cosine, sums of squares and a vector's
length, turning in two and three dimensions, the three attitude matrices and the commands that use them,
the gyroscope, and the projection with everything that depends on it (an object's place, a raster's
lines of the mode 7 matrix one after another until the next is written away, a point of the screen back on the ground). Where the chip
answers is checked for the three kinds of board: HiROM, and LoROM of up to and over 1 MB.

The chip's command that reads its own tables out is left out: the core has no copy of them, it makes
what it needs of them (sines, reciprocals, roots, powers of two) itself.

Needs ca65 and ld65 (the cc65 package; CA65 and LD65 name them otherwise).
Usage: python3 tests/verify_snes_dsp1.py --reference /path/to/snes9x_libretro.so [--library LIB] [--seed N] [-v]
"""
import argparse, ctypes as C, os, random, struct, subprocess, sys, tempfile
from collections import Counter
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
WRAM = 0x230000; OUT = 0x2000
SOURCE = """
.p816
.smart -
.a8
.i16
.segment "CODE"
reset:
    sei
    clc
    xce
    rep #$18
    sep #$20
    ldx #$1fff
    txs
    lda #$80
    sta $2100
    ldx #0
    ldy #0
next:
    lda f:$%(table)06x,x
    inx
    cmp #$ff
    beq done
    sta f:$%(dr)06x
    lda f:$%(table)06x,x
    sta $10
    inx
    lda f:$%(table)06x,x
    sta $11
    inx
in:
    lda $10
    beq out
    lda f:$%(table)06x,x
    sta f:$%(dr)06x
    inx
    dec $10
    bra in
out:
    lda $11
    beq next
    lda f:$%(dr)06x
    phx
    tyx
    sta f:$7e%(out)04x,x
    plx
    iny
    dec $11
    bra out
done:
    lda f:$%(sr)06x
    sta f:$7e0101
    lda #$a7
    sta f:$7e0100
forever:
    bra forever
"""
# command: (parameter words, result words)
OPS = {0x00: (2, 1), 0x20: (2, 1), 0x10: (2, 2), 0x30: (2, 2), 0x04: (2, 2), 0x24: (2, 2), 0x08: (3, 2), 0x18: (4, 1), 0x38: (4, 1), 0x28: (3, 1), 0x0c: (3, 2), 0x2c: (3, 2),
       0x1c: (6, 3), 0x3c: (6, 3), 0x02: (7, 4), 0x06: (3, 3), 0x0a: (1, 16), 0x0e: (2, 2), 0x01: (4, 0), 0x11: (4, 0), 0x21: (4, 0), 0x0d: (3, 3), 0x1d: (3, 3), 0x2d: (3, 3),
       0x03: (3, 3), 0x13: (3, 3), 0x23: (3, 3), 0x0b: (3, 1), 0x1b: (3, 1), 0x2b: (3, 1), 0x14: (6, 3), 0x0f: (1, 1), 0x2f: (1, 1)}
EDGES = [0, 1, -1, 2, 0x3fff, 0x4000, 0x4001, -0x4000, 0x7fff, -0x7fff, -0x8000, 0x100, -0x100, 0x1234]
def program(rng, rounds):
    """The table the cartridge works through, and what each result word is of."""
    tab = bytearray(); what = []
    def give(op, par):
        nin, nout = OPS[op]; tab.extend([op, nin * 2, nout * 2]); tab.extend(struct.pack('<%dh' % nin, *par)); what.extend([op] * nout)
    val = lambda lim=0x8000: rng.choice(EDGES) if lim == 0x8000 and rng.random() < 0.2 else rng.randint(-lim, lim - 1) if rng.random() < 0.7 else rng.randint(-200, 200)
    for r in range(rounds):
        for op in (0x00, 0x20, 0x10, 0x30, 0x04, 0x24, 0x08, 0x18, 0x38, 0x0c, 0x2c, 0x1c, 0x3c):
            par = [val() for _ in range(OPS[op][0])]
            if op in (0x10, 0x30): par[1] = rng.randint(-15, 15)
            give(op, par)
        give(0x28, [val(0x4000) for _ in range(3)])
        for m in range(3):
            give(0x01 + 0x10 * m, [val(), val(), val(), val()])
            for op in (0x0d, 0x03, 0x0b): give(op + 0x10 * m, [val(0x6000) for _ in range(3)])
        give(0x14, [val(), val(0x3000), val(), val(0x3fff), val(0x3fff), val()])
        # the projection as games set it up, and what depends on it
        give(0x02, [val(0x4000), val(0x4000), rng.randint(0, 0x2000), rng.randint(0x100, 0x1000), rng.randint(0x80, 0x800), val(), rng.randint(-0x3f00, 0x3f00) if r % 3 else rng.randint(0x2000, 0x3800)])
        for _ in range(3): give(0x06, [val(0x4000), val(0x4000), val(0x2000)])
        give(0x0a, [rng.randint(-100, 100)]); tab.extend(bytes((0x80, 0, 0)) * 8); give(0x0e, [rng.randint(-128, 127), rng.randint(-100, 100)])
        give(0x0f, [val()]); give(0x2f, [val()])
    tab.append(0xff); return bytes(tab), what
def build(tmp, layout, table):
    hi = layout == 'HiROM'; size = 0x200000 if layout == 'LoROM over 1 MB' else 0x100000
    place = dict(HiROM=(0xc10000, 0x006000, 0x007000)).get(layout) or ((0x018000, 0x600000, 0x604000) if size > 0x100000 else (0x018000, 0x308000, 0x30c000))
    (tmp / 'd.s').write_text(SOURCE % dict(table=place[0], dr=place[1], sr=place[2], out=OUT))
    (tmp / 'd.cfg').write_text('MEMORY { ROM: start=$8000, size=$7000; }\nSEGMENTS { CODE: load=ROM, start=$8000; }\n')
    subprocess.run([os.environ.get('CA65', 'ca65'), '--cpu', '65816', '-o', 'd.o', 'd.s'], cwd=tmp, check=True)
    subprocess.run([os.environ.get('LD65', 'ld65'), '-C', 'd.cfg', '-o', 'd.bin', 'd.o'], cwd=tmp, check=True)
    code = (tmp / 'd.bin').read_bytes(); rom = bytearray(size); at = 0x8000 if hi else 0; rom[at:at + len(code)] = code
    t = 0x10000 if hi else 0x8000; assert len(table) <= 0x7000, len(table); rom[t:t + len(table)] = table
    h = 0xffc0 if hi else 0x7fc0; rom[h:h + 21] = b'MATHS CHIP TEST      '; rom[h + 0x15] = 0x21 if hi else 0x20; rom[h + 0x16] = 0x03; rom[h + 0x17] = 0x0b if size > 0x100000 else 0x0a
    struct.pack_into('<H', rom, h + 0x3c, 0x8000); rom[h + 0x1c:h + 0x20] = b'\xff\xff\0\0'; chk = sum(rom) & 0xffff; struct.pack_into('<HH', rom, h + 0x1c, chk ^ 0xffff, chk)
    p = tmp / (layout.replace(' ', '_') + '.sfc'); p.write_bytes(bytes(rom)); return p
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', required=True); ap.add_argument('--library'); ap.add_argument('--seed', type=int, default=1); ap.add_argument('-v', action='store_true'); a = ap.parse_args(); bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
        elif a.v: print('ok   %s %s' % (what, detail))
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        for k, (layout, rounds) in enumerate((('HiROM', 30), ('HiROM', 30), ('LoROM', 6), ('LoROM over 1 MB', 6))):
            table, what = program(random.Random(a.seed * 100 + k), rounds); path = build(Path(t), layout, table); n = len(what) * 2
            r = Reference(a.reference, path)
            for f in range(40): r.step(0)
            want = np.frombuffer(C.string_at(r.memory, OUT + n), dtype=np.uint8).copy(); r.close()
            m = Machine(path, library=a.library)
            for f in range(40): m.step(0)
            got = np.array([int(m.debug[WRAM + i]) for i in range(OUT + n)], dtype=np.uint8); stop = int(m.debug[19]); m.close()
            check('%s %d: run to the end' % (layout, k), got[0x100] == want[0x100] == 0xa7 and not stop, 'end marks %02x and %02x' % (got[0x100], want[0x100]))
            check('%s %d: the status register' % (layout, k), got[0x101] & 0x80 and want[0x101] & 0x80, '%02x and %02x' % (got[0x101], want[0x101]))
            g = got[OUT:].view('<i2'); w = want[OUT:].view('<i2'); wrong = Counter(); seen = Counter(what); first = {}
            for i, op in enumerate(what):
                if g[i] != w[i]: wrong[op] += 1; first.setdefault(op, (int(g[i]), int(w[i])))
            for op in sorted(seen): check('%s %d: command %02X' % (layout, k, op), not wrong[op], '%d of %d words differ%s' % (wrong[op], seen[op], ', first %d against %d' % first[op] if wrong[op] else ''))
    print('DSP-1: %s' % ('all checks passed' if not bad else '%d FAILED' % len(bad)))
    sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
