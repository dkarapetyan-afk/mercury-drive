"""Game Boy Advance save memory on the cartridge's byte-wide bus, against mGBA.

A game carries the name of the library that drives its save memory, and that is how an emulator knows
which it has. Generated cartridges carrying each name work the memory and leave what they read in work
RAM, which must be the same on the core and on mGBA and as the chip's documentation says:

  battery RAM (SRAM_V): bytes written, read back, read as halfwords and words, its 32 KB repeating;
  flash memory of 64 KB (FLASH512_V) and 128 KB (FLASH1M_V): who the chip says it is, the erased state,
    bytes written and that writing only clears bits, a sector erased beside one that is not, the whole
    chip erased, unfinished commands ignored, and for 128 KB the two halves kept apart;
  no name: nothing there.

mGBA does not go by the name but by what a program does first, so the flash programs begin with a
command; and it takes 128 KB for 64 KB until the second half is asked for, so who a 128 KB chip says it
is (a Macronix here) is compared with the documentation only.

Needs mGBA's libretro core (--reference, or MGBA_SO) and the ARM assembler (ARM_PREFIX, default
arm-none-eabi-). Usage: python3 tests/verify_gba_save.py --reference /path/to/mgba_libretro.so [--library LIB] [-v]
"""
import argparse, ctypes as C, os, sys, tempfile
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
from verify_gba_cpu import HEADER, assemble
EW = 0x230000
class Prog:
    def __init__(self): self.out = ['ldr r4, =0x0e000000', 'ldr r5, =0x02000000', 'ldr r6, =0x0e005555', 'ldr r7, =0x0e002aaa']; self.want = []; self.alone = set()
    def put(self, at, v): self.out += ['ldr r0, =0x%x' % (0x0e000000 + at), 'mov r1, #0x%x' % v, 'strb r1, [r0]']
    def get(self, at, want, op='ldrb'): self.out += ['ldr r0, =0x%x' % (0x0e000000 + at), '%s r1, [r0]' % op, 'str r1, [r5], #4']; self.want.append(want); self.pool()
    def pool(self):
        if len(self.want) % 12 == 0: n = len(self.out); self.out += ['b .Lp%d' % n, '.ltorg', '.Lp%d:' % n]
    def cmd(self, v, at=None):
        self.out += ['mov r1, #0xaa', 'strb r1, [r6]', 'mov r1, #0x55', 'strb r1, [r7]']
        if at is None: self.out += ['mov r1, #0x%x' % v, 'strb r1, [r6]']
        else: self.put(at, v)
        self.wait()
    def wait(self): n = len(self.out); self.out += ['mov r2, #0x4000', '.Lw%d:' % n, 'subs r2, r2, #1', 'bne .Lw%d' % n]      # a real chip is busy a while, and mGBA says so
    def byte(self, at, v): self.cmd(0xa0); self.put(at, v); self.wait()
    def text(self, name):
        tail = ['ldr r0, =0x0203fffc', 'ldr r1, =0x5aa5c33c', 'str r1, [r0]', 'done: b done', '.ltorg']
        if name: tail += ['.align 2', '.ascii "%s"' % name, '.byte 0, 0, 0, 0']
        return HEADER + '\n'.join(l if l.startswith('.L') else '    ' + l if not l.endswith(':') else l for l in self.out + tail) + '\n'
def sram():
    p = Prog()
    for at, v in ((0, 0x12), (1, 0x34), (2, 0x56), (0x7fff, 0x9a), (0x5555, 0xaa), (0x2aaa, 0x55)): p.put(at, v)
    for at, v in ((0, 0x12), (1, 0x34), (2, 0x56), (0x7fff, 0x9a), (0x5555, 0xaa), (0x2aaa, 0x55), (3, 0xff), (0x8000, 0x12), (0xffff, 0x9a)): p.get(at, v)
    p.get(2, 0x5656, 'ldrh'); p.get(0, 0x12121212, 'ldr'); return p
def flash(big):
    p = Prog(); man, dev = (0xc2, 0x09) if big else (0x32, 0x1b)
    p.cmd(0x90); p.get(0, man); p.get(1, dev); p.cmd(0xf0); p.get(0, 0xff)
    p.byte(0x0123, 0x5c); p.byte(0x0124, 0x0f); p.byte(0x1123, 0x77); p.byte(0xffff, 0x21)
    for at, v in ((0x0123, 0x5c), (0x0124, 0x0f), (0x1123, 0x77), (0xffff, 0x21), (0x0125, 0xff)): p.get(at, v)
    p.put(0x0125, 0x00); p.get(0x0125, 0xff)                                     # not a command: nothing written
    p.put(0x5555, 0xaa); p.put(0x2aaa, 0x54); p.put(0x5555, 0x90); p.get(0, 0xff)      # a command spelt wrong
    p.byte(0x0200, 0xf0); p.byte(0x0200, 0x3c); p.alone.add(len(p.want)); p.get(0x0200, 0x30)       # only clears bits, says the chip's data sheet; mGBA puts the byte in
    p.get(0x0124, 0x0f0f, 'ldrh'); p.get(0x1120, 0xffffffff, 'ldr')
    if big:
        p.cmd(0xb0); p.put(0, 1); p.get(0x0123, 0xff); p.byte(0x0123, 0x99); p.get(0x0123, 0x99)
        p.cmd(0xb0); p.put(0, 0); p.get(0x0123, 0x5c)
        p.cmd(0xb0); p.put(0, 1); p.get(0x0123, 0x99); p.cmd(0xb0); p.put(0, 0)
    p.cmd(0x80); p.cmd(0x30, 0x0000); p.get(0x0123, 0xff); p.get(0x0200, 0xff); p.get(0x1123, 0x77); p.get(0xffff, 0x21)
    p.cmd(0x30, 0x1000); p.get(0x1123, 0x77)                                     # not armed
    if big: p.cmd(0xb0); p.put(0, 1); p.get(0x0123, 0x99); p.cmd(0xb0); p.put(0, 0)
    p.cmd(0x80); p.cmd(0x10); p.get(0x1123, 0xff); p.get(0xffff, 0xff)
    if big: p.cmd(0xb0); p.put(0, 1); p.get(0x0123, 0xff)
    return p
def none():
    p = Prog(); p.put(5, 0x12)
    for at in (0, 5): p.get(at, 0xff)
    return p
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', default=os.environ.get('MGBA_SO')); ap.add_argument('--library'); ap.add_argument('-v', action='store_true'); a = ap.parse_args(); bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
        elif a.v: print('ok   %s %s' % (what, detail))
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        for name, prog, kind in (('SRAM_V113', sram(), 3), ('FLASH512_V131', flash(False), 4), ('FLASH_V126', flash(False), 4), ('FLASH1M_V103', flash(True), 5), (None, none(), 0)):
            path = Path(t) / 'save.gba'; path.write_bytes(assemble(Path(t), prog.text(name)))
            m = Machine(path, library=a.library); r = Reference(a.reference, path) if a.reference else None
            try:
                for f in range(90):
                    m.step(0)
                    if r: r.step(0)
                got = [int(m.debug[EW + i]) for i in range(len(prog.want))]; end = int(m.debug[EW + 0xffff]); seen = int(m.debug[0x24f000 + 0x1f6])
                ref = None
                if r: ref = list((C.c_uint32 * len(prog.want)).from_address([q for q in r.maps if q[0] == 0x02000000][0][2]))
            finally:
                if r: r.close()
                m.close()
            label = name or 'no name'
            check(label + ': taken for its kind and run to the end', seen == kind and end == 0x5aa5c33c, 'kind %d, end mark %08x' % (seen, end))
            for k, w in enumerate(prog.want):
                x = got[k]; y = ref[k] if ref else w
                check('%s: read %d' % (label, k), x == w and (name is None or y == w or k in prog.alone or (kind == 5 and k < 2)), 'got %x, expected %x, mGBA %x' % (x, w, y))
    print('Game Boy Advance save memory: %s' % ('all checks passed' if not bad else '%d FAILED' % len(bad)))
    sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
