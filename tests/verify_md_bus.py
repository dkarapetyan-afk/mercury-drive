"""Three pieces of Genesis hardware that cartridges of several games and some start-up screens rely on,
against Genesis Plus GX.

  The controller ports' direction registers ($A10009, $A1000B, $A1000D) read back what was written. A
    game started by another program (the menu of a cartridge of several games) tells from them that
    the machine has already been set up, and leaves the memory the menu prepared alone.
  The video chip takes an address command a word at a time: the first word sets the low 14 bits of
    the address and the kind of access at once, keeping the top two address bits of the last complete
    command, and data may follow it straight away. Programs send just a first word to move about
    within the 16 KB they last addressed; a register write in between does not change those top bits.
  A fill or a copy inside video memory takes time while the 68000 runs on, and the chip's busy bit is set
    from a fill's command until it has finished: 166 or 204 bytes a line with the picture blanked (a line
    of 32 or 40 cells), 15 or 17 while it is drawn, and for a copy 83/102 and 8/9. A program that waits
    for it loses that time: clearing all 64 KB takes over a frame.

A generated cartridge writes the registers and video memory in these ways and reads everything back
into work RAM, which must be the same on the core and on the reference, and the same as worked out
here.

Needs the m68k assembler (M68K_PREFIX, default m68k-linux-gnu-).
Usage: python3 tests/verify_md_bus.py --reference /path/to/genesis_plus_gx_libretro.so [-v]
"""
import argparse, os, subprocess, sys, tempfile
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
READS = [0xc000, 0xc024, 0xc040, 0xc042, 0xc044, 0xd010, 0xd012, 0x1010, 0x0100, 0x0200, 0x0024, 0x0040]
WANT = {0xc000: 0x1111, 0xc024: 0x4444, 0xc040: 0x5555, 0xc042: 0, 0xc044: 0x6666, 0xd010: 0x2222, 0xd012: 0x3333, 0x1010: 0, 0x0100: 0x7777, 0x0200: 0x8888, 0x0024: 0, 0x0040: 0}
def source():
    clear = ''.join('    move.l  #0x%08x,(%%a4)\n    moveq   #63,%%d0\n%d:  move.l  #0,(%%a5)\n    dbra    %%d0,%db\n' % (0x40000000 | ((a & 0x3fff) << 16) | (a >> 14), k + 1, k + 1) for k, a in enumerate((0xc000, 0xd000, 0x1000, 0x0000, 0x0100, 0x0200)))
    reads = ''.join('    move.l  #0x%08x,(%%a4)\n    move.w  (%%a5),(%%a6)+\n' % (((a & 0x3fff) << 16) | (a >> 14)) for a in READS)
    return r"""
    .org 0
    .long 0x00ffffe0, start
    .rept 62
    .long start
    .endr
    .org 0x100
    .ascii "SEGA MEGA DRIVE (C)TEST 2026.NOV"
    .ascii "BUS TEST                                        "
    .ascii "BUS TEST                                        "
    .ascii "GM 00000000-00"
    .word 0
    .ascii "J               "
    .long 0, 0x0fff, 0xff0000, 0xffffff
    .org 0x1f0
    .ascii "JUE             "
    .org 0x200
start:
    move.w  #0x2700,%sr
    move.b  0xa10001,%d0
    andi.b  #0x0f,%d0
    beq     1f
    move.l  #0x53454741,0xa14000
1:  lea     0xc00004,%a4
    lea     0xc00000,%a5
    lea     0xff0000,%a6
    move.b  #0x40,0xa10009
    move.b  #0x7f,0xa1000b
    move.b  #0x15,0xa1000d
    move.b  0xa10009,(%a6)+
    move.b  0xa1000b,(%a6)+
    move.b  0xa1000d,(%a6)+
    move.b  #0,(%a6)+
    move.w  #0x8004,(%a4)
    move.w  #0x8104,(%a4)
    move.w  #0x8f02,(%a4)
""" + clear + r"""
    move.l  #0x40000003,(%a4)           | a whole command: $C000
    move.w  #0x1111,(%a5)
    move.w  #0x5010,(%a4)               | a first word alone: $1010 within the same 16 KB, so $D010
    move.w  #0x2222,(%a5)
    move.w  #0x3333,(%a5)
    move.w  #0x4024,(%a4)               | and $C024
    move.w  #0x4444,(%a5)
    move.w  #0x8f04,(%a4)               | a register write between (the step becomes 4) keeps the top bits
    move.w  #0x4040,(%a4)
    move.w  #0x5555,(%a5)
    move.w  #0x6666,(%a5)
    move.w  #0x8f02,(%a4)
    move.l  #0x41000000,(%a4)           | a whole command to low memory: $0100
    move.w  #0x7777,(%a5)
    move.w  #0x4200,(%a4)               | then a first word alone: $0200
    move.w  #0x8888,(%a5)
""" + reads + r"""
""" + timing() + r"""
    move.w  #0xa55a,0xff0040
forever:
    bra     forever
"""
# (what, the bytes, fill or copy, the line's width, whether the picture is on, the documented bytes a line)
TIMES = [('fill of 4 KB, blanked, 40 cells', 0x1000, 2, 40, 0, 204), ('fill of 4 KB, blanked, 32 cells', 0x1000, 2, 32, 0, 166), ('copy of 1 KB, blanked, 40 cells', 0x400, 3, 40, 0, 102),
         ('copy of 1 KB, blanked, 32 cells', 0x400, 3, 32, 0, 83), ('fill of 1 KB, picture on, 40 cells', 0x400, 2, 40, 1, 17), ('fill of 1 KB, picture on, 32 cells', 0x400, 2, 32, 1, 15),
         ('copy of 512 bytes, picture on, 40 cells', 0x200, 3, 40, 1, 9), ('fill of 64 KB, blanked, 40 cells', 0x10000, 2, 40, 0, 204)]
POLL = 36     # clocks of one turn of the waiting loop
def timing():
    out = '    lea     0xff0080,%a6\n'
    for k, (_, n, kind, wide, on, _) in enumerate(TIMES):
        out += """
    move.w  #0x%04x,(%%a4)
    move.w  #0x8f01,(%%a4)
    move.w  #0x%04x,(%%a4)
    move.l  #0x94%02x93%02x,(%%a4)
    move.l  #0x96009500,(%%a4)
    move.w  #0x97%02x,(%%a4)
""" % (0x8c81 if wide == 40 else 0x8c00, 0x8154 if on else 0x8114, (n >> 8) & 255, n & 255, 0x80 if kind == 2 else 0xc0)
        if on: out += '10: btst    #3,1(%a4)\n    beq     10b\n11: btst    #3,1(%a4)\n    bne     11b\n'      # from the first line of a picture (blanked, the chip always says it is in the blanking)
        out += '    move.l  #0x%08x,(%%a4)\n' % (0x40000080 if kind == 2 else 0x400000c2)
        if kind == 2: out += '    move.w  (%a4),%d2\n    move.w  #0x5a5a,(%a5)\n'
        else: out += '    moveq   #2,%d2\n'
        out += """
    moveq   #0,%d1
12: addq.l  #1,%d1
    move.w  (%a4),%d0
    btst    #1,%d0
    bne     12b
    andi.w  #2,%d2
    move.w  %d2,(%a6)+
    move.w  #0,(%a6)+
    move.l  %d1,(%a6)+
"""
    return out
def assemble(tmp):
    pref = os.environ.get('M68K_PREFIX', 'm68k-linux-gnu-'); (tmp / 't.s').write_text(source())
    for args in (['as', '-m68000', '-o', 't.o', 't.s'], ['ld', '-Ttext=0', '-e', '0', '-o', 't.elf', 't.o'], ['objcopy', '-O', 'binary', 't.elf', 't.bin']):
        subprocess.run([pref + args[0]] + args[1:], cwd=tmp, check=True)
    return (tmp / 't.bin').read_bytes().ljust(0x1000, b'\xff')
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', required=True); ap.add_argument('--library'); ap.add_argument('-v', action='store_true'); a = ap.parse_args()
    bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
        elif a.v: print('ok   %s %s' % (what, detail))
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t); path = tmp / 'bus.md'; path.write_bytes(assemble(tmp))
        m = Machine(path, library=a.library); r = Reference(a.reference, path)
        try:
            for f in range(40): m.step(0); r.step(0)
            mine = [m.word(o) for o in range(0, 0x100, 2)]; ref = [r.word(o) for o in range(0, 0x100, 2)]
        finally: r.close()
        check('the program ran to its end on both', mine[32] == 0xa55a and ref[32] == 0xa55a, 'end marks %04x and %04x' % (mine[32], ref[32]))
        check('direction registers read back', mine[0] == ref[0] == 0x407f and mine[1] == ref[1] == 0x1500, 'read %04x %04x, reference %04x %04x' % (mine[0], mine[1], ref[0], ref[1]))
        for k, addr in enumerate(READS):
            v = mine[2 + k]; w = ref[2 + k]
            check('video memory $%04X' % addr, v == w == WANT[addr], 'holds %04x, reference %04x, expected %04x' % (v, w, WANT[addr]))
        for k, (what, n, kind, wide, on, rate) in enumerate(TIMES):
            at = 64 + 4 * k; x = (mine[at + 2] << 16) | mine[at + 3]; y = (ref[at + 2] << 16) | ref[at + 3]; want = n * 488 / rate / POLL; slack = max(3, want * 0.09)
            check(what, mine[at] == ref[at] == 2 and abs(x - y) <= slack and abs(x - want) <= slack, '%d turns of the waiting loop, reference %d, documented rate about %.0f%s' % (x, y, want, '' if mine[at] == ref[at] == 2 else '; busy at the command %d and %d' % (mine[at], ref[at])))
    print('Genesis bus and video-chip commands: %s' % ('all checks passed' if not bad else '%d FAILED' % len(bad)))
    sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
