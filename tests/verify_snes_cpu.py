"""Differential test of the Super NES processor (65816) against snes9x.

Each generated cartridge holds one random program: a few hundred instructions drawn from the whole
instruction set over every addressing mode, in both register widths for the accumulator and for the
index registers, in native and in emulation mode, with forward branches both ways, subroutine calls
(JSR/RTS, JSL/RTL), pushes and pulls, block moves, and decimal additions and subtractions. It ends
by writing every register (A, X, Y, D, S, P, the data bank, and whether it was in emulation mode)
to work RAM. The core and snes9x (through its libretro build) each run it, and the registers and
all 128 KB of work RAM must come out the same. A marker the program writes last shows that both
really ran it to the end; the few programs whose random stores send them wild on both are left out
and counted.

What the generator keeps away from: memory outside work RAM (hardware registers answer differently
before the rest of the machine exists), decimal arithmetic on operands that are not decimal digits
(the chip's result there is not what either emulator promises), moving the stack pointer or the
direct page register, interrupts, BRK, COP, WAI and STP. Instruction timing is not compared.

Usage: python3 tests/verify_snes_cpu.py --reference /path/to/snes9x_libretro.so [--programs N] [--seed N]
"""
import argparse, ctypes as C, random, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
WRAM = 0x230000; OUT = 0x1800
MODES1 = {'(dp,X)': 0x01, 'sr,S': 0x03, 'dp': 0x05, '[dp]': 0x07, '#': 0x09, 'abs': 0x0d, 'long': 0x0f, '(dp),Y': 0x11, '(dp)': 0x12, '(sr,S),Y': 0x13,
          'dp,X': 0x15, '[dp],Y': 0x17, 'abs,Y': 0x19, 'abs,X': 0x1d, 'long,X': 0x1f}
class Gen:
    def __init__(self, rng): self.r = rng; self.m8 = False; self.x8 = False; self.e = False; self.code = bytearray(); self.used = {}
    def note(self, k): self.used[k] = self.used.get(k, 0) + 1
    def imm(self, wide): return [self.r.getrandbits(8)] + ([self.r.getrandbits(8)] if wide else [])
    def operand(self, mode):
        """Operand bytes for a memory mode, kept inside work RAM whatever the index registers hold."""
        r = self.r
        if mode in ('dp', 'dp,X', 'dp,Y', '(dp)', '(dp,X)', '(dp),Y'): return [r.randrange(0, 0xe0)]
        if mode in ('[dp]', '[dp],Y'): return [r.choice((0xf0, 0xf3))]              # the two long pointers the prologue stores
        if mode in ('sr,S', '(sr,S),Y'): return [r.randrange(1, 0x20)]
        if mode in ('abs', 'abs,X', 'abs,Y'): a = r.randrange(0x2000, 0xf000); return [a & 255, a >> 8]
        a = r.randrange(0x2000, 0xf000); return [a & 255, a >> 8, 0x7e]
    def ok(self, mode): return not (mode in ('dp,X', 'dp,Y', '(dp,X)') and not self.x8)   # a 16-bit index would reach beyond the direct page's RAM
    def simple(self):
        """One instruction that touches neither the stack, the widths nor the flow of control."""
        r = self.r; k = r.randrange(11); wm = not self.m8; wx = not self.x8
        if k == 0:
            op = r.choice((0, 1, 2, 3, 5, 6, 7)); self.note('accumulator #'); return [(op << 5) | 0x09] + self.imm(wm)
        if k == 1:
            op = r.randrange(8); mode = r.choice([m for m in MODES1 if m != '#' and self.ok(m)]); self.note('accumulator ' + mode); return [(op << 5) | MODES1[mode]] + self.operand(mode)
        if k == 2:
            op = r.choice((0xa2, 0xa0, 0xe0, 0xc0)); self.note('index #'); return [op] + self.imm(wx)
        if k == 3:
            table = {0xa6: 'dp', 0xae: 'abs', 0xb6: 'dp,Y', 0xbe: 'abs,Y', 0xa4: 'dp', 0xac: 'abs', 0xb4: 'dp,X', 0xbc: 'abs,X', 0x86: 'dp', 0x8e: 'abs', 0x96: 'dp,Y', 0x84: 'dp', 0x8c: 'abs', 0x94: 'dp,X',
                     0xe4: 'dp', 0xec: 'abs', 0xc4: 'dp', 0xcc: 'abs', 0x64: 'dp', 0x74: 'dp,X', 0x9c: 'abs', 0x9e: 'abs,X'}
            op = r.choice([o for o, m in table.items() if self.ok(m)]); self.note('index and STZ memory'); return [op] + self.operand(table[op])
        if k == 4:
            table = {0x06: 'dp', 0x0e: 'abs', 0x16: 'dp,X', 0x1e: 'abs,X'}; base = r.choice([o for o, m in table.items() if self.ok(m)]); op = r.choice((0, 1, 2, 3, 6, 7)); self.note('shift and count memory')
            return [(op << 5) | base] + self.operand(table[base])
        if k == 5: self.note('shift and count A'); return [r.choice((0x0a, 0x2a, 0x4a, 0x6a, 0x1a, 0x3a))]
        if k == 6: self.note('count and transfer'); return [r.choice((0xe8, 0xca, 0xc8, 0x88, 0xaa, 0xa8, 0x8a, 0x98, 0x9b, 0xbb, 0xba, 0x3b, 0x7b, 0xeb, 0xea))]
        if k == 7: self.note('flags'); return [r.choice((0x18, 0x38, 0xb8))]
        if k == 8:
            table = {0x24: 'dp', 0x2c: 'abs', 0x34: 'dp,X', 0x3c: 'abs,X', 0x04: 'dp', 0x0c: 'abs', 0x14: 'dp', 0x1c: 'abs'}; op = r.choice([o for o, m in table.items() if self.ok(m)]); self.note('bit tests'); return [op] + self.operand(table[op])
        if k == 9: self.note('BIT #'); return [0x89] + self.imm(wm)
        self.note('WDM'); return [0x42, r.getrandbits(8)]
    def widths(self):
        r = self.r; mask = r.choice((0x20, 0x10, 0x30)) | r.choice((0, 0x01, 0x40, 0x80, 0x02, 0xc3)); setting = r.random() < 0.5
        if not self.e:
            if mask & 0x20: self.m8 = setting
            if mask & 0x10: self.x8 = setting
        self.note('SEP' if setting else 'REP'); return [0xe2 if setting else 0xc2, mask]
    def item(self):
        r = self.r; k = r.random(); c = self.code
        if k < 0.62: c += bytes(self.simple())
        elif k < 0.70: c += bytes(self.widths())
        elif k < 0.76:                                                             # a conditional branch over a few instructions
            body = bytearray()
            for _ in range(r.randrange(1, 4)): body += bytes(self.simple())
            c += bytes([r.choice((0x10, 0x30, 0x50, 0x70, 0x90, 0xb0, 0xd0, 0xf0, 0x80)), len(body)]) + body; self.note('branch')
        elif k < 0.80:                                                             # BRL over a few
            body = bytearray()
            for _ in range(r.randrange(1, 4)): body += bytes(self.simple())
            c += bytes([0x82, len(body), 0]) + body; self.note('BRL')
        elif k < 0.86:                                                             # pushes and pulls of the registers
            wm = not self.m8; wx = not self.x8; op = r.choice((0x48, 0x68, 0xda, 0xfa, 0x5a, 0x7a, 0x0b, 0x4b, 0x8b, 0xf4, 0xd4, 0x62))
            c += bytes([op] + ([r.getrandbits(8), r.getrandbits(8)] if op in (0xf4, 0x62) else [r.randrange(0, 0xe0)] if op == 0xd4 else [])); self.note('stack')
        elif k < 0.90:                                                             # flags kept over a few instructions that change them
            keep = (self.m8, self.x8); c.append(0x08)
            for _ in range(r.randrange(1, 4)): c += bytes(self.simple() if r.random() < 0.7 else self.widths())
            c.append(0x28); self.m8, self.x8 = keep; self.note('PHP ... PLP')
        elif k < 0.94:                                                             # a subroutine, called near or far
            far = r.random() < 0.4; body = bytearray()
            for _ in range(r.randrange(1, 4)): body += bytes(self.simple())
            body.append(0x6b if far else 0x60); here = 0x8000 + len(c); skip = [0x80, len(body)]
            target = here + (4 if far else 3) + 2
            c += bytes(([0x22, target & 255, target >> 8, 0x00] if far else [0x20, target & 255, target >> 8]) + skip) + body; self.note('JSL ... RTL' if far else 'JSR ... RTS')
        elif k < 0.96 and not self.e:                                              # decimal arithmetic on decimal digits
            wide = not self.m8; bcd = lambda: [r.randrange(10) | (r.randrange(10) << 4) for _ in range(2 if wide else 1)]
            c += bytes([0xf8, r.choice((0x18, 0x38)), 0xa9] + bcd() + [r.choice((0x69, 0xe9))] + bcd() + [0xd8]); self.note('decimal')
        elif k < 0.975 and not self.e:                                             # a block move inside work RAM, then the data bank put back
            n = r.randrange(0, 24); src = r.randrange(0x2000, 0xe000); dst = r.randrange(0x2000, 0xe000); op = r.choice((0x54, 0x44))
            c += bytes([0xc2, 0x30, 0xa9, n, 0, 0xa2, src & 255, src >> 8, 0xa0, dst & 255, dst >> 8, op, 0x7f, 0x7e, 0xe2, 0x20, 0xa9, 0x7e, 0x48, 0xab]); self.m8 = True; self.x8 = False; self.note('MVN' if op == 0x54 else 'MVP')
        elif k < 0.99:                                                             # into emulation mode or out of it
            self.e = not self.e; c += bytes([0x38 if self.e else 0x18, 0xfb]); self.note('XCE')
            if self.e: self.m8 = self.x8 = True
        else: c += bytes([0x4c, (0x8000 + len(c) + 3) & 255, (0x8000 + len(c) + 3) >> 8]); self.note('JMP')
def cartridge(rng, items):
    g = Gen(rng); c = g.code
    c += bytes([0x78, 0x18, 0xfb, 0xc2, 0x30, 0xa2, 0xff, 0x1e, 0x9a, 0xa9, 0x00, 0x10, 0x5b, 0xe2, 0x20, 0xa9, 0x7e, 0x48, 0xab, 0xc2, 0x20])   # native, stack $1EFF, direct page $1000, data bank $7E
    c += bytes([0xa9, 0x00, 0x30, 0x85, 0xf0, 0xa9, 0x7e, 0x00, 0x85, 0xf2, 0xa9, 0x00, 0x40, 0x85, 0xf3, 0xa9, 0x7e, 0x00, 0x85, 0xf5])            # long pointers $7E3000 and $7E4000 at dp $F0 and $F3
    c += bytes([0xa9] + g.imm(True) + [0xa2] + g.imm(True) + [0xa0] + g.imm(True))
    while len(g.used) < 1 or sum(g.used.values()) < items: g.item()
    o = lambda a: [0x8f, (OUT + a) & 255, (OUT + a) >> 8, 0x7e]                                                                                   # STA $7E18xx
    c += bytes([0x08, 0x18, 0xfb, 0x08, 0xc2, 0x30] + o(0) + [0x8a] + o(2) + [0x98] + o(4) + [0x7b] + o(6) + [0x3b] + o(8) + [0xe2, 0x20, 0x68] + o(12) + [0x68] + o(10) + [0x8b, 0x68] + o(11) + [0xa9, 0xa5] + o(14) + [0x80, 0xfe])
    assert len(c) < 0x7f00, len(c)
    rom = bytearray(0x20000); rom[0:len(c)] = c; rom[0x7fc0:0x7fd5] = b'MERCURY DRIVE TEST   '; rom[0x7fd5] = 0x20; rom[0x7fd6] = 0; rom[0x7fd7] = 7; rom[0x7fd8] = 0; rom[0x7fd9] = 1
    trap = 0x7f00; rom[trap] = 0x80; rom[trap + 1] = 0xfe                                                                                          # anything unexpected lands on a loop
    for v in range(0x7fe0, 0x8000, 2): rom[v] = 0x00; rom[v + 1] = 0xff
    rom[0x7ffc] = 0x00; rom[0x7ffd] = 0x80; rom[0x7fdc:0x7fe0] = b'\xff\xff\x00\x00'; s = sum(rom) & 0xffff; rom[0x7fde] = s & 255; rom[0x7fdf] = s >> 8; rom[0x7fdc] = (s ^ 0xffff) & 255; rom[0x7fdd] = (s ^ 0xffff) >> 8
    return bytes(rom), g.used
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', required=True); ap.add_argument('--programs', type=int, default=60); ap.add_argument('--seed', type=int, default=1)
    ap.add_argument('--items', type=int, default=220); ap.add_argument('--verbose', action='store_true'); a = ap.parse_args()
    bad = 0; kinds = {}; ran = 0; astray = 0
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as tmp:
        for t in range(a.programs):
            rom, used = cartridge(random.Random(a.seed * 10000 + t), a.items); path = Path(tmp) / ('cpu%d.sfc' % t); path.write_bytes(rom)
            for k, v in used.items(): kinds[k] = kinds.get(k, 0) + v
            # snes9x keeps a little of the previous cartridge's processor state across loads in one process (seen as a
            # stray byte pushed at the old stack pointer), so it is reset once more and its RAM put back to its power-on fill
            ref = Reference(a.reference, path); ref.lib.retro_reset(); C.memset(ref.memory, 0x55, 0x20000)
            for _ in range(4): ref.step(0)
            want = np.frombuffer(C.string_at(ref.memory, 0x20000), dtype=np.uint8).copy(); ref.close()
            m = Machine(path); assert int(m.debug[55]) == 7, 'not taken for a Super NES cartridge'
            for _ in range(4): m.step(0)
            got = (np.array(m.debug[WRAM:WRAM + 0x20000]) & 255).astype(np.uint8)
            if want[OUT + 14] != 0xa5 and got[OUT + 14] != 0xa5: astray += 1; continue      # a random store hit the stack or a pointer and the program ran wild, on both
            if want[OUT + 14] != 0xa5: print('FAIL program %d: the reference did not run it to the end and the core did' % t); bad += 1; continue
            ran += 1; names = ('A', 'X', 'Y', 'D', 'S'); regs = lambda w: ', '.join('%s %04x' % (n, w[OUT + 2 * i] | (w[OUT + 2 * i + 1] << 8)) for i, n in enumerate(names)) + ', P %02x, data bank %02x, emulation %d' % (w[OUT + 10], w[OUT + 11], w[OUT + 12] & 1)
            diff = np.flatnonzero(got != want); ok = diff.size == 0 and int(m.debug[19]) == 0; bad += not ok
            if a.verbose or not ok:
                print('%s program %d (%d kinds of instruction)' % ('ok  ' if ok else 'FAIL', t, len(used)))
                if not ok: print('     core:      %s%s\n     reference: %s\n     %d bytes of work RAM differ, first at %05x: core %02x, reference %02x' % (regs(got), '  (stopped at %06x)' % int(m.debug[20]) if int(m.debug[19]) else '', regs(want),
                                 diff.size, int(diff[0]) if diff.size else 0, int(got[diff[0]]) if diff.size else 0, int(want[diff[0]]) if diff.size else 0))
    assert ran * 10 >= a.programs * 8, 'too few programs ran to the end on the reference (%d of %d): the test shows little' % (ran, a.programs)
    print('programs: %d, run to the end by both: %d, ran wild on both and left out: %d, instructions and groups generated: %d of %d kinds, mismatching programs: %d' % (a.programs, ran, astray, sum(kinds.values()), len(kinds), bad)); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
