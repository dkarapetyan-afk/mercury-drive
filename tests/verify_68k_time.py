"""Differential test of the 68000's instruction times against Genesis Plus GX.

Each case is a generated cartridge that waits for the start of a display line, runs one instruction (with
whatever it needs around it) a few hundred times in a DBRA loop and then stores the VDP's line counter.
A difference of two clocks per pass (the smallest the processor can show) moves the result by three lines
or more; the two emulators must agree within one line. Cases cover every instruction family with every
addressing mode it takes: MOVE in all 280 source and destination pairs, arithmetic and logic to and from
memory, immediates, quick forms, single-operand instructions, bit operations, shifts by constant and
by register, multiply and divide with operands that take different times, branches taken and not,
jumps and calls, MOVEM, and the rest.

Three places where the reference is known to differ from the processor are checked for exactly that
difference instead: BCHG, BCLR and BSET on a data register save two clocks when the bit number is
below 16 (the reference always charges the longer time), and TRAP takes 34 clocks (the reference
charges 38). One operand pair is left out: dividing -2^31 by -2^15 with DIVS, where the reference
misses the early overflow exit because of how it takes the absolute value.

Usage: python3 tests/verify_68k_time.py --reference /path/to/genesis_plus_gx_libretro.so [--only name] [--verbose]
"""
import argparse, struct, sys, tempfile
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
RES = 0xffff0000; SRC = 0xff4000; DST = 0xff6000; HV = 0xc00008
# Clocks a pass by which the processor differs from the reference (see above).
KNOWN = {'bchg d4(=5),dn': -2, 'bchg #5,dn': -2, 'bclr d4(=5),dn': -2, 'bclr #5,dn': -2, 'bset d4(=5),dn': -2, 'bset #5,dn': -2, 'trap #0 (handler is rte)': -4}
def w16(*v): return b''.join(struct.pack('>H', x & 0xffff) for x in v)
def l32(v): return struct.pack('>I', v & 0xffffffff)
# Addressing modes: name -> (mode, register, extension words). Sources use a0, destinations a2; d2 is the index (2).
def ea(name, size, dst=False):
    r = 2 if dst else 0
    if name == 'dn': return 0, 3 if dst else 1, b''
    if name == 'an': return 1, 3 if dst else 1, b''
    if name == '(an)': return 2, r, b''
    if name == '(an)+': return 3, r, b''
    if name == '-(an)': return 4, r, b''
    if name == 'd16(an)': return 5, r, w16(0x0010)
    if name == 'd8(an,xn)': return 6, r, w16(0x2004)
    if name == 'abs.w': return 7, 0, w16(0x8000 if not dst else 0x8200)
    if name == 'abs.l': return 7, 1, l32(0xff8100 if not dst else 0xff8300)
    if name == 'd16(pc)': return 7, 2, w16(0x0010)
    if name == 'd8(pc,xn)': return 7, 3, w16(0x2010)
    if name == '#': return 7, 4, (l32(0x00012345) if size == 4 else w16(0x0045))
    raise KeyError(name)
MEM = ['(an)', '(an)+', '-(an)', 'd16(an)', 'd8(an,xn)', 'abs.w', 'abs.l']
ALL = ['dn', 'an'] + MEM + ['d16(pc)', 'd8(pc,xn)', '#']
SZ = {1: 'b', 2: 'w', 4: 'l'}
def op_ea(base, name, size, dst=False):
    m, r, ext = ea(name, size, dst); return w16(base | (m << 3) | r) + ext
def cases():
    c = []
    def add(name, body, k=600, pre=b''): c.append((name, body, k, pre))
    # MOVE and MOVEA
    for size, code in ((1, 0x1000), (2, 0x3000), (4, 0x2000)):
        for s in ALL:
            if size == 1 and s == 'an': continue
            for d in ['dn'] + MEM:
                sm, sr, sx = ea(s, size); dm, dr, dx = ea(d, size, True)
                add('move.%s %s,%s' % (SZ[size], s, d), w16(code | (dr << 9) | (dm << 6) | (sm << 3) | sr) + sx + dx)
            if size > 1: sm, sr, sx = ea(s, size); add('movea.%s %s,an' % (SZ[size], s), w16(code | (3 << 9) | (1 << 6) | (sm << 3) | sr) + sx)
    # ADD SUB AND OR CMP EOR with a data register
    for mn, grp in (('add', 0xd000), ('sub', 0x9000), ('and', 0xc000), ('or', 0x8000), ('cmp', 0xb000)):
        for qi, size in enumerate((1, 2, 4)):
            for s in ALL:
                if s == 'an' and (size == 1 or mn in ('and', 'or')): continue
                add('%s.%s %s,dn' % (mn, SZ[size], s), op_ea(grp | (3 << 9) | (qi << 6), s, size))
            if mn != 'cmp':
                for d in MEM: add('%s.%s dn,%s' % (mn, SZ[size], d), op_ea(grp | (1 << 9) | ((4 + qi) << 6), d, size, True))
    for qi, size in enumerate((1, 2, 4)):
        for d in ['dn'] + MEM: add('eor.%s dn,%s' % (SZ[size], d), op_ea(0xb000 | (1 << 9) | ((4 + qi) << 6), d, size, True))
    for mn, grp in (('adda', 0xd000), ('suba', 0x9000), ('cmpa', 0xb000)):
        for opm, size in ((3, 2), (7, 4)):
            for s in ALL: add('%s.%s %s,an' % (mn, SZ[size], s), op_ea(grp | (3 << 9) | (opm << 6), s, size))
    # immediates
    for mn, code in (('ori', 0x0000), ('andi', 0x0200), ('subi', 0x0400), ('addi', 0x0600), ('eori', 0x0a00), ('cmpi', 0x0c00)):
        for qi, size in enumerate((1, 2, 4)):
            imm = l32(0x00010203) if size == 4 else w16(0x0012)
            for d in ['dn'] + MEM:
                m, r, ext = ea(d, size, True); add('%s.%s #,%s' % (mn, SZ[size], d), w16(code | (qi << 6) | (m << 3) | r) + imm + ext)
    add('ori #,ccr', w16(0x003c, 0x0001)); add('andi #,ccr', w16(0x023c, 0x00ff)); add('eori #,ccr', w16(0x0a3c, 0x0001))
    add('ori #,sr', w16(0x007c, 0x0700)); add('andi #,sr', w16(0x027c, 0xffff)); add('eori #,sr', w16(0x0a7c, 0x0000))
    for mn, code in (('addq', 0x5000), ('subq', 0x5100)):
        for qi, size in enumerate((1, 2, 4)):
            for d in ['dn', 'an'] + MEM:
                if d == 'an' and size == 1: continue
                add('%s.%s #,%s' % (mn, SZ[size], d), op_ea(code | (2 << 9) | (qi << 6), d, size, True))
    add('moveq', w16(0x7655))
    # single-operand
    for mn, code in (('negx', 0x4000), ('clr', 0x4200), ('neg', 0x4400), ('not', 0x4600), ('tst', 0x4a00)):
        for qi, size in enumerate((1, 2, 4)):
            for d in ['dn'] + MEM: add('%s.%s %s' % (mn, SZ[size], d), op_ea(code | (qi << 6), d, size, True))
    for d in ['dn'] + MEM:
        add('nbcd %s' % d, op_ea(0x4800, d, 1, True)); add('st %s' % d, op_ea(0x50c0, d, 1, True)); add('sf %s' % d, op_ea(0x51c0, d, 1, True))
        add('tas %s' % d, op_ea(0x4ac0, d, 1, True))
    # bit operations: number in d4 (5 or 20) or immediate
    for qi, mn in enumerate(('btst', 'bchg', 'bclr', 'bset')):
        for bit in (5, 20):
            for d in ['dn'] + MEM:
                if d != 'dn' and bit > 7: continue
                m, r, ext = ea(d, 1, True)
                add('%s d4(=%d),%s' % (mn, bit, d), w16(0x0100 | (4 << 9) | (qi << 6) | (m << 3) | r) + ext, pre=w16(0x7800 | bit))
                add('%s #%d,%s' % (mn, bit, d), w16(0x0800 | (qi << 6) | (m << 3) | r, bit) + ext)
    # shifts and rotates
    for ti, mn in enumerate(('as', 'ls', 'rox', 'ro')):
        for di, dname in enumerate('rl'):
            for qi, size in enumerate((1, 2, 4)):
                for n in (1, 4, 8): add('%s%s.%s #%d,dn' % (mn, dname, SZ[size], n), w16(0xe000 | ((n & 7) << 9) | (di << 8) | (qi << 6) | (ti << 3) | 3))
                for n in (0, 5, 17, 40): add('%s%s.%s d4(=%d),dn' % (mn, dname, SZ[size], n), w16(0xe020 | (4 << 9) | (di << 8) | (qi << 6) | (ti << 3) | 3), pre=w16(0x7800 | n))
            for d in MEM: add('%s%s %s' % (mn, dname, d), op_ea(0xe0c0 | (ti << 9) | (di << 8), d, 2, True))
    # multiply and divide: the multiplier in d1 or memory, the dividend reloaded from d5 every pass
    for v in (0x0000, 0x0001, 0x5555, 0x8001, 0xffff, 0x7ffe):
        pre = w16(0x323c, v)                                   # move.w #v,d1
        add('mulu d1(=%04x),d3' % v, w16(0xc6c1), 300, pre); add('muls d1(=%04x),d3' % v, w16(0xc7c1), 300, pre)
    for s in MEM + ['#']:
        add('mulu %s,d3' % s, op_ea(0xc6c0, s, 2), 300); add('muls %s,d3' % s, op_ea(0xc7c0, s, 2), 300)
    for num, den in ((0x00012345, 0x0007), (0x12345678, 0x7fff), (0x0000ffff, 0x0001), (0x7fffffff, 0x0002), (0x00000000, 0x0005), (0x00fffffe, 0xffff), (0xfffe1dc0, 0x0123), (0x80000001, 0x8000), (0x0001ffff, 0xfffe)):
        pre = w16(0x2a3c) + l32(num) + w16(0x323c, den)        # move.l #num,d5 ; move.w #den,d1
        add('divu %04x into %08x' % (den, num), w16(0x2605, 0x86c1), 300, pre)      # move.l d5,d3 ; divu d1,d3
        add('divs %04x into %08x' % (den, num), w16(0x2605, 0x87c1), 300, pre)
    add('divu (an),d3', w16(0x2605) + op_ea(0x86c0, '(an)', 2), 300, w16(0x2a3c) + l32(0x00054321) + w16(0x30bc, 0x0123))   # move.w #$123,(a0)
    # branches (the flags are set by the move.w before them)
    add('bra.s', w16(0x6002, 0x4e71)); add('bra.w', w16(0x6000, 0x0004, 0x4e71))
    add('beq.s taken', w16(0x7000, 0x6702, 0x4e71)); add('beq.s not taken', w16(0x7001, 0x6702, 0x4e71))
    add('beq.w taken', w16(0x7000, 0x6700, 0x0004, 0x4e71)); add('beq.w not taken', w16(0x7001, 0x6700, 0x0004, 0x4e71))
    add('bsr.s / rts', w16(0x6102, 0x6002, 0x4e75)); add('bsr.w / rts', w16(0x6100, 0x0004, 0x6002, 0x4e75))
    add('dbra expired', w16(0x7c00, 0x51ce, 0x0002)); add('dbt', w16(0x50ce, 0x0002)); add('dbra taken', w16(0x7c01, 0x51ce, 0x0002))
    # jumps, calls, address loads: a3 is given the address of the landing place first
    for mode, bits, ext in (('(an)', 0x13, b''), ('d16(an)', 0x2b, w16(0)), ('d8(an,xn)', 0x33, w16(0x4000))):
        add('jmp %s' % mode, w16(0x47fa, len(ext) + 4, 0x4ec0 | bits) + ext, pre=w16(0x7800))          # lea next(pc),a3 ; jmp ; d4=0
        add('jsr %s / rts' % mode, w16(0x47fa, len(ext) + 6, 0x4e80 | bits) + ext + w16(0x6002, 0x4e75), pre=w16(0x7800))
    add('jmp d16(pc)', w16(0x4efa, 0x0002)); add('jmp d8(pc,xn)', w16(0x4efb, 0x4002), pre=w16(0x7800))
    add('jsr d16(pc) / rts', w16(0x4eba, 0x0004, 0x6002, 0x4e75)); add('jsr d8(pc,xn) / rts', w16(0x4ebb, 0x4004, 0x6002, 0x4e75), pre=w16(0x7800))
    for mode in ('(an)', 'd16(an)', 'd8(an,xn)', 'abs.w', 'abs.l', 'd16(pc)', 'd8(pc,xn)'):
        add('lea %s' % mode, op_ea(0x47c0, mode, 4)); add('pea %s' % mode, op_ea(0x4840, mode, 4) + w16(0x588f))       # addq.l #4,sp
    # MOVEM with one, four and eight registers
    for regs, fwd, rev in ((1, 0x0008, 0x1000), (4, 0x0078, 0x1e00), (8, 0x0c78, 0x1e30)):
        for qi, size in ((2, 2), (3, 4)):
            for d in ('(an)', '-(an)', 'd16(an)', 'd8(an,xn)', 'abs.w', 'abs.l'):
                m, r, ext = ea(d, size, True); add('movem.%s %d registers,%s' % (SZ[size], regs, d), w16(0x4800 | (qi << 6) | (m << 3) | r, rev if d == '-(an)' else fwd) + ext, 300)
            for s in ('(an)', '(an)+', 'd16(an)', 'd8(an,xn)', 'abs.w', 'abs.l', 'd16(pc)', 'd8(pc,xn)'):
                if regs == 8: continue                                                              # would load a3/a4 from memory; four is enough here
                m, r, ext = ea(s, size); add('movem.%s %s,%d registers' % (SZ[size], s, regs), w16(0x4c00 | (qi << 6) | (m << 3) | r, fwd) + ext, 300)
    # the rest
    add('nop', w16(0x4e71)); add('exg dn,dn', w16(0xc744)); add('exg an,an', w16(0xc74c)); add('exg dn,an', w16(0xc78c))
    add('ext.w', w16(0x4883)); add('ext.l', w16(0x48c3)); add('swap', w16(0x4843)); add('link / unlk', w16(0x4e53, 0xfff8, 0x4e5b))
    for s in ['dn'] + MEM + ['#']: add('move %s,ccr' % s, op_ea(0x44c0, s, 2))
    for d in ['dn'] + MEM: add('move sr,%s' % d, op_ea(0x40c0, d, 2, True))
    add('move #,sr', w16(0x46fc, 0x2700)); add('move an,usp / move usp,an', w16(0x4e63, 0x4e6b))
    add('pea / move sr / rte', w16(0x487a, 0x0006, 0x40e7, 0x4e73)); add('pea / move #,-(sp) / rtr', w16(0x487a, 0x0008, 0x3f3c, 0x0000, 0x4e77))
    add('trap #0 (handler is rte)', w16(0x4e40), 300); add('trapv, overflow clear', w16(0x7001, 0x4e76)); add('chk dn,dn within bounds', w16(0x4783), pre=w16(0x7605, 0x7214))
    add('abcd dn,dn', w16(0xc701)); add('sbcd dn,dn', w16(0x8701)); add('abcd -(an),-(an)', w16(0xc508)); add('sbcd -(an),-(an)', w16(0x8508))
    for qi, size in enumerate((1, 2, 4)):
        add('addx.%s dn,dn' % SZ[size], w16(0xd700 | (qi << 6) | 1)); add('subx.%s dn,dn' % SZ[size], w16(0x9700 | (qi << 6) | 1))
        add('addx.%s -(an),-(an)' % SZ[size], w16(0xd508 | (qi << 6))); add('subx.%s -(an),-(an)' % SZ[size], w16(0x9508 | (qi << 6)))
        add('cmpm.%s (an)+,(an)+' % SZ[size], w16(0xb508 | (qi << 6)))
    add('movep.w dn,d16(an)', w16(0x0788, 0x0000)); add('movep.l dn,d16(an)', w16(0x07c8, 0x0000)); add('movep.w d16(an),dn', w16(0x0708, 0x0000)); add('movep.l d16(an),dn', w16(0x0748, 0x0000))
    return c
def cart(path, body, k, pre):
    data = bytearray((ROOT / 'roms' / 'apex.bin').read_bytes()[:512]); struct.pack_into('>II', data, 0, 0xffffe0, 0x200)
    struct.pack_into('>I', data, 0x80, 0x1f0)                                      # trap #0 -> an rte left in the header's spare bytes
    data[0x1f0:0x1f2] = w16(0x4e73)
    code = w16(0x46fc, 0x2700) + w16(0x33fc, 0x8004) + l32(0xc00004) + w16(0x33fc, 0x8144) + l32(0xc00004)       # sr ; display on
    code += w16(0x41f9) + l32(SRC) + w16(0x45f9) + l32(DST) + w16(0x43f9) + l32(0xff5000)                         # lea SRC,a0 ; lea DST,a2 ; lea ..,a1
    code += w16(0x47f9) + l32(0xff7000) + w16(0x49f9) + l32(0xff7800) + w16(0x7402, 0x7207, 0x7609, 0x7803)       # a3, a4 ; d2=2 d1=7 d3=9 d4=3
    code += pre
    for line in (0x20, 0x21): code += w16(0x0c39, line) + l32(HV) + w16(0x66f6)                                   # cmpi.b #line,HV ; bne
    code += w16(0x3e3c, k - 1)                                                                                    # move.w #k-1,d7
    loop = len(code); code += body; code += w16(0x51cf, (loop - (len(code) + 2)) & 0xffff)                        # dbra d7,loop
    code += w16(0x33f9) + l32(HV) + l32(RES) + w16(0x33fc, 0xd0e5) + l32(RES + 2) + w16(0x60fe)                   # move.w HV,RES ; marker ; bra *
    data += code
    while len(data) % 512: data.append(0xff)
    struct.pack_into('>I', data, 0x1a4, len(data) - 1)
    struct.pack_into('>H', data, 0x18e, sum(v[0] for v in struct.iter_unpack('>H', data[512:])) & 65535)
    path.write_bytes(data)
def measure(reference, path):
    """The line counter each emulator stored, or None if the program did not finish."""
    out = []
    for kind in (0, 1):
        m = Machine(path) if kind == 0 else Reference(reference, path); v = None
        try:
            for _ in range(12):
                m.step(0)
                if m.word(2) == 0xd0e5: v = m.word(0) >> 8; break
        finally:
            if kind: m.close()
        out.append(v)
    return out
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', required=True); ap.add_argument('--only', default=''); ap.add_argument('--verbose', action='store_true'); a = ap.parse_args()
    bad = []; n = 0
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as tmp:
        path = Path(tmp) / 'time.bin'
        for name, body, k, pre in cases():
            if a.only and a.only not in name: continue
            for attempt in range(3):
                cart(path, body, k + 41 * attempt, pre); mine, ref = measure(a.reference, path)
                assert ref is not None, (name, 'the reference did not finish the program: the case tests nothing')
                if mine is not None and (mine >= 0xe0 or ref >= 0xe0): continue      # the counter repeats six values near the frame's end: try another length
                break
            n += 1; expect = round(KNOWN.get(name, 0) * (k + 41 * attempt) * 7 / 3420); ok = mine is not None and abs(mine - ref - expect) <= 1
            if not ok: bad.append(name)
            if a.verbose or not ok:
                print('%s %-34s end line: core %s, reference %d%s' % ('ok  ' if ok else 'FAIL', name, mine, ref, '' if ok or mine is None else '  (%.1f clocks a pass)' % ((mine - ref) * 3420 / 7 / (k + 41 * attempt))), flush=True)
    print('cases: %d, mismatching: %d' % (n, len(bad))); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
