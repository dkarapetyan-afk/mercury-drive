"""Left and Right (or Up and Down) held together.

A pad's direction control is one piece and cannot be pushed both ways, but a keyboard can ask for it:
Left is pressed before Right is let go. Programs are entitled not to expect it. One that finds its way
by the four direction bits as a number reads past the end of its table, and Metal Slug Advance ends up
running data, here and on mGBA alike. So the core passes on neither of the two.

  the register: a generated Game Boy Advance cartridge shows its key register as the picture's colour;
    all sixteen direction combinations, alone and with two buttons, must read as a real pad could;
  every machine: one bundled title of each runs with both opposite pairs held beside a button, and
    must do frame for frame, picture and sound, what it does with the button alone; and Right alone must
    change something, or the comparison would prove nothing.

Needs the ARM assembler (ARM_PREFIX, default arm-none-eabi-) and the built roms/.
Usage: python3 tests/verify_pad_directions.py [--library LIB] [-v]
"""
import argparse, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from verify_gba_cpu import HEADER, assemble
UP, DOWN, LEFT, RIGHT, B, C, A, START = 1, 2, 4, 8, 0x10, 0x20, 0x40, 0x80
TITLES = [('apex', '.bin'), ('solaris', '.iso'), ('spire', '.32x'), ('radiant', '.iso'), ('halo', '.iso'), ('kelp', '.gg'), ('lantern', '.iso'), ('mesa', '.sfc'), ('gyro', '.gba')]
SOURCE = HEADER + """
    mov   r0, #0x04000000
    mov   r1, #0
    strh  r1, [r0]
    add   r2, r0, #0x130
    mov   r3, #0x05000000
loop:
    ldrh  r1, [r2]
    strh  r1, [r3]
    b     loop
"""
def build(tmp): (tmp / 't.gba').write_bytes(assemble(tmp, SOURCE)); return tmp / 't.gba'
def keys(m):
    a = np.asarray(m.picture)[80, 120] >> 3; return 0x3ff & ~(int(a[0]) | (int(a[1]) << 5) | (int(a[2]) << 10))
def run(rom, library, pads):
    m = Machine(rom, library=library); out = []
    for p in pads: m.step(p); out.append((np.asarray(m.picture).tobytes(), np.asarray(m.audio).tobytes()))
    mode, stop = int(m.debug[55]), int(m.debug[19]); m.close(); return mode, stop, out
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--library'); ap.add_argument('-v', action='store_true'); a = ap.parse_args(); bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
        elif a.v: print('ok   %s %s' % (what, detail))
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        m = Machine(build(Path(t)), library=a.library)
        for buttons, held in ((0, 0), (B, 1), (START | A, 8 | 2)):
            for d in range(16):
                for _ in range(3): m.step(d | buttons)
                across = {0: 0, LEFT: 0x20, RIGHT: 0x10, LEFT | RIGHT: 0}[d & 12]; updown = {0: 0, UP: 0x40, DOWN: 0x80, UP | DOWN: 0}[d & 3]
                check('key register, directions %x with buttons %02x' % (d, buttons), keys(m) == (across | updown | held), 'holds %03x, expected %03x' % (keys(m), across | updown | held))
        m.close()
    modes = set(); lead = [0] * 60
    for name, ext in TITLES:
        rom = ROOT / 'roms' / (name + ext); n = 90
        mode, s0, plain = run(rom, a.library, lead + [A] * n); modes.add(mode)
        _, s1, both = run(rom, a.library, lead + [A | LEFT | RIGHT | UP | DOWN] * n)
        _, s2, right = run(rom, a.library, lead + [A | RIGHT] * n)
        off = [f for f in range(len(plain)) if plain[f] != both[f]]
        check('%s (mode %d): both pairs held is nothing held' % (name, mode), not off and not (s0 or s1), 'first differs at frame %d' % off[0] if off else '%d frames alike' % len(plain))
        check('%s (mode %d): Right alone changes something' % (name, mode), any(x != y for x, y in zip(plain, right)) and not s2)
    check('every machine', modes == set(range(9)), 'modes %s' % sorted(modes))
    print('opposite directions: %s' % ('all checks passed' if not bad else '%d FAILED' % len(bad)))
    sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
