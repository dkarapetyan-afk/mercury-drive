"""Test of three things the PlayStation BIOS replacement and machine give a game that looks after its
own controllers, on a program assembled here and booted from a generated disc:

  the controller port (the registers at $1F801040-$1F80104E): the program does what a game's own pad
    routine does - resets and sets up the port, selects a slot, sends a byte, waits for the answer and
    then for the pad's acknowledge on interrupt line 7 - and keeps what came back. Checked: a digital
    pad in slot 1 answers $FF, $41, $5A and its sixteen buttons (low when pressed, for two different
    sets of buttons), acknowledging every byte but the last; slot 2 answers nothing and never
    acknowledges; nor does a memory card's address on slot 1;
  the kernel's chains of a game's own interrupt handlers (SysEnqIntRP, SysDeqIntRP): three entries are
    installed. Checked: on every vertical blank each entry's check routine is called and, where it
    answers anything but zero, its handler, with that answer as its argument; an entry whose check
    answers zero has its handler left alone; priority 0 runs before priority 2; once a frame exactly;
    and after SysDeqIntRP the entry is no longer called while the machine goes on running (the program
    first tells the kernel not to acknowledge the vertical blank itself, as games' libraries do, or
    the lower-priority entry would find nothing waiting);
  a memory-card check (_card_info): with no card in the console, the time-out event of the hardware
    card class and of the software card class arrive (the "done" event does not), a few frames later.

This checks the core against the documented behaviour (the PSX-SPX specifications), piece by piece;
there is no reference emulator in it. One thing is deliberately not as on a console: the pad's
acknowledge line is never shown low in the status register (a pad holds it low for a few
microseconds; the core's clock for this moves in steps of 16), only the interrupt request it causes.
Needs the MIPS assembler (MIPS_PREFIX, default mipsel-linux-gnu-). Usage: python3 tests/verify_ps1_pad.py [-v]
"""
import os, subprocess, sys, tempfile
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from verify_ps1_cpu import image, BASE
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
    lui   $s6, 0x1f80
    li    $a0, 2
    la    $a1, entry2
    bios  0xc0, 0x02                    # SysEnqIntRP(2, entry2)
    li    $a0, 0
    la    $a1, entry0
    bios  0xc0, 0x02
    li    $a0, 1
    la    $a1, entry1
    bios  0xc0, 0x02
    lui   $a0, 0xf400
    ori   $a0, 1
    li    $a1, 0x0100
    li    $a2, 0x2000
    move  $a3, $zero
    bios  0xb0, 0x08                    # OpenEvent(software card class, time-out, to be polled)
    sw    $v0, 0x40($s7)
    move  $a0, $v0
    bios  0xb0, 0x0c                    # EnableEvent
    lui   $a0, 0xf400
    ori   $a0, 1
    li    $a1, 0x0004
    li    $a2, 0x2000
    move  $a3, $zero
    bios  0xb0, 0x08                    # the same class's "done" event
    sw    $v0, 0x44($s7)
    move  $a0, $v0
    bios  0xb0, 0x0c
    lui   $a0, 0xf000
    ori   $a0, 0x11
    li    $a1, 0x0100
    li    $a2, 0x2000
    move  $a3, $zero
    bios  0xb0, 0x08                    # hardware card class, time-out
    sw    $v0, 0x48($s7)
    move  $a0, $v0
    bios  0xb0, 0x0c
    li    $a0, 0
    bios  0xa0, 0xab                    # _card_info(0)
    sw    $v0, 0x4c($s7)
    li    $a0, 3
    move  $a1, $zero
    bios  0xc0, 0x0a                    # ChangeClearRCnt(3, 0): the kernel is not to acknowledge the vertical blank itself
    li    $t0, 1
    sw    $t0, 0x1074($s6)              # vertical-blank interrupt on
    li    $a0, 2
    syscall                             # ExitCriticalSection
    nop
loop:
    lw    $a0, 0x40($s7)
    bios  0xb0, 0x0b                    # TestEvent
    lw    $t0, 0x50($s7)
    nop
    or    $t0, $t0, $v0
    sw    $t0, 0x50($s7)
    lw    $a0, 0x44($s7)
    bios  0xb0, 0x0b
    lw    $t0, 0x54($s7)
    nop
    or    $t0, $t0, $v0
    sw    $t0, 0x54($s7)
    lw    $a0, 0x48($s7)
    bios  0xb0, 0x0b
    lw    $t0, 0x58($s7)
    nop
    or    $t0, $t0, $v0
    sw    $t0, 0x58($s7)
    lw    $t0, 0x60($s7)                # the test asks for entry2 to be taken out
    nop
    beqz  $t0, 1f
    nop
    sw    $zero, 0x60($s7)
    li    $a0, 2
    la    $a1, entry2
    bios  0xc0, 0x03                    # SysDeqIntRP(2, entry2)
    sw    $v0, 0x64($s7)
1:  li    $a0, 0x1003                   # slot 1, acknowledge raises the interrupt request
    la    $a1, seq_pad
    li    $a2, 5
    jal   exchange
    addiu $a3, $s7, 0x00
    li    $a0, 0x3003                   # slot 2
    la    $a1, seq_pad
    li    $a2, 1
    jal   exchange
    addiu $a3, $s7, 0x10
    li    $a0, 0x1003
    la    $a1, seq_card
    li    $a2, 1
    jal   exchange
    addiu $a3, $s7, 0x20
    lw    $t0, 0x70($s7)
    nop
    addiu $t0, 1
    j     loop
    sw    $t0, 0x70($s7)                # rounds done

# exchange(control, bytes, count, out): out[i] is the answer to byte i, out[8+i] whether its acknowledge came
exchange:
    li    $t0, 0x40
    sh    $t0, 0x104a($s6)
    sh    $zero, 0x104a($s6)
    li    $t0, 0x0d
    sh    $t0, 0x1048($s6)
    li    $t0, 0x88
    sh    $t0, 0x104e($s6)
    sh    $a0, 0x104a($s6)
    move  $t4, $zero
2:  li    $t0, -129
    sw    $t0, 0x1070($s6)              # forget an earlier request on line 7
    lhu   $t0, 0x104a($s6)
    nop
    ori   $t0, 0x10
    sh    $t0, 0x104a($s6)              # and the port's own flag
    addu  $t1, $a1, $t4
    lbu   $t1, 0($t1)
    nop
    sb    $t1, 0x1040($s6)
3:  lhu   $t0, 0x1044($s6)
    nop
    andi  $t0, 2
    beqz  $t0, 3b
    nop
    lbu   $t0, 0x1040($s6)
    addu  $t1, $a3, $t4
    sb    $t0, 0($t1)
    li    $t2, 4000
4:  lw    $t0, 0x1070($s6)
    nop
    andi  $t0, 0x80
    bnez  $t0, 5f
    addiu $t2, -1
    bnez  $t2, 4b
    nop
5:  sltu  $t0, $zero, $t0
    sb    $t0, 8($t1)
    addiu $t4, 1
    bne   $t4, $a2, 2b
    nop
    jr    $ra
    sh    $zero, 0x104a($s6)

check2:                                 # is a vertical blank waiting?
    lui   $t0, 0x1f80
    lw    $v0, 0x1070($t0)
    jr    $ra
    andi  $v0, 1
handler2:                               # counts them, notes its turn, acknowledges
    lui   $t0, 0x1f80
    lui   $t1, 0x8010
    lw    $t2, 0x80($t1)
    nop
    addu  $t2, $a0
    sw    $t2, 0x80($t1)
    lw    $t2, 0x88($t1)
    nop
    sll   $t2, 4
    ori   $t2, 2
    sw    $t2, 0x88($t1)
    li    $t2, -2
    jr    $ra
    sw    $t2, 0x1070($t0)
check0:
    lui   $t0, 0x1f80
    lw    $v0, 0x1070($t0)
    nop
    andi  $v0, 1
    sll   $t0, $v0, 1
    or    $v0, $t0
    sll   $t0, 1
    jr    $ra
    or    $v0, $t0                      # 7 if a vertical blank is waiting, else 0
handler0:                               # keeps the answer it was given and notes its turn
    lui   $t1, 0x8010
    sw    $a0, 0x84($t1)
    lw    $t2, 0x88($t1)
    nop
    sll   $t2, 4
    ori   $t2, 1
    jr    $ra
    sw    $t2, 0x88($t1)
check1:
    jr    $ra
    move  $v0, $zero
handler1:                               # must never run
    lui   $t1, 0x8010
    li    $t2, 1
    jr    $ra
    sw    $t2, 0x8c($t1)
    .balign 4
entry2: .word 0, handler2, check2, 0
entry0: .word 0, handler0, check0, 0
entry1: .word 0, handler1, check1, 0
seq_pad:  .byte 0x01, 0x42, 0x00, 0x00, 0x00
seq_card: .byte 0x81
    .balign 4
"""
def assemble(tmp):
    pref = os.environ.get('MIPS_PREFIX', 'mipsel-linux-gnu-'); (tmp / 't.s').write_text(SOURCE)
    for args in (['as', '-EL', '-march=r3000', '-mabi=32', '-non_shared', '-o', 't.o', 't.s'], ['ld', '-EL', '-Ttext=0x%x' % BASE, '-e', '_start', '-o', 't.elf', 't.o'], ['objcopy', '-O', 'binary', '-j', '.text', 't.elf', 't.bin']):
        subprocess.run([pref + args[0]] + args[1:], cwd=tmp, check=True)
    return (tmp / 't.bin').read_bytes()
def main():
    bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
        elif '-v' in sys.argv: print('ok   %s %s' % (what, detail))
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t); path = tmp / 'pad.iso'; path.write_bytes(image(assemble(tmp))); m = Machine(path); d = m.debug
        check('taken for a PlayStation disc', int(d[55]) == 4, 'mode %d' % int(d[55]))
        word = lambda a: int(d[RAM + ((OUT + a) >> 2)]); byte = lambda a: (word(a & ~3) >> ((a & 3) * 8)) & 255
        def run(n, pad):
            for f in range(n): m.step(pad)
        run(12, 0x80)                                                         # Start held
        check('no stop', int(d[19]) == 0, 'stop %x at %08x' % (int(d[19]), int(d[20])))
        got = [byte(i) for i in range(5)]; acks = [byte(8 + i) for i in range(5)]
        check('slot 1: a digital pad answers, Start pressed', got == [0xff, 0x41, 0x5a, 0xf7, 0xff], ' '.join('%02x' % v for v in got))
        check('slot 1: every byte acknowledged but the last', acks == [1, 1, 1, 1, 0], str(acks))
        check('slot 2: nothing answers or acknowledges', byte(0x10) == 0xff and byte(0x18) == 0, '%02x %d' % (byte(0x10), byte(0x18)))
        check('a memory card address: nothing answers or acknowledges', byte(0x20) == 0xff and byte(0x28) == 0, '%02x %d' % (byte(0x20), byte(0x28)))
        run(6, 0x14)                                                          # Cross and Left
        got = [byte(i) for i in range(5)]
        check('slot 1: Cross and Left pressed', got == [0xff, 0x41, 0x5a, 0x7f, 0xbf], ' '.join('%02x' % v for v in got))
        run(4, 0); got = [byte(i) for i in range(5)]
        check('slot 1: nothing pressed', got[3:] == [0xff, 0xff], ' '.join('%02x' % v for v in got))
        check('_card_info starts the check', word(0x4c) == 1, str(word(0x4c)))
        check('no card: both time-out events arrive, the done event does not', word(0x50) == 1 and word(0x58) == 1 and word(0x54) == 0, 'software %d hardware %d done %d' % (word(0x50), word(0x58), word(0x54)))
        v0 = word(0x80); r0 = word(0x70); run(20, 0)
        check('the handler runs once a vertical blank', word(0x80) - v0 == 20, str(word(0x80) - v0))
        check('the handler is given the check routine\'s answer', word(0x84) == 7, str(word(0x84)))
        check('priority 0 before priority 2', (word(0x88) & 0xff) == 0x12, '%02x' % (word(0x88) & 0xff))
        check('a check that answers zero keeps its handler from running', word(0x8c) == 0, str(word(0x8c)))
        check('the program runs on between interrupts', word(0x70) - r0 >= 20, '%d rounds in 20 frames' % (word(0x70) - r0))
        d[RAM + ((OUT + 0x60) >> 2)] = 1; run(3, 0); v1 = word(0x80); r1 = word(0x70); run(20, 0)
        check('SysDeqIntRP returns the entry', word(0x64) != 0, '%08x' % word(0x64))
        check('a removed entry is no longer called, and the machine goes on', word(0x80) == v1 and word(0x70) - r1 >= 20 and int(d[19]) == 0, 'counted %d more, %d rounds' % (word(0x80) - v1, word(0x70) - r1))
    print('checks failed: %d' % len(bad)); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
