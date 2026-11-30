"""Differential test of the ARM7TDMI processor of the Game Boy Advance machine against mGBA.

Random programs are written in assembly, assembled into a cartridge, and run on the core and on mGBA
(through its libretro interface, which hands over its work RAM); each ends by storing every register
and the flags, and the 256 KB of work RAM are compared. A program is a run of ARM instructions with
blocks of Thumb instructions in between:

  ARM: all sixteen data-processing operations with and without flags, their second operand as a
    rotated number, a register, a register shifted by a number (all four kinds, including the
    by-32 and rotate-through-carry forms) or by another register (amounts 0 to 255); MUL, MLA and
    the four long multiplies; word and byte loads and stores with offsets before and after, up and
    down, with and without write-back, a shifted register as offset, and words at unaligned
    addresses; the 16-bit and signed loads and the 16-bit store; LDM and STM in their four
    directions with and without write-back; MRS and MSR of the flags; every condition code;
    forward branches, BL and BX;
  Thumb: shifts by number, three-register and small-number add and subtract, the 8-bit number
    forms, the sixteen register operations, the upper-register forms, every load and store form
    (register, 5-bit, stack and PC relative, signed and 16-bit), PUSH/POP, STMIA/LDMIA,
    conditional and unconditional branches, the long branch with link, and BX back to ARM.

Left out of the generator because the processor's own manual calls the result unpredictable or the
two emulators are known to choose differently: the carry flag after a multiply, r15 as an operand of
anything but branches, a base register that is also loaded by its own instruction, and the upper
half of unaligned 16-bit loads.
Needs mGBA's libretro core (--reference, or MGBA_SO) and the ARM assembler (ARM_PREFIX, default
arm-none-eabi-). Usage: python3 tests/verify_gba_cpu.py --reference /path/to/mgba_libretro.so [--programs N] [-v]
"""
import argparse, ctypes as C, os, random, subprocess, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
EW = 0x230000
HEADER = r"""
    .syntax unified
    .cpu arm7tdmi
    .text
    .arm
    .global _start
_start:
    b     main
    .fill 156, 1, 0
    .ascii "CPUTEST\0\0\0\0\0"
    .ascii "TEST"
    .ascii "00"
    .byte 0x96, 0, 0
    .fill 7, 1, 0
    .byte 0, 0, 0, 0
main:
"""
LOW = ['r0', 'r1', 'r2', 'r3', 'r4', 'r5']                 # free in Thumb blocks (r6 a scratch address, r7 the window)
REGS = ['r0', 'r1', 'r2', 'r3', 'r4', 'r5', 'r6', 'r7', 'r8', 'r9', 'r12', 'r14']   # free in ARM (r10 a moving address, r11 the window, r13 the stack)
CONDS = ['', '', '', '', 'eq', 'ne', 'cs', 'cc', 'mi', 'pl', 'vs', 'vc', 'hi', 'ls', 'ge', 'lt', 'gt', 'le']
def imm(rng): b = rng.getrandbits(8); r = rng.randrange(16) * 2; return ((b >> r) | (b << (32 - r))) & 0xffffffff if r else b
def arm_block(rng, n, uid):
    out = []; R = lambda: rng.choice(REGS); cond = lambda: rng.choice(CONDS)
    def op2():
        k = rng.random()
        if k < 0.3: return '#0x%x' % imm(rng)
        if k < 0.45: return R()
        if k < 0.75:
            sh = rng.choice(['lsl', 'lsr', 'asr', 'ror']); return '%s, %s #%d' % (R(), sh, rng.randrange(1, 33) if sh in ('lsr', 'asr') else rng.randrange(1, 32))
        if k < 0.8: return '%s, rrx' % R()
        return '%s, %s %s' % (R(), rng.choice(['lsl', 'lsr', 'asr', 'ror']), R())
    for i in range(n):
        k = rng.random(); c = cond()
        if k < 0.42:
            op = rng.choice(['and', 'eor', 'sub', 'rsb', 'add', 'adc', 'sbc', 'rsc', 'orr', 'bic']); s = rng.choice(['', 's'])
            out.append('%s%s%s %s, %s, %s' % (op, s, c, R(), R(), op2()))
        elif k < 0.50: out.append('%s%s%s %s, %s' % (rng.choice(['mov', 'mvn']), rng.choice(['', 's']), c, R(), op2()))
        elif k < 0.57: out.append('%s%s %s, %s' % (rng.choice(['cmp', 'cmn', 'tst', 'teq']), c, R(), op2()))
        elif k < 0.62:
            d, m, s_, a = rng.sample(REGS, 4)
            if rng.random() < 0.5: out.append('mul%s %s, %s, %s' % (c, d, m, s_))
            else: out.append('mla%s %s, %s, %s, %s' % (c, d, m, s_, a))
        elif k < 0.66:
            lo, hi, m, s_ = rng.sample(REGS, 4); out.append('%s%s %s, %s, %s, %s' % (rng.choice(['umull', 'umlal', 'smull', 'smlal']), c, lo, hi, m, s_))
        elif k < 0.76:
            byte = rng.random() < 0.4; ld = rng.random() < 0.55; name = ('ldr' if ld else 'str') + ('b' if byte else '') + c
            form = rng.randrange(5); off = rng.randrange(0, 0x100) if (byte or rng.random() < 0.15) else rng.randrange(0, 0x40) * 4
            if form == 0: out.append('%s %s, [r11, #%d]' % (name, R(), off))
            elif form == 1: out += ['add r10, r11, #0x200', '%s %s, [r10, #-%d]' % (name, R(), off)]
            elif form == 2: out += ['add r10, r11, #0x100', '%s %s, [r10, #%s%d]!' % (name, R(), rng.choice(['', '-']), off)]
            elif form == 3: out += ['add r10, r11, #0x100', '%s %s, [r10], #%s%d' % (name, R(), rng.choice(['', '-']), off)]
            else:
                x = R(); out += ['mov %s, #%d' % (x, rng.randrange(0, 0x40)), 'add r10, r11, #0x100', '%s %s, [r10, %s%s, lsl #%d]' % (name, rng.choice([r for r in REGS if r != x]), rng.choice(['', '-']), x, rng.randrange(0, 3))]
        elif k < 0.82:
            kind = rng.choice(['ldrh', 'ldrsh', 'ldrsb', 'strh']); off = rng.randrange(0, 0x80) * (1 if kind == 'ldrsb' else 2)
            form = rng.randrange(3)
            if form == 0: out.append('%s%s %s, [r11, #%d]' % (kind, c, R(), off))
            elif form == 1: out += ['add r10, r11, #0x100', '%s%s %s, [r10, #-%d]!' % (kind, c, R(), off)]
            else: out += ['add r10, r11, #0x100', '%s%s %s, [r10], #%d' % (kind, c, R(), off)]
        elif k < 0.88:
            regs = sorted(rng.sample(REGS, rng.randrange(1, 7)), key=lambda r: int(r[1:])); mode = rng.choice(['ia', 'ib', 'da', 'db'])
            out += ['add r10, r11, #0x180', '%s%s%s r10%s, {%s}' % (rng.choice(['ldm', 'stm']), mode, c, rng.choice(['', '!']), ', '.join(regs))]
        elif k < 0.91:
            if rng.random() < 0.5: out.append('mrs%s %s, cpsr' % (c, R()))
            else: out.append('msr%s cpsr_f, #0x%x0000000' % (c, rng.randrange(16)))
        elif k < 0.96:
            lab = 'a%d_%d' % (uid, i); out += ['b%s %s' % (rng.choice(CONDS[4:]), lab), '%s%s %s, %s, #%d' % (rng.choice(['add', 'eor', 'sub']), rng.choice(['', 's']), R(), R(), rng.randrange(256)), lab + ':']
        else:
            lab = 's%d_%d' % (uid, i); x = rng.choice([r for r in REGS if r != 'r14'])
            out += ['bl %s' % lab, 'b %s_e' % lab, lab + ':', 'adds %s, %s, #%d' % (x, x, rng.randrange(1, 200)), 'bx lr', lab + '_e:']
    return out
def thumb_block(rng, n, uid):
    out = ['adr r10, t%d + 1' % uid, 'bx r10', '.ltorg', '.thumb', '.balign 2', 't%d:' % uid, 'mov r7, r11']
    R = lambda: rng.choice(LOW)
    for i in range(n):
        k = rng.random()
        if k < 0.12: out.append('%ss %s, %s, #%d' % (rng.choice(['lsl', 'lsr', 'asr']), R(), R(), rng.randrange(0, 32)))
        elif k < 0.22: out.append('%ss %s, %s, %s' % (rng.choice(['add', 'sub']), R(), R(), rng.choice([R(), '#%d' % rng.randrange(8)])))
        elif k < 0.32:
            op = rng.choice(['movs', 'cmp', 'adds', 'subs']); out.append('%s %s, #%d' % (op, R(), rng.randrange(256)))
        elif k < 0.50:
            op = rng.choice(['ands', 'eors', 'lsls', 'lsrs', 'asrs', 'adcs', 'sbcs', 'rors', 'tst', 'rsbs', 'cmp', 'cmn', 'orrs', 'muls', 'bics', 'mvns'])
            a, b = rng.sample(LOW, 2)
            if op == 'rsbs': out.append('rsbs %s, %s, #0' % (a, b))
            elif op == 'muls': out.append('muls %s, %s, %s' % (a, b, a))
            elif op in ('tst', 'cmp', 'cmn', 'mvns'): out.append('%s %s, %s' % (op, a, b))
            else: out.append('%s %s, %s, %s' % (op, a, a, b))
        elif k < 0.56:
            hi = rng.choice(['r8', 'r9', 'r12']); lo = R(); f = rng.randrange(4)
            out.append(['add %s, %s' % (hi, lo), 'add %s, %s' % (lo, hi), 'mov %s, %s' % (hi, lo), 'cmp %s, %s' % (lo, hi)][f])
        elif k < 0.70:
            f = rng.randrange(6); d = R()
            if f == 0: out.append('%s %s, [r7, #%d]' % (rng.choice(['ldr', 'str']), d, rng.randrange(32) * 4))
            elif f == 1: out.append('%s %s, [r7, #%d]' % (rng.choice(['ldrb', 'strb']), d, rng.randrange(32)))
            elif f == 2: out.append('%s %s, [r7, #%d]' % (rng.choice(['ldrh', 'strh']), d, rng.randrange(32) * 2))
            elif f == 3: out.append('%s %s, [sp, #%d]' % (rng.choice(['ldr', 'str']), d, rng.randrange(16) * 4))
            elif f == 4:
                x = rng.choice([r for r in LOW if r != d]); kind = rng.choice(['ldr', 'str', 'ldrb', 'strb', 'ldrh', 'strh', 'ldrsb', 'ldrsh'])
                out += ['movs %s, #%d' % (x, rng.randrange(0, 60) * (4 if kind in ('ldr', 'str') else 2 if kind in ('ldrh', 'strh', 'ldrsh') else 1)), '%s %s, [r7, %s]' % (kind, d, x)]
            else: out += ['ldr %s, =0x%08x' % (d, rng.getrandbits(32))]
        elif k < 0.76:
            regs = sorted(rng.sample(LOW, rng.randrange(1, 5)), key=lambda r: int(r[1:])); out += ['push {%s}' % ', '.join(regs), 'pop {%s}' % ', '.join(sorted(rng.sample(LOW, len(regs)), key=lambda r: int(r[1:])))]
        elif k < 0.82:
            regs = sorted(rng.sample(LOW, rng.randrange(1, 5)), key=lambda r: int(r[1:]))
            out += ['adds r6, r7, #0', 'adds r6, #128', '%s r6!, {%s}' % (rng.choice(['stmia', 'ldmia']), ', '.join(regs))]
        elif k < 0.86: out.append('add %s, %s, #%d' % (R(), rng.choice(['sp', 'pc']), rng.randrange(64) * 4))
        elif k < 0.94:
            lab = 'tb%d_%d' % (uid, i); out += ['b%s %s' % (rng.choice(CONDS[4:] + ['']), lab), 'adds %s, #%d' % (R(), rng.randrange(256)), lab + ':']
        else:
            lab = 'ts%d_%d' % (uid, i); x = R()
            out += ['bl %s' % lab, 'b %s_e' % lab, lab + ':', 'adds %s, #%d' % (x, rng.randrange(1, 200)), 'bx lr', lab + '_e:']
    out += ['ldr r6, =ta%d' % uid, 'bx r6', '.ltorg', '.arm', '.balign 4', 'ta%d:' % uid]
    return out
def program(rng):
    out = ['ldr r11, =0x02001000', 'ldr r13, =0x02003000']
    for k in range(0, 0x200, 4): out += ['ldr r0, =0x%08x' % rng.getrandbits(32), 'str r0, [r11, #%d]' % k]
    for r in REGS: out.append('ldr %s, =0x%08x' % (r, rng.choice([rng.getrandbits(32), rng.getrandbits(8), 0xffffffff - rng.getrandbits(4), 0x80000000, 0x7fffffff, 0])))
    out += ['msr cpsr_f, #0x%x0000000' % rng.randrange(16), 'b go', '.ltorg', 'go:']
    for blk in range(6):
        out += arm_block(rng, 40, blk); out += ['b pool%d' % blk, '.ltorg', 'pool%d:' % blk]
        out += thumb_block(rng, 40, blk)
    out += ['ldr r10, =0x02000000', 'stmia r10!, {r0-r9}', 'str r12, [r10], #4', 'str r14, [r10], #4', 'mrs r0, cpsr', 'str r0, [r10], #4', 'str r13, [r10], #4', 'str r11, [r10], #4',
            'mov r0, #0x5a', 'str r0, [r10]', 'done: b done', '.ltorg']
    return HEADER + '\n'.join('    ' + l if not l.endswith(':') else l for l in out) + '\n'
def assemble(tmp, text):
    pref = os.environ.get('ARM_PREFIX', 'arm-none-eabi-'); (tmp / 't.s').write_text(text)
    for args in (['as', '-mcpu=arm7tdmi', '-o', 't.o', 't.s'], ['ld', '-Ttext=0x08000000', '-e', '_start', '-o', 't.elf', 't.o'], ['objcopy', '-O', 'binary', 't.elf', 't.bin']):
        subprocess.run([pref + args[0]] + args[1:], cwd=tmp, check=True)
    rom = bytearray((tmp / 't.bin').read_bytes()); rom[0xbd] = (-(sum(rom[0xa0:0xbd]) + 0x19)) & 0xff
    return bytes(rom).ljust(0x80000, b'\0')      # longer than the work RAM, or the reference takes a small image for one meant to be sent down a link cable and runs it from RAM
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', default=os.environ.get('MGBA_SO')); ap.add_argument('--programs', type=int, default=30); ap.add_argument('--seed', type=int, default=1); ap.add_argument('-v', action='store_true')
    a = ap.parse_args()
    if not a.reference: sys.exit('give the path to mgba_libretro.so with --reference or MGBA_SO')
    bad = 0; unfinished = 0
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t)
        for n in range(a.programs):
            rng = random.Random(a.seed * 1000 + n); path = tmp / ('cpu%d.gba' % n); path.write_bytes(assemble(tmp, program(rng)))
            ref = Reference(a.reference, path); ram = [m for m in ref.maps if m[0] == 0x02000000][0]
            for f in range(3): ref.step(0)
            want = np.frombuffer(C.string_at(ram[2], 0x3000), dtype=np.uint8).copy(); ref.close()
            m = Machine(path); assert int(m.debug[55]) == 8, 'not taken for a Game Boy Advance cartridge'
            for f in range(3): m.step(0)
            got = np.asarray(m.debug[EW:EW + 0xc00], dtype='<u4').view(np.uint8)
            if want[0x3c] != 0x5a or got[0x3c] != 0x5a or int(m.debug[19]):
                unfinished += 1; print('program %d did not finish (reference %02x, core %02x, stop %x at %08x)' % (n, want[0x3c], got[0x3c], int(m.debug[19]), int(m.debug[20])))
            elif not np.array_equal(want, got):
                bad += 1; d = np.flatnonzero(want != got); w = np.frombuffer(want.tobytes(), dtype='<u4'); g = np.frombuffer(got.tobytes(), dtype='<u4')
                names = ['r%d' % i for i in range(10)] + ['r12', 'r14', 'cpsr', 'r13', 'r11']
                print('program %d (seed %d): %d bytes differ, first at $%05x' % (n, a.seed * 1000 + n, len(d), d[0]), '| registers:', ', '.join('%s %08x/%08x' % (names[i], w[i], g[i]) for i in range(15) if w[i] != g[i]))
            elif a.v: print('program %d identical' % n)
    print('programs: %d, identical: %d, differing: %d, not finished: %d' % (a.programs, a.programs - bad - unfinished, bad, unfinished)); sys.exit(1 if bad or unfinished else 0)
if __name__ == '__main__': main()
