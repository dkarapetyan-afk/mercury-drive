"""Test of the Neo Geo CD machine and of the system-ROM replacement, on a disc generated here.

No emulator runs a Neo Geo CD disc without the console's system ROM, so there is no whole-machine
reference to compare with; this test checks the documented behaviour (neogeodev wiki) piece by piece.
A small 68000 program, a Z80 program, fix tiles, sprite tiles and a second program file are put on an
ISO9660 image with an IPL.TXT, and the core is asked to boot it. Checked:

  detection and loading: the image is taken for a Neo Geo CD, IPL.TXT's files land where bank and
    offset say, and a file asked for later through BIOSF_LOADFILE (its name given with ";1") lands too;
  the start-up sequence: USER is asked to initialise (request 0), then to run (request 2), by way of
    SYSTEM_RETURN;
  the picture: a fix tile and its colours, a sprite at its place, the same sprite at half width (the
    hardware's own table of kept pixels), the backdrop colour, the dark bit;
  interrupts: vertical blank once a frame on level 2, the pixel timer on level 1 at its rate;
  SYSTEM_IO: the pad in RAM with a pressed button as a 1, Start, and the call to PLAYER_START;
  sound: the Z80 runs the program from the disc, takes a command through its NMI and replies; an SSG
    tone and an FM note come out at the pitches their registers set (times the 60/59.19 by which the
    machine runs fast);
  an entry point of the system ROM the replacement does not have stops the machine and names it.

Not covered: FM beyond one note's pitch (the model itself is checked by verify_fm.py), ADPCM-A (its
decoder follows the documented one and the step table; not exercised here), CD audio,
vertical shrinking (the console's table for it is a ROM that is not available; lines are picked
evenly), and any commercial disc.
Needs the m68k assembler (M68K_PREFIX, default m68k-linux-gnu-). Usage: python3 tests/verify_ngcd.py
"""
import os, struct, subprocess, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from machine import Machine
PRG = 0x230000; NG = 0x5c0000
SOURCE = r"""
    .org 0
    .long 0x0010F300, 0x00C00402
    .fill 23, 4, 0x00C00426
    .long timer_irq, vblank_irq, 0x00C00426
    .org 0x100
    .ascii "NEO-GEO"
    .byte 2
    .word 0x0999
    .long 0x00100000, 0x00100000
    .word 0
    .byte 2, 0
    .long 0, 0, 0
    .org 0x122
    jmp user
    .org 0x128
    jmp player_start
    .org 0x12e
    jmp demo_end
    .org 0x134
    jmp demo_end
    .org 0x13a
    .word 0
    .org 0x200
user:
    tst.b 0x10FDAE
    bne.s game
    move.b #0xA5,0x100000
    jmp 0xC00444
game:
    move.b #0x5A,0x100001
    move.w #0x0F00,0x400022             | palette 1 colour 1: red
    move.w #0x7FFF,0x400044             | palette 2 colour 2: white
    move.w #0x0000,0x400046             | palette 2 colour 3: every bit clear, a step above black
    move.w #0x8000,0x401FFE             | backdrop: black
    move.w #0x7000+5*32+5,0x3C0000      | fix map, column 5, row 5 (the third row showing)
    move.w #0x1041,0x3C0002             | tile $41 in palette 1
    move.w #0x7000+6*32+5,0x3C0000
    move.w #0x2042,0x3C0002             | tile $42 in palette 2
    move.w #1,0x3C0004
    move.w #64,0x3C0000                 | sprite 1's tile map
    move.w #2,0x3C0002
    move.w #0x0200,0x3C0002
    move.w #128,0x3C0000                | sprite 2's
    move.w #2,0x3C0002
    move.w #0x0200,0x3C0002
    move.w #0x8001,0x3C0000
    move.w #0x0FFF,0x3C0002             | sprite 1 full size
    move.w #0x07FF,0x3C0002             | sprite 2 half width
    move.w #0x8201,0x3C0000
    move.w #((496-60)<<7)+1,0x3C0002    | top line 60, one tile high
    move.w #((496-100)<<7)+1,0x3C0002
    move.w #0x8401,0x3C0000
    move.w #100<<7,0x3C0002
    move.w #200<<7,0x3C0002
    lea list,%a0
    jsr 0xC00552
    move.b 0x150000,0x100002
    move.w #0x00B0,0x3C0006             | timer: on, reload when the low word is written and at zero
    move.w #0,0x3C0008
    move.w #384*64-1,0x3C000A           | every 64 lines
    move.b #0x80,0x10FD80
    move.w #0x2000,%sr
loop:
    move.b 0x320000,0x100003
    move.b 0x10FD96,0x100004
    move.b 0x10FDAC,0x100005
    tst.b 0x100020
    beq.s loop
    jmp 0xC00708                        | not an entry point of the system ROM
vblank_irq:
    move.w #4,0x3C000C
    tst.b 0x10FD80
    bmi.s 1f
    jmp 0xC00438
1:  movem.l %d0-%d7/%a0-%a6,-(%sp)
    jsr 0xC0044A
    addq.w #1,0x100008
    cmpi.w #20,0x100008                 | once the Z80 has had time to enable its NMI
    bne.s 2f
    move.b #7,0x320000
2:
    movem.l (%sp)+,%d0-%d7/%a0-%a6
    rte
timer_irq:
    move.w #2,0x3C000C
    addq.w #1,0x10000A
    rte
player_start:
    move.b #1,0x100006
    move.b #1,0x10FDB6
demo_end:
    rts
list:
    .asciz "EXTRA.PRG;1"
    .byte 0
    .balign 2
    .long 0x150000
    .byte 0
"""
# The Z80 program: a table of YM2610 register writes (an SSG tone at 1000 Hz of the chip's time and one FM
# operator sounding alone at block 4, F-number 617: 261.5 Hz), then it waits for commands on its NMI.
FM_HZ = 617 * 8 * (8e6 / 144) / (1 << 20)
YM = [(0x00, 0x7d), (0x01, 0x00), (0x07, 0x3e), (0x08, 0x0f), (0x22, 0x00), (0x27, 0x00), (0x28, 0x01),
      (0x31, 0x01), (0x35, 0x01), (0x39, 0x01), (0x3d, 0x01), (0x41, 0x00), (0x45, 0x7f), (0x49, 0x7f), (0x4d, 0x7f),
      (0x51, 0x1f), (0x55, 0x1f), (0x59, 0x1f), (0x5d, 0x1f), (0x61, 0x00), (0x65, 0x00), (0x69, 0x00), (0x6d, 0x00),
      (0x71, 0x00), (0x75, 0x00), (0x79, 0x00), (0x7d, 0x00), (0x81, 0x0f), (0x85, 0x0f), (0x89, 0x0f), (0x8d, 0x0f),
      (0xb1, 0x07), (0xb5, 0xc0), (0xa5, 0x22), (0xa1, 0x69), (0x28, 0xf1)]
Z80 = (bytes([0xc3, 0x70, 0x00]).ljust(0x66, b'\0') + bytes([0xdb, 0x00, 0x3c, 0xd3, 0x0c, 0xed, 0x45]).ljust(10, b'\0')          # jp main; NMI: reply = command + 1
       + bytes([0xf3, 0x31, 0xff, 0xff, 0x21, 0x87, 0x00, 0x06, len(YM), 0x7e, 0xd3, 0x04, 0x23, 0x7e, 0xd3, 0x05, 0x23, 0x10, 0xf6, 0xd3, 0x08, 0x18, 0xfe])
       + bytes(v for pair in YM for v in pair))
assert Z80[0x70] == 0xf3 and len(Z80) == 0x87 + 2 * len(YM)
def assemble(tmp):
    pref = os.environ.get('M68K_PREFIX', 'm68k-linux-gnu-'); (tmp / 't.s').write_text(SOURCE)
    for args in (['as', '-m68000', '-o', 't.o', 't.s'], ['ld', '-Ttext=0', '-e', '0', '-o', 't.elf', 't.o'], ['objcopy', '-O', 'binary', 't.elf', 't.bin']):
        subprocess.run([pref + args[0]] + args[1:], cwd=tmp, check=True)
    return (tmp / 't.bin').read_bytes()
def iso(files):
    """An ISO9660 image: volume descriptor at sector 16, the root directory at 18, the files from 20 on."""
    def both(v): return struct.pack('<I', v) + struct.pack('>I', v)
    def rec(name, lba, size, flags=0):
        n = name.encode(); r = bytearray(33 + len(n) + ((33 + len(n)) & 1)); r[0] = len(r); r[2:10] = both(lba); r[10:18] = both(size); r[25] = flags; r[28:32] = b'\1\0\0\1'; r[32] = len(n); r[33:33 + len(n)] = n; return bytes(r)
    lba = 20; d = rec('\0', 18, 2048, 2) + rec('\1', 18, 2048, 2); body = b''
    for name, data in files.items():
        d += rec(name + ';1', lba, len(data)); body += data.ljust((len(data) + 2047) & ~2047, b'\0'); lba += (len(data) + 2047) // 2048
    pvd = bytearray(2048); pvd[0] = 1; pvd[1:6] = b'CD001'; pvd[6] = 1; pvd[8:40] = b' ' * 32; pvd[40:72] = b'NGTEST'.ljust(32); pvd[156:190] = rec('\0', 18, 2048, 2)[:34]
    return bytes(2048 * 16) + bytes(pvd) + b'\xffCD001\1'.ljust(2048, b'\0') + d.ljust(4096, b'\0') + body
def main():
    bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t); prg = assemble(tmp)
        fix = bytearray(0x1000)
        for l in range(4): fix[0x41 * 32 + 16 + l] = 0x11; fix[0x41 * 32 + 24 + l] = 0x11     # tile $41: a 4x4 block of colour 1, top left
        for l in range(8):
            for blk in (0, 8, 16, 24): fix[0x42 * 32 + blk + l] = 0x33                         # tile $42: all colour 3
        spr = bytearray(128 * 4)
        for row in range(32): spr[2 * 128 + row * 4] = 0xff                                    # tile 2: all colour 2 (plane 1 comes first)
        files = {'IPL.TXT': b'TEST.FIX,0,0\r\nTEST.SPR,0,0\r\nTEST.PRG,0,0\r\nTEST.Z80,0,0\r\nTEST.PCM,0,0\r\n\x1a', 'ABS.TXT': b'Abstracted by SNK corporation', 'BIB.TXT': b'Bibliographiced by SNK corporation',
                 'CPY.TXT': b'Copyright by SNK corporation', 'TEST.PRG': prg, 'TEST.FIX': bytes(fix), 'TEST.SPR': bytes(spr), 'TEST.Z80': Z80, 'TEST.PCM': bytes(256), 'EXTRA.PRG': b'\x77\x66\x55\x44'}
        path = tmp / 'ngtest.iso'; path.write_bytes(iso(files)); m = Machine(path); d = m.debug
        check('detected as a Neo Geo CD', int(d[55]) == 6, 'mode %d' % int(d[55]))
        if bad: print('checks failed: %d' % len(bad)); sys.exit(1)
        ram = lambda a: int(d[PRG + a]); word = lambda a: (ram(a) << 8) | ram(a + 1); audio = []
        for f in range(40): m.step(0); audio.append(np.array(m.audio[:, 0], dtype=float))
        check('no stop', int(d[19]) == 0, 'at %06x' % int(d[20])); check('IPL.TXT files loaded', int(d[NG + 21]) == 6 and int(d[NG + 22]) == 0, '%d loaded, %d missing' % (int(d[NG + 21]), int(d[NG + 22])))
        check('USER request 0 then 2', ram(0x100000) == 0xa5 and ram(0x100001) == 0x5a, '%02x %02x' % (ram(0x100000), ram(0x100001)))
        check('BIOSF_LOADFILE', ram(0x100002) == 0x77 and ram(0x150003) == 0x44, '%02x' % ram(0x100002))
        v = m.video[:, :, :3].astype(int); px = lambda x, y: tuple(int(c) for c in v[y, x])
        check('fix tile', px(40, 24) == (246, 4, 4) and px(43, 27) == (246, 4, 4) and px(44, 24) == (0, 0, 0) and px(40, 28) == (0, 0, 0), str([px(40, 24), px(44, 24), px(40, 28)]))
        check('colour with every bit clear', px(48, 24) == (4, 4, 4) and px(55, 31) == (4, 4, 4), str(px(48, 24)))
        check('backdrop', px(300, 200) == (0, 0, 0), str(px(300, 200)))
        check('sprite', px(100, 60) == (255, 255, 255) and px(115, 75) == (255, 255, 255) and px(116, 60) == (0, 0, 0) and px(100, 76) == (0, 0, 0) and px(99, 60) == (0, 0, 0), str([px(100, 60), px(116, 60), px(100, 76)]))
        check('sprite at half width', all(px(200 + i, 100) == (255, 255, 255) for i in range(8)) and px(208, 100) == (0, 0, 0) and px(200, 115) == (255, 255, 255), str([px(200 + i, 100) for i in (0, 7, 8)]))
        v0 = word(0x100008); t0 = word(0x10000a)
        for f in range(16): m.step(0); audio.append(np.array(m.audio[:, 0], dtype=float))
        check('vertical blank once a frame', word(0x100008) - v0 == 16, str(word(0x100008) - v0)); check('timer every 64 lines', word(0x10000a) - t0 == 66, str(word(0x10000a) - t0))
        check('Z80 replied to the command', ram(0x100003) == 8, '%02x' % ram(0x100003))
        x = np.concatenate(audio[8:]); x = x - x.mean(); spec = np.abs(np.fft.rfft(x * np.hanning(len(x))))
        fast = 60 * 264 * 1536 / 24e6; freq = np.arange(len(spec)) * 48000 / len(x)
        def peak(lo, hi): k = np.flatnonzero((freq >= lo) & (freq <= hi)); j = k[np.argmax(spec[k])]; return float(freq[j]), float(spec[j])
        ssg = peak(900, 1100); fm = peak(200, 330); floor = float(np.median(spec[(freq > 400) & (freq < 800)]))
        check('SSG tone', abs(ssg[0] - 1000 * fast) < 2.5 and ssg[1] > 50 * floor, 'peak at %.1f Hz, expected %.1f' % (ssg[0], 1000 * fast))
        check('FM note at this chip\'s clock', abs(fm[0] - FM_HZ * fast) < 2.5 and fm[1] > 50 * floor, 'peak at %.1f Hz, expected %.1f; %.0f times the floor' % (fm[0], FM_HZ * fast, fm[1] / max(floor, 1e-9)))
        for f in range(3): m.step(0x48)
        check('pad through SYSTEM_IO', ram(0x100004) == 0x18 and ram(0x100005) == 0 and ram(0x100006) == 0, '%02x %02x' % (ram(0x100004), ram(0x100005)))
        for f in range(3): m.step(0x80)
        check('Start and PLAYER_START', ram(0x100005) == 1 and ram(0x100006) == 1, '%02x %02x' % (ram(0x100005), ram(0x100006)))
        check('nothing unknown asked of the system ROM so far', int(d[NG + 15]) == 0 and int(d[19]) == 0)
        d[PRG + 0x100020] = 1
        try:
            for f in range(2): m.step(0)
        except RuntimeError: pass                      # the host wrapper reports a stopped machine this way
        check('an unknown entry stops the machine and is named', int(d[19]) != 0 and int(d[20]) == 0xc00708 and int(d[NG + 16]) == 0xc00708, 'stop %x at %06x' % (int(d[19]), int(d[20])))
    print('checks failed: %d' % len(bad)); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
