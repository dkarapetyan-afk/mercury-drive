"""Differential test of the Game Boy Advance BIOS calls the core carries out itself, against mGBA.

Neither side runs Nintendo's BIOS: the core has its own replacement and so has mGBA, so this compares
two independent replacements, each written from the documentation. Where they agree the call is very
likely right; it is not a comparison with a console. A cartridge assembled here makes each call with
a set of arguments and stores what comes back in work RAM, and the work RAM of the two is compared:

  Div and DivArm (signs, zero dividend, the largest numbers), Sqrt, ArcTan and ArcTan2 (all four
  quadrants and the axes), CpuSet and CpuFastSet (copying and filling, 16 and 32 bits, counts that
  are rounded up), LZ77, run-length and Huffman (4 and 8 bit) decompression of data compressed by
  this file, BitUnPack (three width pairs, with and without the offset applied to zeros), the 8 and
  16-bit difference filters, RegisterRamReset of the palette, and the BIOS checksum;
  BgAffineSet and ObjAffineSet, compared with leeway: the core works them out with the BIOS's own
  kind of arithmetic (a table of sines in whole numbers, results shifted down), mGBA in floating
  point, so parameters may differ by one in the last place and the layer's corner by a fraction of
  a pixel.

Needs mGBA's libretro core (--reference, or MGBA_SO) and the ARM assembler (ARM_PREFIX, default
arm-none-eabi-). Usage: python3 tests/verify_gba_bios.py --reference /path/to/mgba_libretro.so [-v]
"""
import argparse, ctypes as C, heapq, os, random, struct, subprocess, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
from verify_gba_cpu import HEADER
EW = 0x230000
def lz77(data):
    out = bytearray(struct.pack('<I', 0x10 | (len(data) << 8))); i = 0
    while i < len(data):
        flags = 0; chunk = bytearray()
        for bit in range(8):
            if i >= len(data): break
            best, where = 0, 0
            for back in range(2, min(i, 4096) + 1):          # a distance of 1 is left out: the video-RAM form of the call cannot use it
                n = 0
                while n < 18 and i + n < len(data) and data[i + n - back] == data[i + n]: n += 1
                if n > best: best, where = n, back
            if best >= 3: flags |= 0x80 >> bit; chunk += bytes([((best - 3) << 4) | ((where - 1) >> 8), (where - 1) & 255]); i += best
            else: chunk.append(data[i]); i += 1
        out.append(flags); out += chunk
    return bytes(out) + bytes(-len(out) % 4)
def runs(data):
    out = bytearray(struct.pack('<I', 0x30 | (len(data) << 8))); i = 0
    while i < len(data):
        n = 1
        while i + n < len(data) and data[i + n] == data[i] and n < 130: n += 1
        if n >= 3: out += bytes([0x80 | (n - 3), data[i]]); i += n
        else:
            j = i
            while j < len(data) and j - i < 128 and not (j + 2 < len(data) and data[j] == data[j + 1] == data[j + 2]): j += 1
            j = max(j, i + 1); out += bytes([j - i - 1]) + data[i:j]; i = j
    return bytes(out) + bytes(-len(out) % 4)
def huffman(data, bits):
    """The tree as the BIOS wants it (a byte a node; a node's low six bits lead to its pair of children, bits 7 and 6 say a child is a value), then the codes in 32-bit words, first bit highest."""
    syms = list(data) if bits == 8 else [n for b in data for n in (b & 15, b >> 4)]
    freq = {}
    for s in syms: freq[s] = freq.get(s, 0) + 1
    heap = [(f, i, ('leaf', s)) for i, (s, f) in enumerate(sorted(freq.items()))]; heapq.heapify(heap); k = len(heap)
    while len(heap) > 1: a = heapq.heappop(heap); b = heapq.heappop(heap); heapq.heappush(heap, (a[0] + b[0], k, ('node', a[2], b[2]))); k += 1
    root = heap[0][2]; table = bytearray([0, 0]); queue = [(1, root)]; codes = {}
    def walk(n, code):
        if n[0] == 'leaf': codes[n[1]] = code
        else: walk(n[1], code + '0'); walk(n[2], code + '1')
    walk(root, '')
    while queue:
        at, n = queue.pop(0); pair = len(table); off = (pair - (at & ~1) - 2) // 2; assert 0 <= off < 64
        table[at] = off | (0x80 if n[1][0] == 'leaf' else 0) | (0x40 if n[2][0] == 'leaf' else 0); table += bytes(2)
        for side, child in ((0, n[1]), (1, n[2])):
            if child[0] == 'leaf': table[pair + side] = child[1]
            else: queue.append((pair + side, child))
    table += bytes(-len(table) % 4); table[0] = len(table) // 2 - 1
    stream = ''.join(codes[s] for s in syms); stream += '0' * (-len(stream) % 32)
    words = b''.join(struct.pack('<I', int(stream[i:i + 32], 2)) for i in range(0, len(stream), 32))
    return struct.pack('<I', 0x20 | bits | (len(data) << 8)) + bytes(table) + words
def program(rng):
    """The assembly, the data blocks, and the places in work RAM where the two affine calls leave their results."""
    out = []; data = {}; cursor = [0x02000100]
    def take(n): a = cursor[0]; cursor[0] += (n + 3) & ~3; return a
    def call(n, r0=None, r1=None, r2=None, r3=None, keep=('r0',)):
        for reg, v in (('r0', r0), ('r1', r1), ('r2', r2), ('r3', r3)):
            if v is not None: out.append('ldr %s, =%s' % (reg, v if isinstance(v, str) else '0x%08x' % (v & 0xffffffff)))
        out.append('swi 0x%02x0000' % n)
        for reg in keep: out.append('str %s, [r8], #4' % reg)
    out += ['ldr r8, =0x02004000']                                     # results of the calls that answer in registers
    for num, den in [(100, 7), (-100, 7), (100, -7), (-100, -7), (0, 5), (0x7fffffff, 3), (-0x80000000, 3), (5, 100), (1, 1), (-1, 1)] + [(rng.getrandbits(32), rng.getrandbits(16) + 1) for _ in range(6)]:
        call(6, num, den, keep=('r0', 'r1', 'r3')); call(7, den, num, keep=('r0', 'r1', 'r3'))
    for v in [0, 1, 2, 3, 4, 15, 16, 17, 0xffff, 0x10000, 0x7fffffff, 0xffffffff, 0x12345678] + [rng.getrandbits(32) for _ in range(6)]: call(8, v)
    for v in [0, 0x100, 0x1000, 0x2000, 0x3fff, 0x4000, -0x1000, -0x4000, 0x2b3c] + [rng.randrange(-0x4000, 0x4001) for _ in range(6)]: call(9, v, keep=('r0', 'r1', 'r3'))
    for x, y in [(0, 0), (100, 0), (-100, 0), (0, 100), (0, -100), (100, 100), (-100, 100), (-100, -100), (100, -100), (300, 20), (20, 300), (-300, 20), (-20, 300), (-300, -20), (-20, -300), (300, -20), (20, -300)] + [(rng.randrange(-2000, 2001), rng.randrange(-2000, 2001)) for _ in range(8)]:
        call(10, x, y)
    call(13)
    out += ['b p1', '.ltorg', 'p1:']
    # copies and fills
    data['words'] = bytes(rng.getrandbits(8) for _ in range(256))
    for ctrl in (9, 9 | (1 << 24), 7 | (1 << 26), 5 | (1 << 26) | (1 << 24)): call(11, 'words', take(64), ctrl, keep=())
    for ctrl in (12, 3 | (1 << 24)): call(12, 'words', take(96), ctrl, keep=())
    # decompression
    plain = bytes(rng.choice(b'abcdefgh') for _ in range(40)) * 3 + bytes(rng.getrandbits(8) for _ in range(60)) + bytes(50) + bytes(rng.choice(b'xyz') for _ in range(90))
    plain = plain[:len(plain) & ~3]; data['lz'] = lz77(plain); data['rl'] = runs(plain)
    small = bytes(rng.choice([1, 1, 1, 2, 2, 3, 0x21, 0x13, 7, 0x35, 0xf0]) for _ in range(120)); data['huff8'] = huffman(small, 8); data['huff4'] = huffman(small, 4)
    call(0x11, 'lz', take(len(plain)), keep=()); call(0x12, 'lz', take(len(plain)), keep=()); call(0x14, 'rl', take(len(plain)), keep=()); call(0x15, 'rl', take(len(plain)), keep=())
    call(0x13, 'huff8', take(len(small)), keep=()); call(0x13, 'huff4', take(len(small)), keep=())
    out += ['b p2', '.ltorg', 'p2:']
    packed = bytes(rng.getrandbits(8) for _ in range(24))
    data['packed'] = packed
    for k, (sw, dw, off) in enumerate([(1, 8, 0x30), (2, 4, 0x80000005), (4, 8, 0x41), (8, 16, 0x1200), (1, 32, 0x80000000 | 0x12345)]):
        data['unp%d' % k] = struct.pack('<HBBI', len(packed), sw, dw, off); call(0x10, 'packed', take(len(packed) * dw // sw), 'unp%d' % k, keep=())
    deltas = bytes(rng.getrandbits(8) for _ in range(64)); data['diff8'] = struct.pack('<I', 0x81 | (64 << 8)) + deltas; data['diff16'] = struct.pack('<I', 0x82 | (64 << 8)) + deltas
    call(0x16, 'diff8', take(64), keep=()); call(0x18, 'diff16', take(64), keep=())
    # the palette cleared by RegisterRamReset: four colours written, the call, the four read back
    out += ['ldr r0, =0x05000000', 'ldr r1, =0x12345678', 'str r1, [r0]', 'str r1, [r0, #4]']
    call(1, 4, keep=())
    out += ['ldr r0, =0x05000000', 'ldr r1, [r0]', 'str r1, [r8], #4', 'ldr r1, [r0, #4]', 'str r1, [r8], #4', 'b p3', '.ltorg', 'p3:']
    # the affine helpers
    bgs = []; objs = []
    src = b''.join(struct.pack('<iihhhhHH', rng.randrange(-0x8000, 0x8000) * 256, rng.randrange(-0x8000, 0x8000) * 256, rng.randrange(0, 240), rng.randrange(0, 160), rng.choice([0x100, 0x80, 0x200, 0x155, -0x100]), rng.choice([0x100, 0xc0, 0x180, 0x100]), ang << 8, 0)
                   for ang in (0, 0x20, 0x40, 0x60, 0x80, 0xa0, 0xc0, 0xe0, 0x13, 0x77, 0xb5, 0xfe))
    data['bgsrc'] = src; bg_at = take(16 * 12); call(14, 'bgsrc', bg_at, 12, keep=())
    osrc = b''.join(struct.pack('<hhHH', rng.choice([0x100, 0x80, 0x200, 0x133]), rng.choice([0x100, 0xa0, 0x1c0]), ang << 8, 0) for ang in (0, 0x10, 0x40, 0x55, 0x80, 0x99, 0xc0, 0xef))
    data['objsrc'] = osrc; obj_at = take(8 * 8); call(15, 'objsrc', obj_at, 8, 2, keep=())
    out += ['ldr r0, =0x02000000', 'mov r1, #0x5a', 'str r1, [r0]', 'done: b done', '.ltorg']
    text = HEADER + '\n'.join('    ' + l if not l.endswith(':') else l for l in out) + '\n'
    for name in data: text += '    .balign 4\n%s:\n    .incbin "%s.bin"\n' % (name, name)
    return text, data, (bg_at, 12, src), (obj_at, 8), cursor[0]
def assemble(tmp, text, data):
    for name, raw in data.items(): (tmp / (name + '.bin')).write_bytes(raw)
    (tmp / 'b.s').write_text(text); pref = os.environ.get('ARM_PREFIX', 'arm-none-eabi-')
    for args in (['as', '-mcpu=arm7tdmi', '-o', 'b.o', 'b.s'], ['ld', '-Ttext=0x08000000', '-e', '_start', '-o', 'b.elf', 'b.o'], ['objcopy', '-O', 'binary', 'b.elf', 'b.bin']):
        subprocess.run([pref + args[0]] + args[1:], cwd=tmp, check=True)
    rom = bytearray((tmp / 'b.bin').read_bytes()); rom[0xbd] = (-(sum(rom[0xa0:0xbd]) + 0x19)) & 0xff
    return bytes(rom).ljust(0x80000, b'\0')
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', default=os.environ.get('MGBA_SO')); ap.add_argument('--seed', type=int, default=5); ap.add_argument('-v', action='store_true')
    a = ap.parse_args()
    if not a.reference: sys.exit('give the path to mgba_libretro.so with --reference or MGBA_SO')
    text, data, (bg_at, bg_n, bg_src), (obj_at, obj_n), end = program(random.Random(a.seed)); bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
        elif a.v: print('ok   %s %s' % (what, detail))
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t); path = tmp / 'bios.gba'; path.write_bytes(assemble(tmp, text, data))
        ref = Reference(a.reference, path); ram = [m for m in ref.maps if m[0] == 0x02000000][0]
        for f in range(4): ref.step(0)
        want = np.frombuffer(C.string_at(ram[2], 0x8000), dtype=np.uint8).copy(); ref.close()
        m = Machine(path); assert int(m.debug[55]) == 8, 'not taken for a Game Boy Advance cartridge'
        for f in range(4): m.step(0)
        got = np.asarray(m.debug[EW:EW + 0x2000], dtype='<u4').view(np.uint8)
    check('both ran every call', want[0] == 0x5a and got[0] == 0x5a and int(m.debug[19]) == 0, 'reference %02x, core %02x, stop %x at %08x' % (want[0], got[0], int(m.debug[19]), int(m.debug[20])))
    w32 = lambda b, at, n: np.frombuffer(b[at:at + 4 * n].tobytes(), dtype='<i4'); w16 = lambda b, at, n: np.frombuffer(b[at:at + 2 * n].tobytes(), dtype='<i2')
    reg = slice(0x4000, 0x4000 + 0x400); d = np.flatnonzero(want[reg] != got[reg])
    check('answers in registers (Div, DivArm, Sqrt, ArcTan, ArcTan2, checksum, palette reset)', len(d) == 0, '' if not len(d) else 'first difference at result word %d: ours %08x theirs %08x' % (d[0] // 4, w32(got, 0x4000 + (d[0] & ~3), 1)[0] & 0xffffffff, w32(want, 0x4000 + (d[0] & ~3), 1)[0] & 0xffffffff))
    lo = 0x100; hi = bg_at - 0x02000000; d = np.flatnonzero(want[lo:hi] != got[lo:hi])
    check('memory written by CpuSet, CpuFastSet, the decompressors, BitUnPack and the filters', len(d) == 0, '%d bytes compared' % (hi - lo) if not len(d) else '%d bytes differ, first at $%05x: ours %02x theirs %02x' % (len(d), lo + d[0], got[lo + d[0]], want[lo + d[0]]))
    worst = 0; worst_xy = 0.0
    for k in range(bg_n):
        o = bg_at - 0x02000000 + 16 * k; pa = w16(got, o, 4).astype(int); pb = w16(want, o, 4).astype(int); xa = w32(got, o + 8, 2).astype(int); xb = w32(want, o + 8, 2).astype(int)
        worst = max(worst, int(np.abs(pa - pb).max())); cx, cy = struct.unpack_from('<hh', bg_src, 20 * k + 8); worst_xy = max(worst_xy, float(np.abs(xa - xb).max()) / 256)
    check('BgAffineSet parameters within one of the reference', worst <= 1, 'largest difference %d' % worst)
    check('BgAffineSet corner within a pixel of the reference', worst_xy < 1.0, 'largest difference %.3f pixels' % worst_xy)
    o = obj_at - 0x02000000; pa = w16(got, o, 4 * obj_n).astype(int); pb = w16(want, o, 4 * obj_n).astype(int)
    check('ObjAffineSet parameters within one of the reference', int(np.abs(pa - pb).max()) <= 1, 'largest difference %d, %d of %d equal' % (int(np.abs(pa - pb).max()), int((pa == pb).sum()), len(pa)))
    print('checks failed: %d' % len(bad)); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
