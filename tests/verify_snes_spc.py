"""Differential test of the Super NES sound module's processor (SPC700) against snes9x.

Each case is a cartridge made here. Its 65816 program sends a random SPC700 program to the sound
module through the four ports, by the transfer protocol the module's boot loader speaks, starts it,
then takes back, byte by byte through the same ports, what the SPC700 program left: its registers,
flags and stack pointer, 64 bytes of its direct page and 32 bytes elsewhere in its RAM. The 65816
puts those in work RAM, which the test compares between the core and snes9x (through its libretro
interface). So one case checks, on both sides: the boot loader's protocol (on the core that is the
core's own replacement, not Nintendo's program), the ports in both directions, and the SPC700.

The random programs use: every addressing mode of the eight-operation group (OR, AND, EOR, CMP,
ADC, SBC and the two moves), the memory-to-memory and number-to-memory forms, shifts, rotates,
increments and decrements of A, X, Y and memory, the 16-bit operations on YA, MUL, DIV (including
by zero and with a quotient that does not fit), DAA, DAS, XCN, the single-bit operations on the
direct page and on any address, TSET1 and TCLR1, pushes and pops, forward branches on every
condition, on a memory bit, CBNE and DBNZ, and the flag instructions.
A second kind of case runs sixteen loops of known instructions, reading the module's fastest timer
(64 kHz, a four-bit count that a read clears) after each. Where a reading falls against the timer's
tick depends on how long the boot loader ran before the program started, which the two cannot agree
on (the reference runs Nintendo's loader, the core's replacement takes no time), so single readings
may differ by one either way; the running totals are compared and must stay within one count,
which they would not if any instruction took the wrong number of clocks.

Left out: SLEEP and STOP, the software interrupt, the second direct page (it is the stack's page),
and anything that reads the loader's ROM as data.
Needs snes9x's libretro core (--reference, or SNES9X_SO). Usage: python3 tests/verify_snes_spc.py --reference /path/to/snes9x_libretro.so [--programs N] [-v]
"""
import argparse, ctypes as C, os, random, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
WRAM = 0x230000; OUT = 0x1800; COUNT = 104; BASE = 0x1000        # the SPC700 program sits at $1000, clear of the memory it works on ($0300 and $0400)
def spc_random(rng, n):
    """A random SPC700 program as bytes. Direct-page operands stay in $20-$5F, addresses in $0400-$041F; $60-$63 hold two pointers there."""
    c = bytearray(); dp = lambda: rng.randrange(0x20, 0x60); ab = lambda: [rng.randrange(0x20), 0x04]; im = lambda: rng.choice([rng.getrandbits(8), 0, 0xff, 0x80, 0x7f, 1, 0x0f, 0x99])
    c += bytes([0x8f, 0x00, 0x60, 0x8f, 0x04, 0x61, 0x8f, 0x08, 0x62, 0x8f, 0x04, 0x63])                    # MOV $60,#$00 / $61,#$04 / $62,#$08 / $63,#$04
    for a in range(0x20, 0x60): c += bytes([0x8f, rng.getrandbits(8), a])                                    # fill the direct-page window
    for a in range(0x20): c += bytes([0xe8, rng.getrandbits(8), 0xc5, a, 0x04])                              # and the other one
    c += bytes([0xe8, im(), 0xcd, im(), 0x8d, im()])
    def one():
        k = rng.random(); hi = rng.randrange(6) << 5                                                         # OR AND EOR CMP ADC SBC
        if k < 0.20:
            f = rng.randrange(9)
            if f == 0: return [hi | 0x04, dp()]
            if f == 1: return [hi | 0x05] + ab()
            if f == 2: return [0xcd, dp(), hi | 0x06]                                                        # MOV X,#dp ; op A,(X)
            if f == 3: return [0xcd, rng.choice([0, 2]), hi | 0x07, 0x60]                                    # op A,[$60+X]
            if f == 4: return [hi | 0x08, im()]
            if f == 5: return [0xcd, rng.randrange(0x10), hi | 0x14, rng.randrange(0x20, 0x50)]              # op A,dp+X
            if f == 6: return [0xcd, rng.randrange(0x10), hi | 0x15, rng.randrange(0x10), 0x04]              # op A,!abs+X
            if f == 7: return [0x8d, rng.randrange(0x10), hi | 0x16, rng.randrange(0x10), 0x04]              # op A,!abs+Y
            return [0x8d, rng.randrange(0x10), hi | 0x17, rng.choice([0x60, 0x62])]                          # op A,[dp]+Y
        if k < 0.27: return rng.choice([[hi | 0x09, dp(), dp()], [hi | 0x18, im(), dp()], [0xcd, dp(), 0x8d, dp(), hi | 0x19]])
        if k < 0.37:                                                                                         # moves
            f = rng.randrange(12)
            return [[0xe4, dp()], [0xe5] + ab(), [0xc4, dp()], [0xc5] + ab(), [0xe8, im()], [0xcd, im()], [0x8d, im()], [0xeb, dp()], [0xf8, dp()], [0xcb, dp()], [0xd8, dp()],
                    rng.choice([[0x7d], [0x5d], [0xdd], [0xfd], [0xfa, dp(), dp()], [0x8f, im(), dp()], [0xcd, dp(), 0xaf], [0xcd, dp(), 0xbf], [0xcc] + ab(), [0xc9] + ab(), [0xec] + ab(), [0xe9] + ab(),
                                [0xcd, rng.randrange(0x10), 0xd4, rng.randrange(0x20, 0x50)], [0xcd, rng.randrange(0x10), 0xf4, rng.randrange(0x20, 0x50)], [0x8d, rng.randrange(0x10), 0xd6, rng.randrange(0x10), 0x04],
                                [0x8d, rng.randrange(0x10), 0xd7, 0x60], [0xcd, rng.choice([0, 2]), 0xc7, 0x60], [0x8d, rng.randrange(0x10), 0xf9, rng.randrange(0x20, 0x50)], [0xcd, rng.randrange(0x10), 0xfb, rng.randrange(0x20, 0x50)],
                                [0x8d, rng.randrange(0x10), 0xd9, rng.randrange(0x20, 0x50)], [0xcd, rng.randrange(0x10), 0xdb, rng.randrange(0x20, 0x50)]])][f]
        if k < 0.47:                                                                                         # shifts, INC, DEC
            g = rng.randrange(6) << 5; f = rng.randrange(4)
            return [[g | 0x0b, dp()], [g | 0x0c] + ab(), [0xcd, rng.randrange(0x10), g | 0x1b, rng.randrange(0x20, 0x50)], [g | 0x1c]][f]
        if k < 0.52: return rng.choice([[0x1d], [0x3d], [0xdc], [0xfc], [0xc8, im()], [0xad, im()], [0x3e, dp()], [0x7e, dp()], [0x1e] + ab(), [0x5e] + ab()])
        if k < 0.60: w = rng.randrange(0x20, 0x5f); return rng.choice([[0x1a, w], [0x3a, w], [0x5a, w], [0x7a, w], [0x9a, w], [0xba, w], [0xda, w], [0xcf], [0x9e], [0xdf], [0xbe], [0x9f]])      # a word must not reach the pointers at $60
        if k < 0.70:                                                                                         # single bits
            bit = rng.randrange(8); addr = 0x0400 + rng.randrange(0x20) + (bit << 13); w = [addr & 255, addr >> 8]
            return rng.choice([[(bit << 5) | 0x02, dp()], [(bit << 5) | 0x12, dp()], [0x0a] + w, [0x2a] + w, [0x4a] + w, [0x6a] + w, [0x8a] + w, [0xaa] + w, [0xca] + w, [0xea] + w, [0x0e] + ab(), [0x4e] + ab()])
        if k < 0.76: return rng.choice([[0x2d, 0xae], [0x4d, 0xce], [0x6d, 0xee], [0x0d, 0x8e], [0x2d, 0xce], [0x4d, 0x6d, 0xae, 0xee], [0x0d, 0xae]])
        if k < 0.82: return rng.choice([[0x60], [0x80], [0xed], [0xe0], [0xa0], [0xc0], [0x00]])
        body = rng.choice([[0xbc], [0x3d], [0xfc], [0x9c], [0x48, im()], [0x28, im()]])                    # one instruction to jump over or not
        f = rng.randrange(5)
        if f == 0: return [rng.choice([0x10, 0x30, 0x50, 0x70, 0x90, 0xb0, 0xd0, 0xf0, 0x2f]), len(body)] + body
        if f == 1: return [(rng.randrange(8) << 5) | rng.choice([0x03, 0x13]), dp(), len(body)] + body
        if f == 2: return [0x2e, dp(), len(body)] + body
        if f == 3: return [0x6e, dp(), len(body)] + body
        return [0xfe, len(body)] + body
    for i in range(n): c += bytes(one())
    return bytes(c)
def spc_timed(rng):
    """Start the fastest timer (64 kHz) with a target of 1, run loops of known length, and keep the timer's 4-bit count after each."""
    c = bytearray([0xe8, 0x6f, 0xc5, 0x00, 0x18, 0x8f, 0x01, 0xfc, 0x8f, 0x84, 0xf1, 0xe4, 0xff])                                           # MOV A,#$6F ; MOV !$1800,A (a RET) ; MOV $FC,#1 ; MOV $F1,#$84 ; MOV A,$FF (clears the count)
    for k in range(16):
        n = rng.randrange(1, 60); inner = rng.choice([[0x00], [0xbc], [0xab, 0x30], [0x84, 0x31], [0x1c], [0x7d, 0x5d], [0xe4, 0x31], [0x3f, 0x00, 0x18], [0x2d, 0xae]])      # nothing that changes Y, the loop's count; the CALL goes to a RET put at $1800
        c += bytes([0x8d, n]); body = bytes(inner); c += body + bytes([0xfe, (-(len(body) + 2)) & 0xff])     # MOV Y,#n ; loop: body ; DBNZ Y,loop
        c += bytes([0xe4, 0xff, 0xc4, 0x20 + k])                                                             # MOV A,$FF ; MOV $20+k,A
    return bytes(c)
TAIL = bytes([0xc5, 0x00, 0x03, 0xc9, 0x01, 0x03, 0xcc, 0x02, 0x03, 0x0d, 0xae, 0xc5, 0x03, 0x03, 0x9d, 0xc9, 0x04, 0x03,    # A, X, Y, the flags and the stack pointer to $0300-$0304
              0xcd, 0x00, 0xf4, 0x20, 0xd5, 0x08, 0x03, 0x3d, 0xc8, 0x40, 0xd0, 0xf6,                                         # $20-$5F to $0308
              0xcd, 0x00, 0xf5, 0x00, 0x04, 0xd5, 0x48, 0x03, 0x3d, 0xc8, 0x20, 0xd0, 0xf5,                                   # $0400-$041F to $0348
              0xcd, 0x00, 0xf5, 0x00, 0x03, 0xc4, 0xf5, 0x7d, 0xbc, 0xc4, 0xf4, 0x64, 0xf4, 0xd0, 0xfc, 0x3d, 0xc8, COUNT, 0xd0, 0xee,   # send COUNT bytes from $0300: byte to port 1, its number to port 0, wait for the number to come back
              0x2f, 0xfe])
def cartridge(spc):
    spc = spc + TAIL
    while (len(spc) + 1) & 0xff != 0xf0: spc += b'\x00'              # the number that starts the program must be clear of the byte numbers used afterwards
    n = len(spc); assert n < 0x1800
    c = bytearray([0x78, 0x18, 0xfb, 0xe2, 0x30,
                   0xad, 0x40, 0x21, 0xc9, 0xaa, 0xd0, 0xf9, 0xad, 0x41, 0x21, 0xc9, 0xbb, 0xd0, 0xf2,                        # wait for the loader's $AA and $BB
                   0xa9, BASE & 255, 0x8d, 0x42, 0x21, 0xa9, BASE >> 8, 0x8d, 0x43, 0x21, 0xa9, 0x01, 0x8d, 0x41, 0x21, 0xa9, 0xcc, 0x8d, 0x40, 0x21,
                   0xcd, 0x40, 0x21, 0xd0, 0xfb,                                                                               # wait for the echo
                   0xc2, 0x10, 0xa2, 0x00, 0x00])
    send = len(c)
    c += bytes([0xbf, 0x00, 0x90, 0x00, 0x8d, 0x41, 0x21, 0x8a, 0x8d, 0x40, 0x21, 0xcd, 0x40, 0x21, 0xd0, 0xfb, 0xe8, 0xe0, n & 255, n >> 8, 0xd0]); c += bytes([(send - (len(c) + 1)) & 0xff])
    c += bytes([0xa9, BASE & 255, 0x8d, 0x42, 0x21, 0xa9, BASE >> 8, 0x8d, 0x43, 0x21, 0xa9, 0x00, 0x8d, 0x41, 0x21, 0xa9, (n + 1) & 0xff, 0x8d, 0x40, 0x21, 0xcd, 0x40, 0x21, 0xd0, 0xfb,   # run it
                0xa2, 0x00, 0x00])
    recv = len(c)
    c += bytes([0x8a, 0x1a, 0xcd, 0x40, 0x21, 0xd0, 0xfb, 0x48, 0xad, 0x41, 0x21, 0x9f, OUT & 255, OUT >> 8, 0x7e, 0x68, 0x8d, 0x40, 0x21, 0xe8, 0xe0, COUNT, 0x00, 0xd0]); c += bytes([(recv - (len(c) + 1)) & 0xff])
    c += bytes([0xa9, 0xa5, 0x8f, (OUT + 0xff) & 255, (OUT + 0xff) >> 8, 0x7e, 0x80, 0xfe])
    rom = bytearray(0x20000); rom[0:len(c)] = c; rom[0x1000:0x1000 + n] = spc                                                  # the SPC700 program at $00:9000
    rom[0x7fc0:0x7fd5] = b'MERCURY DRIVE SPC    '; rom[0x7fd5] = 0x20; rom[0x7fd6] = 0; rom[0x7fd7] = 7; rom[0x7fd8] = 0; rom[0x7fd9] = 1
    rom[0x7f00] = 0x80; rom[0x7f01] = 0xfe
    for v in range(0x7fe0, 0x8000, 2): rom[v] = 0x00; rom[v + 1] = 0xff
    rom[0x7ffc] = 0x00; rom[0x7ffd] = 0x80; rom[0x7fdc:0x7fe0] = b'\xff\xff\x00\x00'; s = sum(rom) & 0xffff; rom[0x7fde] = s & 255; rom[0x7fdf] = s >> 8; rom[0x7fdc] = (s ^ 0xffff) & 255; rom[0x7fdd] = (s ^ 0xffff) >> 8
    return bytes(rom)
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', default=os.environ.get('SNES9X_SO')); ap.add_argument('--programs', type=int, default=40); ap.add_argument('--seed', type=int, default=1); ap.add_argument('-v', action='store_true')
    a = ap.parse_args()
    if not a.reference: sys.exit('give the path to snes9x_libretro.so with --reference or SNES9X_SO')
    bad = 0; unfinished = 0; names = ['A', 'X', 'Y', 'flags', 'stack pointer']
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t)
        for n in range(a.programs):
            rng = random.Random(a.seed * 1000 + n); timed = n % 5 == 4
            path = tmp / ('spc%d.sfc' % n); path.write_bytes(cartridge(spc_timed(rng) if timed else spc_random(rng, 220)))
            ref = Reference(a.reference, path); ref.lib.retro_reset()
            for f in range(40): ref.step(0)
            want = np.frombuffer(C.string_at(ref.memory + OUT, 256), dtype=np.uint8).copy(); ref.close()
            m = Machine(path); assert int(m.debug[55]) == 7, 'not taken for a Super NES cartridge'
            for f in range(40): m.step(0)
            got = np.asarray(m.debug[WRAM + OUT:WRAM + OUT + 256]).astype(np.uint8)
            kind = 'timed loops' if timed else 'random program'
            if want[255] != 0xa5 or got[255] != 0xa5 or int(m.debug[19]):
                unfinished += 1; print('case %d (%s) did not finish: reference %02x, core %02x, stop %x at %06x' % (n, kind, want[255], got[255], int(m.debug[19]), int(m.debug[20])))
            elif timed:
                # sixteen timer counts, each read clearing the count: compared as running totals (each count is four bits wide, so in sixteenths), which may be one apart
                w = np.cumsum(want[8:24].astype(int)) % 16; g = np.cumsum(got[8:24].astype(int)) % 16; d = (g - w + 8) % 16 - 8
                if int(np.abs(d).max()) > 1: bad += 1; print('case %d (%s, seed %d): running totals drift apart: %s' % (n, kind, a.seed * 1000 + n, ' '.join('%+d' % v for v in d)))
                elif a.v: print('case %d (%s) agrees: readings ours %s theirs %s' % (n, kind, ' '.join('%x' % v for v in got[8:24]), ' '.join('%x' % v for v in want[8:24])))
            elif not np.array_equal(want[:COUNT], got[:COUNT]):
                bad += 1; d = np.flatnonzero(want[:COUNT] != got[:COUNT])
                print('case %d (%s, seed %d): %d bytes differ:' % (n, kind, a.seed * 1000 + n, len(d)), ', '.join('%s ours %02x theirs %02x' % (names[i] if i < 5 else 'direct page $%02x' % (0x20 + i - 8) if i < 72 else 'RAM $%04x' % (0x400 + i - 72), got[i], want[i]) for i in d[:6]))
            elif a.v: print('case %d (%s) identical' % (n, kind))
    print('cases: %d, identical: %d, differing: %d, not finished: %d' % (a.programs, a.programs - bad - unfinished, bad, unfinished)); sys.exit(1 if bad or unfinished else 0)
if __name__ == '__main__': main()
