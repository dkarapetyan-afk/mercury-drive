"""Super NES cartridge layouts against snes9x.

A cartridge's ROM is seen by the processor in one of two ways, and the header says which: 32 KB a
bank in the upper half of every bank (LoROM, header at $7FC0), or 64 KB a bank with banks $00-$3F
showing its upper half (HiROM, header at $FFC0); the save RAM is in banks $70-$7D in the one and at
$6000-$7FFF of banks $20-$3F in the other. A ROM whose size is not a power of two repeats its last
part. Cartridges generated here (assembled with ca65) read marker bytes placed all over a 1.5 MB ROM
through every window, write and read back the save RAM through its mirrors, and leave what they got
in work RAM, which must be the same on the core and on snes9x, and the same as the markers say:

  HiROM, a full header;
  the same with its header blanked (an unlicensed cartridge): the host says by the file's name that
    it is a Super NES cartridge, and the layout is told from the reset vector;
  LoROM, a full header.

Also checked: a Genesis cartridge that carries bytes passing for a valid HiROM header is still a
Genesis cartridge.

Needs ca65 and ld65 (the cc65 package; CA65 and LD65 name them otherwise).
Usage: python3 tests/verify_snes_cart.py --reference /path/to/snes9x_libretro.so [-v]
"""
import argparse, ctypes as C, os, struct, subprocess, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
WRAM = 0x230000; OUT = 0x0100; SIZE = 0x180000
MARKS = {0x012345: 0x5a, 0x01a345: 0xc3, 0x0fbeef: 0x99, 0x10abcd: 0xa5, 0x14f00d: 0x3c, 0x17ffee: 0x66, 0x00c0de: 0x2d, 0x07e001: 0x81}
# (name, the address read, the ROM offset it should show) for each layout
HI_READS = [('bank $C1', 0xc12345, 0x012345), ('bank $41', 0x412345, 0x012345), ('bank $01, upper half', 0x01a345, 0x01a345), ('bank $81, upper half', 0x81a345, 0x01a345),
            ('bank $CF', 0xcfbeef, 0x0fbeef), ('bank $D0', 0xd0abcd, 0x10abcd), ('bank $D4', 0xd4f00d, 0x14f00d), ('bank $D7', 0xd7ffee, 0x17ffee),
            ('past the end: the last half megabyte again', 0xd8abcd, 0x10abcd), ('and again in bank $5C', 0x5cf00d, 0x14f00d), ('bank $00, upper half', 0x00c0de, 0x00c0de)]
LO_READS = [('bank $00', 0x00c0de, 0x0040de), ('bank $80', 0x80c0de, 0x0040de), ('bank $02', 0x02a345, 0x012345), ('bank $03', 0x03a345, 0x01a345), ('bank $1F', 0x1fbeef, 0x0fbeef),
            ('bank $21', 0x21abcd, 0x10abcd), ('bank $A9', 0xa9f00d, 0x14f00d), ('bank $2F', 0x2fffee, 0x17ffee), ('past the end', 0x31abcd, 0x10abcd), ('bank $0F', 0x0fe001, 0x07e001),
            ('bank $40, lower half as ROM', 0x400000 + 0x45de, None)]
SOURCE = """
.p816
.smart -
.a8
.i16
.segment "CODE"
reset:
    sei
    clc
    xce
    rep #$18
    sep #$20
    ldx #$1fff
    txs
    lda #$80
    sta $2100
    ldx #0
%(reads)s
%(sram)s
    lda #$a7                ; the program got to its end
    sta $7e0100+63
    stz $2121
    lda #$e0
    sta $2122
    lda #$03
    sta $2122
    lda #$0f
    sta $2100
forever:
    bra forever
"""
def source(reads, hi):
    r = ''.join('    lda f:$%06x\n    sta f:$7e%04x\n' % (addr, OUT + k) for k, (_, addr, _) in enumerate(reads))
    if hi: w = [(0x306000, 0x77), (0x317fff, 0x88), (0x206001, 0x11)]; back = [0x306000, 0x317fff, 0xb06000, 0x206001, 0x3f7fff, 0x226001]
    else: w = [(0x700000, 0x77), (0x701fff, 0x88), (0x710001, 0x11)]; back = [0x700000, 0x701fff, 0xf00000, 0x702001, 0x7d1fff, 0x702000]
    s = ''.join('    lda #$%02x\n    sta f:$%06x\n' % (v, a) for a, v in w)
    s += ''.join('    lda f:$%06x\n    sta f:$7e%04x\n' % (a, OUT + 32 + k) for k, a in enumerate(back))
    return SOURCE % dict(reads=r, sram=s)
def build(tmp, hi, header=True):
    name = 'hi' if hi else 'lo'
    (tmp / (name + '.s')).write_text(source(HI_READS if hi else LO_READS, hi))
    (tmp / (name + '.cfg')).write_text('MEMORY { ROM: start=$8000, size=$7000; }\nSEGMENTS { CODE: load=ROM, start=$8000; }\n')
    subprocess.run([os.environ.get('CA65', 'ca65'), '--cpu', '65816', '-o', name + '.o', name + '.s'], cwd=tmp, check=True)
    subprocess.run([os.environ.get('LD65', 'ld65'), '-C', name + '.cfg', '-o', name + '.bin', name + '.o'], cwd=tmp, check=True)
    code = (tmp / (name + '.bin')).read_bytes(); rom = bytearray(SIZE)
    for k in range(0, SIZE, 0x1000): rom[k + 7] = (k >> 12) & 255                  # every 4 KB differs, so a wrong window shows
    for off, v in MARKS.items(): rom[off] = v
    if not hi: rom[0x0040de] = MARKS[0x00c0de]                                      # (bank $00 of a LoROM cartridge is the ROM's first 32 KB)
    at = 0x8000 if hi else 0x0000                                                   # where bank $00's $8000 comes from
    rom[at:at + len(code)] = code
    h = 0xffc0 if hi else 0x7fc0
    rom[h:h + 21] = b'CARTRIDGE LAYOUT TEST'; rom[h + 0x15] = 0x21 if hi else 0x20; rom[h + 0x16] = 0x02; rom[h + 0x17] = 0x0b; rom[h + 0x18] = 0x03
    struct.pack_into('<H', rom, h + 0x3c, 0x8000)                                   # the reset vector
    if header:
        rom[h + 0x1c:h + 0x20] = b'\xff\xff\0\0'; chk = (sum(rom) + sum(rom[0x100000:])) & 0xffff      # the checksum counts the repeated part twice
        struct.pack_into('<HH', rom, h + 0x1c, chk ^ 0xffff, chk)
    else:
        rom[h:h + 0x20] = bytes(0x20)
    return bytes(rom)
def run_both(path, lib, frames=12):
    ref = Reference(lib, path)
    for f in range(frames): ref.step(0)
    want = np.frombuffer(C.string_at(ref.memory, 0x200), dtype=np.uint8).copy(); ref.close()
    m = Machine(path)
    for f in range(frames): m.step(0)
    got = np.array([int(m.debug[WRAM + i]) for i in range(0x200)], dtype=np.uint8); mode = int(m.debug[55]); m.close()
    return mode, got, want
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', required=True); ap.add_argument('-v', action='store_true'); a = ap.parse_args()
    bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
        elif a.v: print('ok   %s %s' % (what, detail))
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t)
        for hi, header, label in ((True, True, 'HiROM'), (True, False, 'HiROM without a header'), (False, True, 'LoROM')):
            path = tmp / ('%s%d.sfc' % ('hi' if hi else 'lo', header)); rom = build(tmp, hi, header); path.write_bytes(rom)
            mode, got, want = run_both(path, a.reference); reads = HI_READS if hi else LO_READS
            check(label + ': taken for a Super NES cartridge and run to the end', mode == 7 and got[OUT + 63] == 0xa7 and want[OUT + 63] == 0xa7, 'mode %d, end marks %02x and %02x' % (mode, got[OUT + 63], want[OUT + 63]))
            for k, (name, addr, off) in enumerate(reads):
                expect = rom[off] if off is not None else None
                check('%s: %s ($%06X)' % (label, name, addr), got[OUT + k] == want[OUT + k] and (expect is None or got[OUT + k] == expect),
                      'read %02x, reference %02x%s' % (got[OUT + k], want[OUT + k], '' if expect is None else ', the ROM has %02x there' % expect))
            sram = [int(x) for x in got[OUT + 32:OUT + 38]]; rs = [int(x) for x in want[OUT + 32:OUT + 38]]
            check(label + (': save RAM written and read back through its mirrors' if header else ': no save RAM without a header to give its size'), sram == rs and (not header or sram[:4] == [0x77, 0x88, 0x77, 0x11]), 'read %s, reference %s' % (sram, rs))
        # a Genesis cartridge with a plausible HiROM header in it stays a Genesis cartridge
        gen = bytearray((ROOT / 'roms' / 'apex.bin').read_bytes()).ljust(0x10000, b'\xff'); h = 0xffc0
        gen[h + 0x15] = 0x21; gen[h + 0x1c:h + 0x20] = struct.pack('<HH', 0x1234 ^ 0xffff, 0x1234); gen[h + 0x3c:h + 0x3e] = b'\x00\x80'
        p = tmp / 'both.bin'; p.write_bytes(bytes(gen)); m = Machine(p); m.step(0)
        check('a Genesis cartridge with HiROM-like bytes is still a Genesis cartridge', int(m.debug[55]) == 0, 'mode %d' % int(m.debug[55])); m.close()
    print('Super NES cartridge layouts: %s' % ('all checks passed' if not bad else '%d FAILED' % len(bad)))
    sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
