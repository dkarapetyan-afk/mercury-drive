"""Differential test of the Game Gear's Z80 against Genesis Plus GX.

Each case is a small generated Game Gear ROM run on both emulators. Timing cases synchronise to the
line counter, repeat one instruction group a few hundred times and store the line counter at the
end, so a difference of a fraction of a clock per instruction shows up as a different line. Function
cases run random instruction sequences and store every register and the flags. The 8 KB of RAM must
be identical on both sides.

Three things are left out on purpose. Block input (INI, IND, INIR, INDR) is not timed: the reference
charges 20 clocks where Zilog documents 16 and the core follows the documentation. The halves of IX
and IY used as 8-bit registers (undocumented) are in the random programs but not timed: the reference
charges 9 clocks where the processor takes two opcode fetches, 8. BIT n,(HL) is not generated: bits
3 and 5 of the flags then come from an internal register the core does not model.
Usage: python3 tests/verify_gg_cpu.py --reference /path/to/genesis_plus_gx_libretro.so [--programs 60]
"""
import argparse, ctypes as C, random, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
START = 0x100; SUB = 0x90; SUBZ = 0x98; W = 0xC100          # W: a RAM window the cases may use
def rom(body, irq=b'\xfb\xed\x4d'):
    """Reset stub, tiny subroutines for call/return timing, the body at START, a Game Gear header."""
    b = bytearray([0xff]) * 0x8000
    b[0:9] = bytes([0xf3, 0xed, 0x56, 0x31, 0xf0, 0xdf, 0xc3, START & 255, START >> 8])   # di; im 1; ld sp,dff0; jp start
    assert len(irq) <= 0x2e; b[0x10] = 0xc9; b[0x38:0x38 + len(irq)] = irq; b[0x66:0x68] = bytes([0xed, 0x45])
    b[SUB] = 0xc9; b[SUBZ:SUBZ + 2] = bytes([0xc8, 0xc9])                                # ret ; ret z / ret
    assert len(body) < 0x7e00; b[START:START + len(body)] = body
    b[0x7ff0:0x8000] = b'TMR SEGA' + bytes([0, 0, 0, 0, 0, 0, 0, 0x60])
    return bytes(b)
def w16(v): return bytes([v & 255, (v >> 8) & 255])
# Timing cases: name, instruction bytes. They may use anything but the alternate BC (the loop counter).
HL = bytes([0x21]) + w16(W); IX = bytes([0xdd, 0x21]) + w16(W + 0x40); IY = bytes([0xfd, 0x21]) + w16(W + 0x60)
TIMING = [
 ('nop', b'\x00'), ('ld r,r', b'\x41'), ('ld r,n', b'\x06\x12'), ('ld r,(hl)', HL + b'\x46'), ('ld (hl),r', HL + b'\x70'),
 ('ld (hl),n', HL + b'\x36\x55'), ('ld a,(bc)', b'\x01' + w16(W) + b'\x0a'), ('ld (de),a', b'\x11' + w16(W) + b'\x12'),
 ('ld a,(nn)', b'\x3a' + w16(W)), ('ld (nn),a', b'\x32' + w16(W)), ('ld hl,(nn)', b'\x2a' + w16(W)), ('ld (nn),hl', b'\x22' + w16(W)),
 ('ld bc,(nn)', b'\xed\x4b' + w16(W)), ('ld (nn),de', b'\xed\x53' + w16(W)), ('ld sp,(nn) / ld (nn),sp', b'\xed\x73' + w16(W) + b'\xed\x7b' + w16(W)),
 ('push/pop', b'\xc5\xc1'), ('push af/pop af', b'\xf5\xf1'), ('ex (sp),hl', b'\xe5\xe3\xe1'), ('ex de,hl / exx / ex af', b'\xeb\xd9\xd9\x08\x08'),
 ('add hl,de', b'\x19'), ('adc hl,de', b'\xed\x5a'), ('sbc hl,bc', b'\xed\x42'), ('inc r', b'\x04'), ('inc (hl)', HL + b'\x34'), ('dec (hl)', HL + b'\x35'),
 ('inc rr', b'\x13'), ('dec rr', b'\x2b'), ('alu r', b'\x80\x98\xa1\xb2\xab\xbc'), ('alu n', b'\xc6\x11\xfe\x22'), ('alu (hl)', HL + b'\x86\xbe'),
 ('rotates a', b'\x07\x0f\x17\x1f'), ('daa cpl scf ccf', b'\x27\x2f\x37\x3f'), ('cb r', b'\xcb\x00\xcb\x39\xcb\x52\xcb\xc3\xcb\x94'),
 ('cb (hl)', HL + b'\xcb\x06\xcb\xc6\xcb\x8e'), ('bit (hl)', HL + b'\xcb\x46\xcb\x7e'),
 ('jp', b'\xc3' + w16(0)), ('jp cc', b'\xaf\xca' + w16(0) + b'\xc2' + w16(0)), ('jr', b'\x18\x01\x00'), ('jr cc taken', b'\xaf\x28\x01\x00'),
 ('jr cc not taken', b'\xaf\x20\x01\x00'), ('djnz taken', b'\x06\x02\x10\x01\x00'), ('djnz not taken', b'\x06\x01\x10\x01\x00'),
 ('jp (hl)', b'\x21' + w16(0) + b'\xe9'), ('call/ret', b'\xcd' + w16(SUB)), ('call cc taken', b'\xaf\xcc' + w16(SUB)), ('call cc not taken', b'\xaf\xc4' + w16(SUB)),
 ('ret cc taken', b'\xaf\xcd' + w16(SUBZ)), ('ret cc not taken', b'\xaf\x3c\xcd' + w16(SUBZ)), ('rst', b'\xd7'),
 ('in a,(n)', b'\xdb\x01'), ('out (n),a', b'\xd3\x01'), ('in r,(c)', b'\x0e\x01\xed\x50'), ('out (c),r', b'\x0e\x01\xed\x51'),
 ('ldi', HL + b'\x11' + w16(W + 0x20) + b'\x01\x02\x00\xed\xa0'), ('ldir x3', HL + b'\x11' + w16(W + 0x20) + b'\x01\x03\x00\xed\xb0'),
 ('lddr x3', b'\x21' + w16(W + 8) + b'\x11' + w16(W + 0x28) + b'\x01\x03\x00\xed\xb8'), ('cpi', HL + b'\x01\x02\x00\xed\xa1'),
 ('cpir x3', HL + b'\x01\x03\x00\x3e\xa7\xed\xb1'), ('outi', HL + b'\x01\x01\x02\xed\xa3'), ('otir x2', HL + b'\x01\x01\x02\xed\xb3'),
 ('neg', b'\xed\x44'), ('rrd/rld', HL + b'\xed\x67\xed\x6f'),
 ('ld a,i / ld i,a', b'\xed\x57\xed\x47'), ('ld a,r / ld r,a', b'\xed\x5f\xed\x4f'), ('im 1', b'\xed\x56'),
 ('ld ix,nn', IX), ('ld (ix+d),r', IX + b'\xdd\x70\x02'), ('ld r,(ix+d)', IX + b'\xdd\x5e\x03'), ('ld (ix+d),n', IX + b'\xdd\x36\x01\x77'),
 ('inc (ix+d)', IX + b'\xdd\x34\x04'), ('alu (ix+d)', IX + b'\xdd\x86\x01\xdd\xbe\x02'), ('add ix,bc', b'\xdd\x09'), ('inc ix', b'\xdd\x23'),
 ('push/pop ix', b'\xdd\xe5\xdd\xe1'), ('ex (sp),ix', b'\xdd\xe5\xdd\xe3\xdd\xe1'), ('jp (iy)', b'\xfd\x21' + w16(0) + b'\xfd\xe9'),
 ('ld (nn),ix / ld ix,(nn)', b'\xdd\x22' + w16(W) + b'\xdd\x2a' + w16(W)), ('ddcb rot', IX + b'\xdd\xcb\x01\x06\xdd\xcb\x02\xc6'), ('ddcb bit', IX + b'\xdd\xcb\x01\x46'),
 ('ld sp,ix', b'\xed\x73' + w16(W) + b'\xdd\x21\xf0\xdf\xdd\xf9'), ('ld (iy+d),r', IY + b'\xfd\x71\x05'),
]
# Video timing cases: when the frame and line interrupts arrive and what the line counter reads.
def reg(n, v): return bytes([0x3e, v, 0xd3, 0xbf, 0x3e, 0x80 | n, 0xd3, 0xbf])                 # write video register n
NOTE = bytes([0xf5, 0xdb, 0x7e, 0x77, 0x23, 0xdb, 0xbf, 0xf1, 0xfb, 0xed, 0x4d])               # handler: store the line counter at (HL++), read status
WAITFLAG = bytes([0x13, 0xdb, 0xbf, 0xe6, 0x80, 0x28, 0xf9])                                    # inc de; in a,(bf); and 80h; jr z
VIDEO = [
 ('status flag polled', reg(1, 0xc0) + b'\x11\x00\x00' + WAITFLAG + b'\xed\x53\x00\xc0\xdb\x7e\x32\x02\xc0' + b'\x11\x00\x00' + WAITFLAG + b'\xed\x53\x04\xc0\xdb\x7e\x32\x06\xc0\x76', None),
 ('frame interrupt', b'\x21\x00\xc0' + reg(1, 0xe0) + b'\xfb' + b'\x76' * 6 + b'\xf3\x76', NOTE),
 ('line interrupt every 16', b'\x21\x00\xc0' + reg(10, 0x0f) + reg(0, 0x16) + reg(1, 0xc0) + b'\xfb' + b'\x76' * 30 + b'\xf3\x76', NOTE),
 ('line interrupt every line', b'\x21\x00\xc0' + reg(10, 0x00) + reg(0, 0x16) + reg(1, 0xc0) + b'\xfb' + b'\x76' * 250 + b'\xf3\x76', NOTE),
 ('line and frame interrupts', b'\x21\x00\xc0' + reg(10, 0x3f) + reg(0, 0x16) + reg(1, 0xe0) + b'\xfb' + b'\x76' * 24 + b'\xf3\x76', NOTE),
 ('enable with flag pending', reg(1, 0xc0) + b'\xdb\x7e\xfe\xd0\x20\xfa' + b'\x06\x10\xfb' + reg(1, 0xe0) + b'\x04' * 8 + b'\xf3\x76', b'\x78\x32\x00\xc0\xf3\x76'),
 ('line counter values', b'\x21\x00\xc0\x11\x2c\x01\x0e\xff' + b'\xdb\x7e\xb9\x28\xfb\x4f\x77\x23\x1b\x7a\xb3\x20\xf3\x76', None),
 ('counter reload in blanking', b'\x21\x00\xc0' + reg(10, 0x80) + reg(0, 0x16) + reg(1, 0xc0) + b'\xdb\x7e\xfe\xc8\x20\xfa' + reg(10, 0x05) + b'\xfb' + b'\x76' * 12 + b'\xf3\x76', NOTE),
]
def timing_rom(code, loops=1600):
    """Wait for line 0x20, run the case `loops` times, store the line counter (and the next reading) in RAM."""
    b = bytearray()
    b += bytes([0xdb, 0x7e, 0xfe, 0x20, 0x20, 0xfa])                      # sync: in a,(7e); cp 20h; jr nz
    b += bytes([0xd9, 0x01]) + w16(loops) + bytes([0xd9])                 # exx; ld bc,loops; exx
    top = START + len(b); fixed = bytearray(code)
    for i in range(len(fixed) - 2):                                       # jump targets written as 0000 mean "the next instruction"
        if fixed[i] in (0xc3, 0xca, 0xc2) and fixed[i + 1] == 0 and fixed[i + 2] == 0: fixed[i + 1:i + 3] = w16(top + i + 3)
        if fixed[i] == 0x21 and fixed[i + 1] == 0 and fixed[i + 2] == 0 and i + 3 < len(fixed) and fixed[i + 3] in (0xe9, 0xfd): fixed[i + 1:i + 3] = w16(top + i + (4 if fixed[i + 3] == 0xe9 else 5))
    b += fixed
    b += bytes([0xd9, 0x0b, 0x78, 0xb1, 0xd9, 0xc2]) + w16(top)            # exx; dec bc; ld a,b; or c; exx; jp nz,top
    b += bytes([0xdb, 0x7e, 0x32]) + w16(0xc000) + bytes([0x76])          # in a,(7e); ld (c000),a; halt
    return rom(bytes(b))
def random_steps(rng, n=120):
    """Random straight-line code over registers and the RAM window, one bytes object per step."""
    steps = []; b = bytearray()
    for op, reg in ((0x01, None), (0x11, None), (0x21, None), (0xdd, 0x21), (0xfd, 0x21)):
        b += bytes([op] if reg is None else [op, reg]) + w16(rng.getrandbits(16))
    b += bytes([0x3e, rng.getrandbits(8), 0xd9, 0x01]) + w16(rng.getrandbits(16)) + bytes([0x11]) + w16(rng.getrandbits(16)) + bytes([0x21]) + w16(rng.getrandbits(16)) + bytes([0xd9])
    r8 = [0, 1, 2, 3, 4, 5, 7]; steps.append(bytes(b)); pos = len(b)
    for _ in range(n):
        b = bytearray()
        k = rng.random()
        if k < 0.20: b += bytes([0x80 | (rng.randrange(8) << 3) | rng.choice(r8)])                        # alu a,r
        elif k < 0.28: b += bytes([0xc6 | (rng.randrange(8) << 3), rng.getrandbits(8)])                    # alu a,n
        elif k < 0.36: b += bytes([0x04 | (rng.choice(r8) << 3) | rng.randrange(2)])                       # inc/dec r
        elif k < 0.42: b += bytes([0x40 | (rng.choice(r8) << 3) | rng.choice(r8)])                         # ld r,r
        elif k < 0.48: b += bytes([rng.choice([0x07, 0x0f, 0x17, 0x1f, 0x27, 0x2f, 0x37, 0x3f])])          # accumulator and flag ops
        elif k < 0.58: b += bytes([0xcb, (rng.randrange(256) & 0xf8) | rng.choice(r8)])                    # shifts, bit, res, set
        elif k < 0.64: b += bytes([rng.choice([0x09, 0x19, 0x29, 0x03, 0x13, 0x23, 0x0b, 0x1b, 0x2b])])    # 16-bit add, inc, dec
        elif k < 0.69: b += bytes([0xed, rng.choice([0x42, 0x52, 0x62, 0x4a, 0x5a, 0x6a, 0x44])])          # adc/sbc hl, neg
        elif k < 0.75: b += bytes([0x21]) + w16(W + rng.randrange(64)) + bytes([rng.choice([0x34, 0x35, 0x77, 0x7e, 0x86, 0x96, 0xbe, 0xa6, 0xb6, 0xae])])
        elif k < 0.80: b += bytes([0x21]) + w16(W + rng.randrange(64)) + bytes([0xcb, (rng.choice([x for x in range(256) if not 0x40 <= x < 0x80]) & 0xf8) | 6])
        elif k < 0.85: b += bytes([0xdd, 0x21]) + w16(W + 64) + bytes([0xdd, rng.choice([0x34, 0x35, 0x86, 0x96, 0xbe, 0x77, 0x7e, 0x46, 0x70]), rng.randrange(-32, 32) & 255])
        elif k < 0.88: b += bytes([0xdd, 0x21]) + w16(W + 64) + bytes([0xdd, 0xcb, rng.randrange(-32, 32) & 255, (rng.randrange(256) & 0xf8) | 6])
        elif k < 0.90:                                                                                     # the halves of ix and iy as 8-bit registers
            half = [0x40 | d << 3 | s for d in r8 for s in r8 if 4 in (d, s) or 5 in (d, s)] + [0x80 | y << 3 | s for y in range(8) for s in (4, 5)] + [0x24, 0x25, 0x2c, 0x2d]
            b += bytes([rng.choice([0xdd, 0xfd]), rng.choice(half)]) if rng.random() < 0.85 else bytes([rng.choice([0xdd, 0xfd]), rng.choice([0x26, 0x2e]), rng.getrandbits(8)])
        elif k < 0.91: b += bytes([0xdd, rng.choice([0x09, 0x19, 0x29, 0x39, 0x23, 0x2b])])
        elif k < 0.94: b += bytes([0x21]) + w16(W + rng.randrange(8, 56)) + bytes([0x11]) + w16(W + 128 + rng.randrange(32)) + bytes([0x01, rng.randrange(1, 5), 0, 0xed, rng.choice([0xa0, 0xa8, 0xb0, 0xb8, 0xa1, 0xa9, 0xb1, 0xb9])])
        elif k < 0.97: b += bytes([0x21]) + w16(W + rng.randrange(64)) + bytes([0xed, rng.choice([0x67, 0x6f])])
        else: b += bytes([rng.choice([0x08, 0xd9, 0xeb])])
        b += bytes([0xf5, 0xe1, 0x22]) + w16(0xc200 + 2 * (len(steps) % 120)) if rng.random() < 0.25 else b''   # push af; pop hl; ld (..),hl: flags on record
        steps.append(bytes(b))
    return steps
def random_body(steps):
    """The steps, then every register stored to RAM."""
    b = bytearray(b''.join(steps))
    out = 0xc010
    b += bytes([0xf5, 0xe5, 0xd5, 0xc5, 0xdd, 0xe5, 0xfd, 0xe5, 0xd9, 0xe5, 0xd5, 0xc5, 0x08, 0xf5])        # everything onto the stack
    b += bytes([0x21, 0, 0, 0x39, 0x11]) + w16(out) + bytes([0x01, 28, 0, 0xed, 0xb0, 0x76])                # copy it out, halt
    return rom(bytes(b))
def run_pair(path, data, ref_lib, frames):
    path.write_bytes(data); m = Machine(path); r = Reference(ref_lib, path)
    for _ in range(frames): m.step(0); r.step(0)
    mine = np.array(m.debug[0x21000:0x21000 + 8192], dtype=np.uint8); want = np.frombuffer(C.string_at(r.memory, 8192), dtype=np.uint8).copy()
    fault = int(m.debug[19]); r.close(); return mine, want, fault
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', required=True); ap.add_argument('--programs', type=int, default=60)
    ap.add_argument('--seed', type=int, default=1); ap.add_argument('--only'); a = ap.parse_args(); bad = 0
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / 'case.gg'
        for name, code in TIMING:
            if a.only and a.only not in name: continue
            mine, want, fault = run_pair(path, timing_rom(code), a.reference, 9)
            assert want[0] != 0, 'timing case %s did not finish on the reference' % name
            lines = lambda v: [v] if v < 0xd5 else ([v, v + 6] if v <= 0xda else [v + 6])       # the counter repeats D5-DA
            apart = min(min(abs(x - y), 262 - abs(x - y)) for x in lines(int(mine[0])) for y in lines(int(want[0])))
            if fault or apart > 1 or not (mine[1:] == want[1:]).all():
                bad += 1; print('timing %-26s end line: core %3d, reference %3d%s%s' % (name, mine[0], want[0], '' if (mine[1:] == want[1:]).all() else '  (other RAM differs: %s)' % ' '.join('%04x:%02x/%02x' % (0xc000 + i, mine[i], want[i]) for i in np.nonzero(mine != want)[0][1:6]), '  FAULT %x' % fault if fault else ''))
        for name, code, irq in VIDEO:
            if a.only and a.only not in name: continue
            mine, want, fault = run_pair(path, rom(code) if irq is None else rom(code, irq), a.reference, 12)
            assert want[:8].any(), 'video case %s recorded nothing on the reference' % name
            diff = np.nonzero(mine != want)[0]
            if fault or len(diff):
                bad += 1; print('video %-26s %d RAM bytes differ. core %s | reference %s%s' % (name, len(diff), mine[:40].tobytes().hex(' ') if a.only else mine[:16].tobytes().hex(' '), want[:40].tobytes().hex(' ') if a.only else want[:16].tobytes().hex(' '), '  FAULT %x' % fault if fault else ''))
        rng = random.Random(a.seed)
        for t in range(0 if a.only else a.programs):
            steps = random_steps(rng); mine, want, fault = run_pair(path, random_body(steps), a.reference, 3)
            diff = np.nonzero(mine != want)[0]
            assert want[0x10:0x2c].any(), 'random program %d stored nothing on the reference' % t
            if fault or len(diff):
                bad += 1
                lo, hi = 1, len(steps)                      # the shortest prefix that still differs ends in the step at fault
                while lo < hi:
                    mid = (lo + hi) // 2; m2, w2, f2 = run_pair(path, random_body(steps[:mid]), a.reference, 3)
                    if f2 or (m2 != w2).any(): hi = mid
                    else: lo = mid + 1
                if bad <= 40: print('program %d: %d RAM bytes differ (%s); first diverging step: %s%s' % (t, len(diff), ' '.join('%04x:%02x/%02x' % (0xc000 + i, mine[i], want[i]) for i in diff[:4]), steps[lo - 1].hex(' '), '  FAULT %x' % fault if fault else ''))
    print('timing cases: %d, video cases: %d, random programs: %d, mismatching: %d' % (len(TIMING), len(VIDEO), a.programs, bad))
    assert bad == 0
if __name__ == '__main__': main()
