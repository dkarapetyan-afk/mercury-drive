"""Test of the Neo Geo cartridge machine on cartridges generated here.

A cartridge is a set of ROM chips; tools/machine.py turns an archive of them into one image for the
core. This test writes such archives (a small 68000 program, a Z80 program, characters, sprite tiles
and one ADPCM sample, all made here) for four boards and asks the core to run each. Checked:

  loading: the set is taken for a Neo Geo cartridge whether the program is stored in the 68000's
    byte order or with each pair swapped, and whether it is one file or two;
  the start-up sequence: USER is asked to initialise (0), to show its own start-up animation (1,
    because the header says the game has one) and to run (2); during request 1 the byte at $10FE8C,
    which the commercial games set and wait on, is cleared by the system ROM's vertical-blank routine
    (inferred from those games, not documented);
  the machine: work RAM repeating every 64 KB, the vertical blank on level 1 and the pixel timer on
    level 2 (the reverse of the CD console), the status port of a home console with no memory card;
  the picture: a character from the character ROM, a sprite from the sprite ROMs;
  the plain board: the megabyte at $200000 shows the bank written at $2FFFF0;
  the boards without a character ROM (number $0256 here): characters come from the end of the
    sprite ROMs, in that end's own byte order, and a row of the text layer takes the set the list in
    video RAM names; with that end empty the character file is used instead;
  the PVC board ($0268): a colour written at $2FFFE0 comes back in parts, parts come back joined,
    and the window at $200000 starts at the address written at $2FFFF0-$2FFFF3 (the layout of a
    program file laid out as the chip addresses it), which reads back with its fixed bits;
  the Metal Slug X board ($0250): the table in the program ROM a bit at a time, counted or chosen;
  the Z80: runs from the cartridge, answers a command through its NMI, and two of its four banked
    windows show the parts of a 128 KB program ROM that port reads select;
  ADPCM-B: a tone encoded here plays at the pitch its rate register gives (two rates), at the level
    the decoding rule gives, cleanly; repeating, the end flag still goes up at each end; a sample
    played once stops at its end with the flag up; stopping one that plays raises the flag; the flag
    register clears it. The expected level comes from this file's own statement of the decoding rule
    (as documented for the YM2610), so this checks the core against the rule, not against a chip.

Not covered: a set with a damaged member (the loader's tolerance of one), the other board types
(the second kind of text-layer banking, program ROM scrambling: the archives must be unscrambled),
ADPCM-A, and any commercial cartridge.
Needs the m68k assembler (M68K_PREFIX, default m68k-linux-gnu-). Usage: python3 tests/verify_ngcart.py [-v]
(-v prints what every check measured, not only the failures.)
"""
import math, os, subprocess, sys, tempfile, zipfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
from machine import Machine
PRG = 0x230000; NG = 0x5c0000; Z80RAM = 0x590000; ADB = NG + 0x6c0
SOURCE = r"""
    .org 0
    .long 0x0010F300, 0x00C00402
    .fill 23, 4, 0x00C00426
    .long vblank_irq, timer_irq, 0x00C00426
    .org 0x100
    .ascii "NEO-GEO"
    .byte 0
    .word 0x0999
    .long 0x00100000, 0x00100000
    .word 0
    .byte 1, 0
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
    move.b 0x10FDAE,%d0
    beq.s init
    cmpi.b #1,%d0
    beq.s eye
    bra.s game
init:
    move.b #0xA5,0x100000
    jmp 0xC00444
eye:
    move.b #1,0x10FE8C
    move.w #0x2000,%sr
1:  tst.b 0x10FE8C
    bne.s 1b
    move.b #0xA7,0x100007
    jmp 0xC00444
game:
    move.b #0x5A,0x100001
    move.w #0x0F00,0x400022             | palette 1 colour 1: red
    move.w #0x7FFF,0x400044             | palette 2 colour 2: white
    move.w #0x8000,0x401FFE             | backdrop: black
    move.w #0x7000+5*32+5,0x3C0000      | text layer, column 5, row 5 (the fourth row showing)
    move.w #0x1041,0x3C0002
    move.w #0x7000+5*32+9,0x3C0000      | and row 9 (the eighth)
    move.w #0x1041,0x3C0002
    move.w #0x750E,0x3C0000             | the list of character sets: set 2 from the eighth row showing,
    move.w #0x0200,0x3C0002
    move.w #0x758E,0x3C0000
    move.w #0xFF02,0x3C0002
    move.w #0x7510,0x3C0000             | set 0 again two rows on
    move.w #0x0200,0x3C0002
    move.w #0x7590,0x3C0000
    move.w #0xFF00,0x3C0002
    move.w #1,0x3C0004
    move.w #64,0x3C0000                 | sprite 1's tile map
    move.w #2,0x3C0002
    move.w #0x0200,0x3C0002
    move.w #0x8001,0x3C0000
    move.w #0x0FFF,0x3C0002
    move.w #0x8201,0x3C0000
    move.w #((496-60)<<7)+1,0x3C0002    | top line 60, one tile high
    move.w #0x8401,0x3C0000
    move.w #100<<7,0x3C0002
    move.b #0x3C,0x100010               | work RAM is 64 KB, seen again every 64 KB
    move.b 0x1F0010,0x100011
    move.w #0,0x2FFFF0                  | plain board: bank 0, bank 1
    move.b 0x200000,0x100012
    move.w #1,0x2FFFF0
    move.b 0x200000,0x100013
    move.w #0x7ABC,0x2FFFE0             | PVC: a colour in, its parts out,
    move.w 0x2FFFE2,0x100040
    move.w 0x2FFFE4,0x100042
    move.w 0x2FFFE2,0x2FFFE8            | the parts in, the colour out,
    move.w 0x2FFFE4,0x2FFFEA
    move.w 0x2FFFEC,0x100044
    move.w #0x1000,0x2FFFF0             | and the window at address $180010
    move.w #0x1800,0x2FFFF2
    move.w 0x200000,0x100046
    move.w 0x2FFFF0,0x100048
    move.w 0x2FFFF2,0x10004E
    move.w #0,0x2FFFEA                  | Metal Slug X board: counter and command cleared,
    move.w #1,0x2FFFE2                  | command 1: the table a bit at a time
    moveq #0,%d1
    moveq #15,%d2
3:  move.w 0x2FFFE4,%d0
    andi.w #1,%d0
    add.w %d1,%d1
    or.w %d0,%d1
    dbra %d2,3b
    move.w %d1,0x10004A
    move.w #0,0x2FFFEA
    move.w #0x0FFF,0x2FFFE2             | command $FFF: the bit whose number, plus one, is in RAM
    move.w #11,0x10F00A
    move.b 0x2FFFE5,0x10004C
    move.w #13,0x10F00A
    move.b 0x2FFFE5,0x10004D
    move.w #0x00B0,0x3C0006             | timer: on, reload when the low word is written and at zero
    move.w #0,0x3C0008
    move.w #384*64-1,0x3C000A           | every 64 lines
    move.b 0x380000,0x100014
    move.b #0x80,0x10FD80
    move.w #0x2000,%sr
loop:
    move.b 0x320000,0x100003
    bra.s loop
vblank_irq:
    move.w #4,0x3C000C
    tst.b 0x10FD80
    bmi.s 1f
    jmp 0xC00438
1:  movem.l %d0-%d7/%a0-%a6,-(%sp)
    jsr 0xC0044A
    addq.w #1,0x100008
    move.b 0x100030,%d0                 | a sound command left here by the test
    beq.s 2f
    move.b %d0,0x320000
    clr.b 0x100030
2:  movem.l (%sp)+,%d0-%d7/%a0-%a6
    rte
timer_irq:
    move.w #2,0x3C000C
    addq.w #1,0x10000A
    rte
player_start:
    move.b #1,0x10FDB6
demo_end:
    rts
"""
SCALE = (57, 57, 57, 57, 77, 102, 128, 153)
def adb_step(acc, step, nib):
    """The decoding rule: the level moves by an odd multiple of an eighth of the step size and stays within 16 bits; the step size is scaled and stays within 127..24576."""
    delta = (2 * (nib & 7) + 1) * step // 8
    return max(-32768, min(32767, acc - delta if nib & 8 else acc + delta)), max(127, min(24576, step * SCALE[nib & 7] // 64))
def adb_encode(target):
    acc, step, nibs = 0, 127, []
    for t in target:
        best = min(range(16), key=lambda n: abs(adb_step(acc, step, n)[0] - t)); nibs.append(best); acc, step = adb_step(acc, step, best)
    return bytes((nibs[i] << 4) | nibs[i + 1] for i in range(0, len(nibs), 2))
def adb_decode(data, drop=3):
    acc, step, out = 0, 127, []
    for n in [x for b in data for x in (b >> 4, b & 15)][:len(data) * 2 - drop]: acc, step = adb_step(acc, step, n); out.append(acc)
    return np.array(out, dtype=float)
UNITS = 16; PERIOD = 32; RATE = 0x4000
SAMPLE = adb_encode([round(12000 * math.sin(2 * math.pi * k / PERIOD)) for k in range(UNITS * 512)])
def play(last): return [(0x1c, 0x00), (0x10, 0x01), (0x11, 0xc0), (0x12, 0x01), (0x13, 0x00), (0x14, UNITS), (0x15, 0x00), (0x19, RATE & 255), (0x1a, RATE >> 8), (0x1b, 0xff), (0x10, last)]
LISTS = {1: play(0x90), 2: play(0x80), 3: [(0x1c, 0x80), (0x1c, 0x00)], 4: [(0x10, 0x01)], 5: [(0x19, 0x00), (0x1a, RATE >> 9)]}
def z80_program():
    """Sets two banked windows and keeps what it finds there; then for every command taken by its NMI writes that command's list of register values to the YM2610, and keeps copying the chip's end flags to RAM."""
    rom = bytearray(0x20000); rom[0:3] = bytes([0xc3, 0x80, 0x00])
    rom[0x66:0x72] = bytes([0xf5, 0xdb, 0x00, 0x32, 0x00, 0xf8, 0x3c, 0xd3, 0x0c, 0xf1, 0xed, 0x45])        # push af; in a,(0); ld ($f800),a; inc a; out ($0c),a; pop af; retn
    c = bytearray([0xf3, 0x31, 0xff, 0xff, 0x3e, 0x05, 0xdb, 0x0b, 0x3a, 0x00, 0x80, 0x32, 0x01, 0xf8,      # di; ld sp; window at $8000 = 16 KB bank 5; keep its first byte
                   0x3e, 0x23, 0xdb, 0x08, 0x3a, 0x00, 0xf0, 0x32, 0x02, 0xf8,                              # window at $F000 = 2 KB bank $23; keep its first byte
                   0xaf, 0x32, 0x00, 0xf8, 0xd3, 0x08])                                                     # no command yet; NMI on
    loop = len(c); c += bytes([0x3a, 0x00, 0xf8, 0xb7, 0x28, 0x00]); jz = len(c) - 1                        # ld a,($f800); or a; jr z,status
    c += bytes([0x6f, 0xaf, 0x32, 0x00, 0xf8, 0x67, 0x29, 0x29, 0x29, 0x29, 0x29, 0x29, 0x24, 0x46, 0x23])  # hl = $100 + command * 64; b = count
    c += bytes([0x7e, 0xd3, 0x04, 0x23, 0x7e, 0xd3, 0x05, 0x23, 0x10, 0xf6])                                # register, value, next
    c[jz] = len(c) - (jz + 1)
    c += bytes([0xdb, 0x06, 0x32, 0x03, 0xf8, 0x18, 0x00]); c[-1] = (loop - len(c)) & 0xff                   # in a,(6); ld ($f803),a; jr loop
    rom[0x80:0x80 + len(c)] = c
    for cmd, pairs in LISTS.items(): rom[0x100 + cmd * 64:0x100 + cmd * 64 + 1 + 2 * len(pairs)] = bytes([len(pairs)]) + bytes(v for pair in pairs for v in pair)
    rom[5 * 0x4000] = 0x9d; rom[0x23 * 0x800] = 0x6e
    return bytes(rom)
def assemble(tmp):
    pref = os.environ.get('M68K_PREFIX', 'm68k-linux-gnu-'); (tmp / 't.s').write_text(SOURCE)
    for args in (['as', '-m68000', '-o', 't.o', 't.s'], ['ld', '-Ttext=0', '-e', '0', '-o', 't.elf', 't.o'], ['objcopy', '-O', 'binary', 't.elf', 't.bin']):
        subprocess.run([pref + args[0]] + args[1:], cwd=tmp, check=True)
    return (tmp / 't.bin').read_bytes()
def characters(shape):
    """A set of text-layer characters with character $41 a 4x4 block at the top left ('block'), all filled ('full') or empty, in colour 1."""
    s = bytearray(0x20000)
    if shape == 'block':
        for l in range(4): s[0x41 * 32 + 16 + l] = 0x11; s[0x41 * 32 + 24 + l] = 0x11
    elif shape == 'full': s[0x41 * 32:0x42 * 32] = b'\x11' * 32
    return bytes(s)
def cartridge(tmp, name, prg, ngh, swap, split, char_file, tail_sets):
    """Write the archive for one board. `tail_sets`: None, or the four character sets to store at the end of the sprite ROMs."""
    p = bytearray(prg.ljust(0x100000, b'\xff') + bytes([0xb0]).ljust(0x100000, b'\xff') + bytes([0xb1]).ljust(0x100000, b'\xff'))
    p[0x108:0x10a] = ngh.to_bytes(2, 'big'); p[0x180010:0x180012] = b'\xc0\xde'; p[0xdedd2:0xdedd4] = b'\xa6\x35'
    if swap: p[0::2], p[1::2] = p[1::2], p[0::2]
    c1 = bytearray(0x80000); c2 = bytearray(0x80000)
    for row in range(32): c1[2 * 64 + row * 2 + 1] = 0xff                 # sprite tile 2: every pixel colour 2 (the second plane is the odd byte of the first chip)
    if tail_sets:
        want = np.frombuffer(b''.join(tail_sets), dtype=np.uint8); i = np.arange(0x80000)
        mixed = np.zeros(0x80000, dtype=np.uint8); mixed[(i & ~0x1f) + ((i & 7) << 2) + ((~i & 8) >> 2) + ((i & 0x10) >> 4)] = want
        c1[-0x40000:] = mixed[0::2].tobytes(); c2[-0x40000:] = mixed[1::2].tobytes()
    v = (bytes(256) + SAMPLE).ljust(0x4000, b'\x80')
    chips = {'t_s1.rom': char_file, 't_m1.rom': z80_program(), 't_v1.rom': v, 't_c1.rom': bytes(c1), 't_c2.rom': bytes(c2)}
    if split: chips['t_p1.rom'] = bytes(p[:0x100000]); chips['t_p2.rom'] = bytes(p[0x100000:])
    else: chips['t_p1.rom'] = bytes(p)
    path = tmp / (name + '.zip')
    with zipfile.ZipFile(path, 'w', zipfile.ZIP_DEFLATED) as z:
        for k, data in chips.items(): z.writestr(k, data)
    return path
def main():
    bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
        elif '-v' in sys.argv: print('ok   %s %s' % (what, detail))
    red, black, white = (246, 4, 4), (0, 0, 0), (255, 255, 255)
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t); prg = assemble(tmp)
        def boot(name, ngh, swap, split, char_file, tail_sets):
            m = Machine(cartridge(tmp, name, prg, ngh, swap, split, char_file, tail_sets)); d = m.debug
            check(name + ': taken for a Neo Geo cartridge', int(d[55]) == 6 and int(d[NG + 44]) == 1, 'mode %d cartridge %d' % (int(d[55]), int(d[NG + 44])))
            for f in range(40): m.step(0)
            check(name + ': no stop', int(d[19]) == 0, 'stop %x at %06x' % (int(d[19]), int(d[20])))
            v = m.video[:, :, :3].astype(int)
            return m, d, (lambda a: int(d[PRG + a])), (lambda x, y: tuple(int(c) for c in v[y, x]))
        # ---- the plain board, program in two files with its byte pairs swapped ----
        m, d, ram, px = boot('plain', 0x0999, True, True, characters('block'), None); word = lambda a: (ram(a) << 8) | ram(a + 1)
        check('USER requests 0, 1, 2', ram(0x100000) == 0xa5 and ram(0x100007) == 0xa7 and ram(0x100001) == 0x5a, '%02x %02x %02x' % (ram(0x100000), ram(0x100007), ram(0x100001)))
        check('work RAM repeats every 64 KB', ram(0x100011) == 0x3c, '%02x' % ram(0x100011))
        check('plain board: the window shows the bank written', ram(0x100012) == 0xb0 and ram(0x100013) == 0xb1, '%02x %02x' % (ram(0x100012), ram(0x100013)))
        check('status port of a home console with no memory card', ram(0x100014) == 0x3f, '%02x' % ram(0x100014))
        check('character from the character ROM', px(40, 24) == red and px(43, 27) == red and px(44, 24) == black and px(40, 28) == black and px(40, 56) == red and px(44, 56) == black, str([px(40, 24), px(44, 24), px(40, 56), px(44, 56)]))
        check('sprite from the sprite ROMs', px(100, 60) == white and px(115, 75) == white and px(116, 60) == black and px(100, 76) == black, str([px(100, 60), px(116, 60), px(100, 76)]))
        check('backdrop', px(300, 200) == black, str(px(300, 200)))
        v0 = word(0x100008); t0 = word(0x10000a)
        for f in range(16): m.step(0)
        check('vertical blank once a frame, on level 1', word(0x100008) - v0 == 16, str(word(0x100008) - v0)); check('timer every 64 lines, on level 2', word(0x10000a) - t0 == 66, str(word(0x10000a) - t0))
        z = lambda a: int(d[Z80RAM + a])
        check('Z80 windows show the banks chosen', z(0xf801) == 0x9d and z(0xf802) == 0x6e, '%02x %02x' % (z(0xf801), z(0xf802)))
        fast = 60 * 264 * 1536 / 24e6; chip_hz = 8e6 / 144
        def run(frames):
            out = []
            for f in range(frames): m.step(0); out.append(np.array(m.audio[:, 0], dtype=float))
            return np.concatenate(out)
        def command(c): d[PRG + 0x100030] = c
        def tone(x):
            x = x - x.mean(); spec = np.abs(np.fft.rfft(x * np.hanning(len(x)))) ** 2; freq = np.arange(len(spec)) * 48000 / len(x); k = int(np.argmax(spec[2:])) + 2
            near = spec[(freq > freq[k] - 20) & (freq < freq[k] + 20)].sum() / spec[2:].sum(); return float(freq[k]), float(near), float(np.sqrt((x ** 2).mean()))
        command(1); run(4)
        check('Z80 answered the command through its NMI', ram(0x100003) == 2, '%02x' % ram(0x100003))
        hz, near, rms = tone(run(45)); want_hz = chip_hz * RATE / 65536 / PERIOD * fast
        want_rms = float(np.sqrt((adb_decode(SAMPLE) ** 2).mean())) * 255 / 512
        check('ADPCM-B pitch from its rate', abs(hz - want_hz) < 2.5, 'peak at %.1f Hz, expected %.1f' % (hz, want_hz))
        check('ADPCM-B tone is clean', near > 0.97, '%.3f of the energy within 20 Hz of the peak' % near)
        check('ADPCM-B level', abs(rms / want_rms - 1) < 0.03, 'rms %.0f, expected %.0f' % (rms, want_rms))
        check('repeating: still playing, and the end flag went up at the end', int(d[ADB]) == 1 and (z(0xf803) & 0x80) != 0, 'playing %d flags %02x' % (int(d[ADB]), z(0xf803)))
        command(5); run(4); hz2, near2, rms2 = tone(run(45))
        check('ADPCM-B pitch at half the rate', abs(hz2 - want_hz / 2) < 2.5 and near2 > 0.97, 'peak at %.1f Hz, expected %.1f; %.3f near it' % (hz2, want_hz / 2, near2))
        command(3); run(4); seen = z(0xf803)                          # the flag register clears the end flag (the loop is 1.2 s long at this rate, so it stays down for now)
        check('the flag register clears the end flag', (seen & 0x80) == 0, '%02x' % seen)
        command(4); run(4)
        check('stopping a playing sample raises the end flag', int(d[ADB]) == 0 and (z(0xf803) & 0x80) != 0, 'playing %d flags %02x' % (int(d[ADB]), z(0xf803)))
        command(2); run(20); mid = (int(d[ADB]), z(0xf803)); run(30); end = (int(d[ADB]), z(0xf803)); run(40); quiet = float(np.sqrt((run(10) ** 2).mean()))
        check('played once: flag down while it plays', mid[0] == 1 and (mid[1] & 0x80) == 0, 'playing %d flags %02x' % mid)
        check('played once: stops at its end with the flag up', end[0] == 0 and (end[1] & 0x80) != 0, 'playing %d flags %02x' % end)
        check('silent after the end', quiet < 0.02 * want_rms, 'rms %.1f' % quiet)
        check('nothing unknown asked of the system ROM', int(d[NG + 15]) == 0 and int(d[19]) == 0)
        # ---- a board without a character ROM: the characters are at the end of the sprite ROMs, four sets ----
        m, d, ram, px = boot('tail', 0x0256, False, True, characters('none'), [characters('none'), characters('full'), characters('none'), characters('block')])
        check('characters from the end of the sprite ROMs', px(40, 24) == red and px(43, 27) == red and px(44, 24) == black and px(40, 28) == black, str([px(40, 24), px(44, 24), px(40, 28)]))
        check('a row takes the set the list names', px(40, 56) == red and px(44, 56) == red and px(47, 63) == red, str([px(40, 56), px(44, 56), px(47, 63)]))
        check('sprites still come from the start of the sprite ROMs', px(100, 60) == white, str(px(100, 60)))
        m, d, ram, px = boot('tail emptied', 0x0256, False, True, characters('block'), None)
        check('with that end empty the character file is used', px(40, 24) == red and px(44, 24) == black and px(40, 56) == red and px(44, 56) == black, str([px(40, 24), px(44, 24), px(40, 56), px(44, 56)]))
        # ---- the PVC board, program in one file as the chip addresses it ----
        m, d, ram, px = boot('PVC', 0x0268, True, False, characters('block'), None); word = lambda a: (ram(a) << 8) | ram(a + 1)
        check('PVC: a colour comes back in its parts', word(0x100040) == 0x1719 and word(0x100042) == 0x0015, '%04x %04x' % (word(0x100040), word(0x100042)))
        check('PVC: the parts come back joined', word(0x100044) == 0x7abc, '%04x' % word(0x100044))
        check('PVC: the window starts at the address written', word(0x100046) == 0xc0de, '%04x' % word(0x100046))
        check('PVC: the address registers read back with their fixed bits', word(0x100048) == 0x10a0 and word(0x10004e) == 0x1800, '%04x %04x' % (word(0x100048), word(0x10004e)))
        check('PVC: no read went past the end of the program', int(d[NG + 67]) == 0, str(int(d[NG + 67])))
        # ---- the Metal Slug X board ----
        m, d, ram, px = boot('counter', 0x0250, False, True, characters('block'), None); word = lambda a: (ram(a) << 8) | ram(a + 1)
        check('Metal Slug X board: the table a bit at a time', word(0x10004a) == 0xa635, '%04x' % word(0x10004a))
        check('Metal Slug X board: a bit chosen by number', ram(0x10004c) == 1 and ram(0x10004d) == 0, '%02x %02x' % (ram(0x10004c), ram(0x10004d)))
    print('checks failed: %d' % len(bad)); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
