"""A Sega CD started from an image of its own boot ROM, with no disc in the drive, against Genesis Plus GX.

An image whose header calls its kind "BR" is taken for a Sega CD's boot ROM: the main processor starts
from it and the sub-processor waits for it. The generated boot ROM here (original code, none of Sega's)
loads a program for the sub-processor, which works through the hardware a real boot ROM uses and leaves
what it read in program RAM; the two emulators' results must be the same, word for word:

  the sub-processor's megabyte of addresses repeating (only lines 1-19 reach it), the registers and the
    backup memory included;
  the sound chip's registers: a write to its control register chooses a bank or a channel, not both; a
    channel that is off shows its start address as its place;
  the word RAM as one block and as two halves (alternate words), the halves exchanged, the view of a
    half as one dot a byte and its two priority modes;
  the write-protected start of program RAM; the font registers;
  a stamp drawing (sixteen-dot stamps, flipped and turned, rotated sampling that leaves the map): the
    buffer it makes, that it reports itself busy and then not, and its interrupt;
  the drive's answers, command by command, to status, stop, contents, open-tray and close-tray.

Compared with leeway: the stopwatch over 19 intervals of the drive's reports (75 a second).

Two durations are checked against the hardware's documented rates instead, where the reference's 2022
release has older ones (its later versions count as this core does): the timer's period, its register
plus one in units of 384 clocks, and how long a drawing takes.

Needs the m68k assembler (M68K_PREFIX, default m68k-linux-gnu-).
Usage: python3 tests/verify_cd_boot.py --reference /path/to/genesis_plus_gx_libretro.so [--library LIB] [-v]
"""
import argparse, os, subprocess, sys, tempfile
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
COMMANDS = [(0, 0), (1, 0), (0, 0), (2, 0), (0, 0), (2, 1), (0, 0), (2, 2), (0, 0), (2, 3), (2, 4), (2, 6), (0, 0), (0x0d, 0), (0, 0), (0, 0), (0x0c, 0), (0, 0), (0, 0), (0, 0), (0, 0)]
MAIN = r"""
    .org 0
    .long 0x00fffd00, start
    .rept 62
    .long start
    .endr
    .org 0x100
    .ascii "SEGA GENESIS    (C)TEST 2026.NOV"
    .ascii "BOOT ROM TEST                                   "
    .ascii "BOOT ROM TEST                                   "
    .ascii "BR 00000000-00"
    .word 0
    .ascii "J               "
    .long 0, 0x1ffff, 0xff0000, 0xffffff
    .org 0x1f0
    .ascii "U               "
    .org 0x200
start:
    move.w  #0x2700,%sr
    move.b  0xa10001,%d0
    andi.b  #0x0f,%d0
    beq     1f
    move.l  #0x53454741,0xa14000
1:  move.b  #2,0xa12001                 | reset held, the bus asked for
2:  btst    #1,0xa12001
    beq     2b
    move.b  #0,0xa12002
    move.b  #0,0xa12003
    lea     sub(%pc),%a0
    lea     0x020000,%a1
    move.w  #(subend-sub)/4,%d0
3:  move.l  (%a0)+,(%a1)+
    dbra    %d0,3b
    move.b  #0x20,0xa12002              | the first $4000 bytes protected
    move.b  #2,0xa12003                 | word RAM to the sub-processor
    move.b  #1,0xa12001                 | run
    moveq   #0,%d3
4:  move.w  0xa12020,0xff0ffc           | how far the sub-processor has got
    tst.w   %d3
    bne     8f
    cmpi.w  #6,0xa12020                 | once, when the sub-processor gets to the drawing: word RAM to it
    bne     8f
    moveq   #1,%d3
    move.b  #2,0xa12003
8:  cmpi.b  #0x5a,0xa1200f
    bne     4b
    move.b  #3,0xa12001
5:  btst    #1,0xa12001
    beq     5b
    lea     0x030000,%a0
    lea     0xff0000,%a1
    move.w  #0x1ff,%d0
6:  move.l  (%a0)+,(%a1)+
    dbra    %d0,6b
    move.w  #0xa55a,0xff0ffe
7:  bra     7b
    .balign 4
sub:
    .incbin "sub.bin"
    .balign 4
subend:
    .long 0
"""
SUB = r"""
    .org 0
    .long 0x7000, start
    .rept 23
    .long none
    .endr
    .long int1, none, int3, int4, none, none, none
    .org 0x100
none: rte
int1: addq.w #1,0x9000
    rte
int3: addq.w #1,0x9002
    rte
int4:
    movem.l %%d0-%%d2/%%a0-%%a1,-(%%sp)
    move.w  0x9004,%%d0
    cmpi.w  #%(count)d,%%d0
    bcc     9f
    tst.w   %%d0
    bne     1f
    move.w  0xff800c,0x9008             | the stopwatch and the timer, from the first report on
    clr.w   0x9002
1:  move.l  0x900a,%%a1                 | what the command before this one brought
    lea     0xff8038,%%a0
    moveq   #4,%%d1
2:  move.w  (%%a0)+,(%%a1)+
    dbra    %%d1,2b
    move.l  %%a1,0x900a
    lea     commands(%%pc),%%a1
    add.w   %%d0,%%d0
    move.b  (%%a1,%%d0.w),0xff8042
    move.b  #0,0xff8043
    move.b  #0,0xff8044
    move.b  1(%%a1,%%d0.w),0xff8045
    move.l  #0,0xff8046
    move.b  (%%a1,%%d0.w),%%d1
    add.b   1(%%a1,%%d0.w),%%d1
    not.b   %%d1
    andi.w  #15,%%d1
    move.w  %%d1,0xff804a
    addq.w  #1,0x9004
    cmpi.w  #20,0x9004
    bne     9f
    move.w  0xff800c,%%d0
    sub.w   0x9008,%%d0
    andi.w  #0xfff,%%d0
    move.w  %%d0,0x9010
    move.w  0x9002,0x9012
9:  movem.l (%%sp)+,%%d0-%%d2/%%a0-%%a1
    rte
commands:
    .byte %(commands)s
    .balign 2
start:
    move.w  #0x2700,%%sr
    lea     0x10000,%%a6
    lea     0x9000,%%a0
    moveq   #15,%%d0
1:  clr.l   (%%a0)+
    dbra    %%d0,1b
    move.l  #0x10400,0x900a
    move.w  #1,0xff8020
| the megabyte repeats
    move.w  #0x1234,0x080010
    move.w  0x180010,(%%a6)+
    move.w  0xf80010,(%%a6)+
    move.w  #0x5678,0x580012
    move.w  0x080012,(%%a6)+
    move.w  0x100100,(%%a6)+
    move.w  0xd00100,(%%a6)+
    move.b  0x0ff8003,%%d0
    move.b  %%d0,(%%a6)+
    move.b  0x4f8003,(%%a6)+
    move.b  #0x5b,0xfe0021
    move.b  0x0e0021,(%%a6)+
    move.b  0xfe4021,(%%a6)+
    move.b  #0x6c,0x7e0023
    move.b  0xfe0023,(%%a6)+
    move.b  #0,(%%a6)+
    move.w  #2,0xff8020
| the sound chip's registers
    lea     0xff0000,%%a4
    move.b  #0xff,0x11(%%a4)
    move.b  #0x83,0x0f(%%a4)
    bsr     pause
    move.b  #0x11,0x2001(%%a4)
    bsr     pause
    move.b  #0xc5,0x0f(%%a4)
    bsr     pause
    move.b  #0x22,0x2003(%%a4)
    bsr     pause
    move.b  #0x84,0x0f(%%a4)
    bsr     pause
    move.b  #0x12,0x0d(%%a4)
    bsr     pause
    move.b  #0x33,0x2001(%%a4)
    bsr     pause
    move.b  0x2001(%%a4),(%%a6)+
    move.b  #0x83,0x0f(%%a4)
    bsr     pause
    move.b  0x2001(%%a4),(%%a6)+
    move.b  0x2003(%%a4),(%%a6)+
    move.b  0x35(%%a4),(%%a6)+
    move.b  0x37(%%a4),(%%a6)+
    move.b  0x27(%%a4),(%%a6)+
    move.b  #0x03,0x0f(%%a4)
    move.w  #3,0xff8020
| write protection
    move.w  #0xdead,0x3ff0
    move.w  #0xbeef,0x4000
    move.w  0x3ff0,(%%a6)+
    move.w  0x4000,(%%a6)+
    move.w  #4,0xff8020
| font registers
    move.b  #0x7c,0xff804d
    move.w  #0xa36e,0xff804e
    move.l  0xff8050,(%%a6)+
    move.l  0xff8054,(%%a6)+
    move.w  #5,0xff8020
| one block and two halves
    lea     0x080000,%%a0
    move.w  #0x3f,%%d0
    move.w  #0x1021,%%d1
2:  move.w  %%d1,(%%a0)+
    addi.w  #0x1357,%%d1
    dbra    %%d0,2b
    bset    #2,0xff8003
    bsr     half
    bsr     half
    bset    #0,0xff8003
    bsr     half
    move.b  #0x0d,0xff8003              | dots written only where there is none
    lea     0x080000,%%a0
    moveq   #31,%%d0
3:  move.w  %%d0,%%d1                  | (values above 15 index past the reference's table)
    andi.w  #15,%%d1
    move.b  %%d1,(%%a0)+
    dbra    %%d0,3b
    bsr     half
    move.b  #0x15,0xff8003              | dots of 0 not written
    lea     0x080010,%%a0
    moveq   #31,%%d0
4:  move.w  %%d0,%%d1
    andi.w  #15,%%d1
    move.b  %%d1,(%%a0)+
    dbra    %%d0,4b
    bsr     half
    move.b  #0x05,0xff8003
    bclr    #0,0xff8003
    bsr     half
    move.b  #0x00,0xff8003              | one block again
    lea     0x080000,%%a0
    moveq   #7,%%d0
5:  move.l  (%%a0)+,(%%a6)+
    dbra    %%d0,5b
    move.w  0xff8002,(%%a6)+            | back in one block the word RAM is the main processor's
    move.w  #6,0xff8020
15: btst    #1,0xff8003
    beq     15b
    move.w  0xff8002,(%%a6)+            | and now the sub-processor's
| a stamp drawing: stamps 1-6 patterned, a map of flips and turns, sampling turned by about 20 degrees
    lea     0x080000,%%a0
    move.w  #0x7ff,%%d0
6:  clr.l   (%%a0)+
    dbra    %%d0,6b
    lea     0x080080,%%a0
    move.w  #0x1ff,%%d0
    move.w  #0x0123,%%d1
7:  move.w  %%d1,(%%a0)+
    mulu    #0x6c4b,%%d1
    addi.w  #0x2f1d,%%d1
    dbra    %%d0,7b
    lea     0x088000,%%a0
    move.w  #255,%%d0
    move.w  #0x2001,%%d1
8:  move.w  %%d1,%%d2
    andi.w  #0xe007,%%d2
    cmpi.w  #7,%%d2
    bne     9f
    moveq   #0,%%d2
9:  move.w  %%d2,(%%a0)+
    addi.w  #0x2001,%%d1
    dbra    %%d0,8b
    lea     0x089000,%%a0
    moveq   #15,%%d0
    move.w  #0x0100,%%d1                | 13.3 bits: from dot 32
    move.w  #0xffc0,%%d2                | and from eight above the map
10: move.w  %%d1,(%%a0)+
    move.w  %%d2,(%%a0)+
    move.w  #0x0780,(%%a0)+
    move.w  #0x0300,(%%a0)+
    subi.w  #3,%%d1
    addi.w  #22,%%d2
    dbra    %%d0,10b
    move.w  #0,0xff8058
    move.w  #0x2000,0xff805a
    move.w  #1,0xff805c
    move.w  #0x2800,0xff805e
    move.w  #0,0xff8060
    move.w  #32,0xff8062
    move.w  #16,0xff8064
    move.b  #0x02,0xff8033
    move.w  #0x2000,%%sr
    move.w  #0x2400,0xff8066
    moveq   #0,%%d1
    move.w  0xff8058,%%d0
    andi.w  #0x8000,%%d0
    move.w  %%d0,(%%a6)+                | busy
11: addq.l  #1,%%d1
    tst.w   0xff8058
    bmi     11b
    move.l  %%d1,0x9014
    bsr     pause
    move.w  0xff8058,(%%a6)+            | and not
    move.w  0x9000,(%%a6)+              | one interrupt
    lea     0x08a000,%%a0
    move.w  #127,%%d0
12: move.w  (%%a0)+,(%%a6)+
    dbra    %%d0,12b
    move.w  #7,0xff8020
| the drive, the timer and the stopwatch
    move.b  #0x04,0xff8037
    move.b  #50,0xff8031
    move.b  #0x18,0xff8033
13: cmpi.w  #%(count)d,0x9004
    bne     13b
    move.w  #0x2700,%%sr
    move.w  0x9010,0x107f8              | stopwatch steps and timer interrupts over 20 reports
    move.w  0x9012,0x107fa
    move.l  0x9014,0x107f4              | polls of the drawing
    move.w  #0xa55a,0x107fe
    move.b  #0x5a,0xff800f
14: bra     14b
half:                                   | eight words of the half at $0C0000 and eight dots of its other view
    moveq   #3,%%d0
1:  moveq   #20,%%d1
2:  dbra    %%d1,2b
    dbra    %%d0,1b
    lea     0x0c0000,%%a0
    moveq   #3,%%d0
3:  move.l  (%%a0)+,(%%a6)+
    dbra    %%d0,3b
    lea     0x080000,%%a0
    move.l  (%%a0)+,(%%a6)+
    move.l  (%%a0)+,(%%a6)+
    bchg    #0,0xff8003
    moveq   #40,%%d0
4:  dbra    %%d0,4b
    rts
pause:
    move.w  #60,%%d7
1:  dbra    %%d7,1b
    rts
"""
def assemble(tmp):
    pref = os.environ.get('M68K_PREFIX', 'm68k-linux-gnu-')
    def one(name, text):
        (tmp / (name + '.s')).write_text(text)
        for args in (['as', '-m68000', '-o', name + '.o', name + '.s'], ['ld', '-Ttext=0', '-e', '0', '-o', name + '.elf', name + '.o'], ['objcopy', '-O', 'binary', name + '.elf', name + '.bin']):
            subprocess.run([pref + args[0]] + args[1:], cwd=tmp, check=True)
    one('sub', SUB % dict(count=len(COMMANDS), commands=', '.join('%d, %d' % c for c in COMMANDS)))
    one('main', MAIN)
    return (tmp / 'main.bin').read_bytes().ljust(0x20000, b'\xff')
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', required=True); ap.add_argument('--library'); ap.add_argument('-v', action='store_true'); a = ap.parse_args(); bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
        elif a.v: print('ok   %s %s' % (what, detail))
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        path = Path(t) / 'boot.md'; path.write_bytes(assemble(Path(t)))
        m = Machine(path, library=a.library); r = Reference(a.reference, path)
        try:
            for f in range(140): m.step(0); r.step(0)
            mine = [m.word(o) for o in range(0, 0x1000, 2)]; ref = [r.word(o) for o in range(0, 0x1000, 2)]
            mode = int(m.debug[55]), int(m.debug[19])
        finally: r.close(); m.close()
    check('started as a Sega CD and run to the end', mode == (1, 0) and mine[0x7fe // 2] == ref[0x7fe // 2] == 0xa55a, 'mode %d stop %x, end marks %04x and %04x, got to part %d and %d' % (mode + (mine[0x7fe // 2], ref[0x7fe // 2], mine[0xffc // 2], ref[0xffc // 2])))
    # the results in order: (what, first word, words)
    parts = [('the megabyte repeating', 0, 8), ('the sound chip\'s registers', 8, 3), ('write protection', 11, 2), ('font registers', 13, 4)]
    at = 17
    for name in ('the sub-processor\'s half', 'the halves exchanged', 'and exchanged back', 'dots written only where there is none', 'dots of 0 not written', 'the other half after that'): parts.append((name, at, 12)); at += 12
    parts.append(('one block again, and whose it is', at, 18)); at += 18
    parts.append(('the drawing reported busy, then not, and its interrupt', at, 3)); at += 3
    parts.append(('the drawing\'s buffer', at, 128)); at += 128
    for k, (c, s) in enumerate(COMMANDS[:-1]): parts.append(('the drive\'s answer %d: to command %X%s' % (k, c, ' %d' % s if c == 2 else ''), 0x200 + 5 * (k + 1), 5))
    for name, first, n in parts:
        x, y = mine[first:first + n], ref[first:first + n]; d = [i for i in range(n) if x[i] != y[i]]
        check(name, not d, 'word %d reads %04x, reference %04x' % (d[0], x[d[0]], y[d[0]]) if d else ' '.join('%04x' % v for v in x[:6]))
    check('the drawing\'s buffer is not empty', sum(1 for v in mine[at - 128:at] if v) > 60)
    sw, tm = mine[0x7f8 // 2], mine[0x7fa // 2]; rs, rt = ref[0x7f8 // 2], ref[0x7fa // 2]
    check('stopwatch over 19 report intervals', abs(sw - rs) <= 12, '%d steps, reference %d' % (sw, rs)); want = 19 * 12500000 / 75 / (51 * 384)
    check('timer interrupts over 19 report intervals', abs(tm - want) <= 1.5, '%d, documented %.1f (reference %d)' % (tm, want, rt))
    polls = (mine[0x7f4 // 2] << 16) | mine[0x7f6 // 2]; clocks = 16 * 3 * (4 + 2 * 32 + 8)                                                          # 16 lines of 32 dots; a poll (addq, tst.w abs.l, bmi taken) is 34 clocks
    check('how long the drawing takes', abs(polls * 34 - clocks) < 300, '%d polls, about %d clocks, %d expected' % (polls, polls * 34, clocks))
    print('Sega CD boot ROM hardware: %s' % ('all checks passed' if not bad else '%d FAILED' % len(bad)))
    sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
