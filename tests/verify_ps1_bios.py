"""Calls of the PlayStation BIOS that discs were found to need, on a generated disc.

The core has no BIOS image; it answers the calls a game makes itself. There is no other emulator
here to compare with, so each call is checked against what the kernel's documentation (psx-spx) says
it does. A small program calls them and leaves the answers in memory:

  strstr, strpbrk, strspn, strcspn (A24h, A20h-A22h) and strtol, strtoul (A0Dh, A0Ch) of the kernel's C
    library: found and not found, signs, the bases 0, 8, 10, 16 and 36, and where parsing stopped;
  write (B35h) to the terminal, whose text is kept, and to a file that is not open;
  SetMem (A9Fh);
  PAD_init and PAD_dr (B15h, B16h), the older pad interface: the type it insists on, the word it
    gives for a held button, and that the same word is left in the game's variable at every vertical
    blank without being asked for;
  the two kernel routines a pad library finds $884 and $894 past the table entry of ChangeClearPad
    and calls directly: the calls come back;
  Exec (A43h): a program described by an executable's header is run with its own stack and global
    pointer and the two arguments, the area the header names is cleared first, and when it returns
    the caller has its stack, global pointer and s0 back and gets 1;
  LoadExec (A51h), on a disc of two programs: a name that is not there just returns; a name in lower
    case without its version starts that program with the stack asked for, the global pointer of its
    header and the area its header names cleared.

Needs the MIPS assembler (MIPS_PREFIX, default mipsel-linux-gnu-). Usage: python3 tests/verify_ps1_bios.py [-v]
"""
import os, struct, subprocess, sys, tempfile
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from verify_ps1_cpu import image, BASE
from build_roms import plain_iso
RAM = 0x390000; OUT = 0x100000
SOURCE = r"""
    .set noreorder
    .set noat
    .macro bios table, fn
    li    $t2, \table
    jalr  $t2
    li    $t1, \fn
    .endm
    .text
    .globl _start
_start:
    lui   $s7, 0x8010                   # results at $80100000
    la    $t0, hay
    sw    $t0, 0x00($s7)
    la    $a0, hay
    la    $a1, n_quick
    bios  0xa0, 0x24                    # strstr
    sw    $v0, 0x04($s7)
    la    $a0, hay
    la    $a1, n_fox
    bios  0xa0, 0x24
    sw    $v0, 0x08($s7)
    la    $a0, hay
    la    $a1, n_dog
    bios  0xa0, 0x24
    sw    $v0, 0x0c($s7)
    la    $a0, hay
    la    $a1, n_none
    bios  0xa0, 0x24
    sw    $v0, 0x10($s7)
    la    $a0, hay
    la    $a1, set_xq
    bios  0xa0, 0x20                    # strpbrk
    sw    $v0, 0x14($s7)
    la    $a0, hay
    la    $a1, set_z
    bios  0xa0, 0x20
    sw    $v0, 0x18($s7)
    la    $a0, aabbcc
    la    $a1, set_ab
    bios  0xa0, 0x21                    # strspn
    sw    $v0, 0x1c($s7)
    la    $a0, hello
    la    $a1, set_comma
    bios  0xa0, 0x22                    # strcspn
    sw    $v0, 0x20($s7)

    la    $s0, numbers                  # strtol over a table of text, base: value and where it stopped
    addiu $s1, $s7, 0x40
    li    $s2, 7
1:  lw    $a0, 0($s0)
    la    $a1, endp
    lw    $a2, 4($s0)
    lw    $t0, 8($s0)
    nop
    beqz  $t0, 2f
    nop
    bios  0xa0, 0x0c                    # strtoul
    b     3f
    nop
2:  bios  0xa0, 0x0d                    # strtol
3:  sw    $v0, 0($s1)
    la    $t0, endp
    lw    $t0, 0($t0)
    lw    $t1, 0($s0)
    nop
    subu  $t0, $t0, $t1
    sw    $t0, 4($s1)
    addiu $s0, 12
    addiu $s1, 8
    addiu $s2, -1
    bnez  $s2, 1b
    nop

    li    $a0, 1
    la    $a1, msg
    li    $a2, 5
    bios  0xb0, 0x35                    # write to the terminal
    sw    $v0, 0x80($s7)
    li    $a0, 5
    la    $a1, msg
    li    $a2, 5
    bios  0xb0, 0x35                    # and to a file that is not open
    sw    $v0, 0x84($s7)
    li    $a0, 2
    bios  0xa0, 0x9f                    # SetMem
    li    $t0, 1
    sw    $t0, 0x88($s7)

    bios  0xb0, 0x57                    # GetB0Table: the routines past ChangeClearPad's entry
    lw    $t0, 0x16c($v0)
    nop
    addiu $t0, 0x884
    jalr  $t0
    nop
    li    $t0, 0x600d
    sw    $t0, 0x8c($s7)
    bios  0xb0, 0x57
    lw    $t0, 0x16c($v0)
    nop
    addiu $t0, 0x894
    jalr  $t0
    nop
    li    $t0, 0x600e
    sw    $t0, 0x90($s7)

    li    $t0, 0x55555555               # Exec
    la    $t1, bssarea
    sw    $t0, 0($t1)
    sw    $t0, 12($t1)
    sw    $sp, 0xa0($s7)
    sw    $gp, 0xa4($s7)
    li    $s0, 0xcafe0001
    la    $a0, header
    li    $a1, 0x1111
    li    $a2, 0x2222
    bios  0xa0, 0x43
    sw    $v0, 0xa8($s7)
    sw    $sp, 0xac($s7)
    sw    $gp, 0xb0($s7)
    sw    $s0, 0xb4($s7)
    lui   $s7, 0x8010

    lui   $a0, 0x1000                   # PAD_init with a type it does not take, then the right one
    addiu $a1, $s7, 0xe0
    bios  0xb0, 0x15
    sw    $v0, 0xd0($s7)
    lui   $a0, 0x2000
    addiu $a1, $s7, 0xe0
    bios  0xb0, 0x15
    sw    $v0, 0xd4($s7)
    bios  0xb0, 0x16                    # PAD_dr
    sw    $v0, 0xd8($s7)
    li    $t0, 0xa55a
    sw    $t0, 0xfc($s7)
forever:
    b     forever
    nop

child:                                  # what the program started by Exec sees
    lui   $t9, 0x8010
    sw    $sp, 0xb8($t9)
    sw    $gp, 0xbc($t9)
    sw    $a0, 0xc0($t9)
    sw    $a1, 0xc4($t9)
    la    $t0, bssarea
    lw    $t1, 0($t0)
    lw    $t2, 12($t0)
    sw    $t1, 0xc8($t9)
    sw    $t2, 0xcc($t9)
    jr    $ra
    li    $v0, 77

    .balign 4
header: .word child, 0x80123456, 0, 0, 0, 0, bssarea, 16, 0x801f0000, 0x1000, 0, 0, 0, 0, 0
numbers:
    .word num_a, 10, 0, num_b, 0, 0, num_c, 0, 0, num_d, 36, 0, num_e, 16, 0, num_f, 10, 0, num_g, 10, 1
endp:    .word 0
bssarea: .word 0, 0, 0, 0
hay:     .asciz "the quick brown fox"
n_quick: .asciz "quick"
n_fox:   .asciz "fox"
n_dog:   .asciz "dog"
n_none:  .asciz ""
set_xq:  .asciz "xq"
set_z:   .asciz "z"
aabbcc:  .asciz "aabbcc"
set_ab:  .asciz "ab"
hello:   .asciz "hello, world"
set_comma: .asciz ","
num_a:   .asciz "  -123abc"
num_b:   .asciz "0x1Fg"
num_c:   .asciz "0777"
num_d:   .asciz "zz"
num_e:   .asciz "12"
num_f:   .asciz "xyz"
num_g:   .asciz "4000000000"
msg:     .asciz "hello"
    .balign 4
"""
NUMBERS = [('"  -123abc" in base 10', 0xffffff85, 6), ('"0x1Fg" in base 0', 31, 4), ('"0777" in base 0', 511, 4), ('"zz" in base 36', 1295, 2),
           ('"12" in base 16', 18, 2), ('"xyz" in base 10', 0, 0), ('strtoul of "4000000000"', 4000000000, 10)]
FIRST = r"""
    .set noreorder
    .globl _start
_start:
    lui   $s7, 0x8010
    la    $a0, missing
    lui   $a1, 0x801e
    li    $a2, 0x100
    li    $t2, 0xa0
    jalr  $t2
    li    $t1, 0x51
    sw    $v0, 0($s7)
    li    $t0, 0x1234
    sw    $t0, 4($s7)
    la    $a0, there
    lui   $a1, 0x801e
    li    $a2, 0x100
    li    $t2, 0xa0
    jalr  $t2
    li    $t1, 0x51
    li    $t0, 0xbad
    sw    $t0, 8($s7)
1:  b     1b
    nop
missing: .asciz "cdrom:\\NOTHERE.EXE;1"
there:   .asciz "cdrom:\\second.exe"
    .balign 4
"""
SECOND = r"""
    .set noreorder
    .globl _start
_start:
    lui   $t9, 0x8010
    sw    $sp, 0x10($t9)
    sw    $gp, 0x14($t9)
    la    $t0, area
    lw    $t1, 0($t0)
    lw    $t2, 12($t0)
    sw    $t1, 0x18($t9)
    sw    $t2, 0x1c($t9)
    li    $t0, 0xa55a
    sw    $t0, 0x20($t9)
1:  b     1b
    nop
    .balign 4
area: .word 0x11111111, 0x22222222, 0x33333333, 0x44444444
"""
SECOND_AT = 0x80040000
def exe(code, base, gp=0, clear=(0, 0)):
    h = bytearray(2048); h[0:8] = b'PS-X EXE'; size = (len(code) + 2047) & ~2047
    for at, v in ((0x10, base), (0x14, gp), (0x18, base), (0x1c, size), (0x28, clear[0]), (0x2c, clear[1]), (0x30, 0x801ffff0)): struct.pack_into('<I', h, at, v)
    return bytes(h) + code.ljust(size, b'\0')
def two_programs(tmp):
    a = assemble(tmp, FIRST); b = assemble(tmp, SECOND, SECOND_AT); area = SECOND_AT + len(b) - 16
    while area % 4 or b[area - SECOND_AT:area - SECOND_AT + 4] != b'\x11' * 4: area -= 4
    files = [('SYSTEM.CNF', b'BOOT = cdrom:\\FIRST.EXE;1\r\n'), ('FIRST.EXE', exe(a, BASE)), ('SECOND.EXE', exe(b, SECOND_AT, 0x80765430, (area, 16)))]
    return plain_iso('TWO', 'PLAYSTATION', files)
def assemble(tmp, source=None, base=BASE):
    pref = os.environ.get('MIPS_PREFIX', 'mipsel-linux-gnu-'); (tmp / 't.s').write_text(source or SOURCE)
    for args in (['as', '-EL', '-march=r3000', '-mabi=32', '-non_shared', '-o', 't.o', 't.s'], ['ld', '-EL', '-Ttext=0x%x' % base, '-e', '_start', '-o', 't.elf', 't.o'], ['objcopy', '-O', 'binary', '-j', '.text', 't.elf', 't.bin']):
        subprocess.run([pref + args[0]] + args[1:], cwd=tmp, check=True)
    return (tmp / 't.bin').read_bytes()
def main():
    bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
        elif '-v' in sys.argv: print('ok   %s %s' % (what, detail))
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t); path = tmp / 'bios.iso'; path.write_bytes(image(assemble(tmp))); m = Machine(path); d = m.debug
        w = lambda a: int(d[RAM + ((OUT + a) >> 2)])
        for f in range(12): m.step(0x80)                                      # Start held
        check('taken for a PlayStation disc and run to the end', int(d[55]) == 4 and int(d[19]) == 0 and w(0xfc) == 0xa55a, 'mode %d, stop %x, end mark %x' % (int(d[55]), int(d[19]), w(0xfc)))
        hay = w(0)
        check('strstr finds a word in the middle', w(4) == hay + 4, 'at +%d' % (w(4) - hay))
        check('strstr finds a word at the end', w(8) == hay + 16, 'at +%d' % (w(8) - hay))
        check('strstr of a word that is not there', w(0xc) == 0, '%08x' % w(0xc))
        check('strstr of an empty word is the text itself', w(0x10) == hay, 'at +%d' % (w(0x10) - hay))
        check('strpbrk finds the first of a set', w(0x14) == hay + 4, 'at +%d' % (w(0x14) - hay))
        check('strpbrk with nothing of the set', w(0x18) == 0, '%08x' % w(0x18))
        check('strspn', w(0x1c) == 4, str(w(0x1c)))
        check('strcspn', w(0x20) == 5, str(w(0x20)))
        for k, (name, value, stop) in enumerate(NUMBERS):
            check('strtol ' + name, w(0x40 + 8 * k) == value and w(0x44 + 8 * k) == stop, 'gave %d (%08x), stopped after %d characters' % (w(0x40 + 8 * k), w(0x40 + 8 * k), w(0x44 + 8 * k)))
        text = bytes(int(d[0x4d3000 + 1024 + i]) & 255 for i in range(int(d[0x4d0000 + 138]))).decode('latin1')
        check('write to the terminal', w(0x80) == 5 and text.endswith('hello'), 'returned %d, text kept %r' % (w(0x80), text[-12:]))
        check('write to a file that is not open', w(0x84) == 0xffffffff, '%08x' % w(0x84))
        check('SetMem returns', w(0x88) == 1)
        check('the kernel routines past ChangeClearPad come back', w(0x8c) == 0x600d and w(0x90) == 0x600e, '%x %x' % (w(0x8c), w(0x90)))
        check('Exec: the program sees its stack, global pointer and arguments', (w(0xb8), w(0xbc), w(0xc0), w(0xc4)) == (0x801f1000, 0x80123456, 0x1111, 0x2222), 'sp %08x gp %08x a0 %x a1 %x' % (w(0xb8), w(0xbc), w(0xc0), w(0xc4)))
        check('Exec: the area named in the header was cleared', (w(0xc8), w(0xcc)) == (0, 0), '%08x %08x' % (w(0xc8), w(0xcc)))
        check('Exec: the caller gets 1 and its stack, global pointer and s0 back', w(0xa8) == 1 and w(0xac) == w(0xa0) and w(0xb0) == w(0xa4) and w(0xb4) == 0xcafe0001,
              'returned %d, sp %08x (was %08x), gp %08x (was %08x), s0 %08x' % (w(0xa8), w(0xac), w(0xa0), w(0xb0), w(0xa4), w(0xb4)))
        check('PAD_init refuses another type and takes $20000000', w(0xd0) == 0 and w(0xd4) == 2, '%d %d' % (w(0xd0), w(0xd4)))
        check('PAD_dr with Start held', w(0xd8) == 0xfffff7ff, '%08x' % w(0xd8))
        for f in range(4): m.step(0x01)                                       # Up held, and PAD_dr is not called again
        check("the game's variable follows the pad at each vertical blank", w(0xe0) == 0xffffefff, '%08x' % w(0xe0))
        for f in range(4): m.step(0)
        check('and shows nothing held when nothing is', w(0xe0) == 0xffffffff, '%08x' % w(0xe0))
        path = tmp / 'two.iso'; path.write_bytes(two_programs(tmp)); m = Machine(path); d = m.debug
        for f in range(12): m.step(0)
        check('LoadExec of a program that is not on the disc returns', w(0) == 0 and w(4) == 0x1234, '%x %x' % (w(0), w(4)))
        check('LoadExec starts the other program', w(0x20) == 0xa55a and w(8) == 0 and int(d[19]) == 0, 'mark %x, the first program went on: %x' % (w(0x20), w(8)))
        check('with the stack asked for and its own global pointer', (w(0x10), w(0x14)) == (0x801e0100, 0x80765430), 'sp %08x gp %08x' % (w(0x10), w(0x14)))
        check('and the area its header names cleared', (w(0x18), w(0x1c)) == (0, 0), '%08x %08x' % (w(0x18), w(0x1c)))
    print('PlayStation BIOS calls: %s' % ('all checks passed' if not bad else '%d FAILED' % len(bad)))
    sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
