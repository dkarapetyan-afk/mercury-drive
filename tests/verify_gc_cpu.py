"""The GameCube translator and its interpreter against an independent model of the processor.

No game is involved: programs are generated here instruction by instruction, put in a program file (a DOL),
translated by tools/gc_translate.py and compiled with the module's runtime into a small library, and run
there. A second library holds the same runtime with no translated code at all, so that everything is
interpreted. What a program leaves in memory must be the same from both, and the same as what the model
here (written apart from the translator's templates) works out:

  straight-line programs of random integer, floating-point and paired-single instructions on random values,
    including carries, record forms, rotates, shifts past 31, divisions by zero, conversions, quantised
    loads and stores, the estimate instructions, unaligned and byte-reversed accesses;
  a program of loops, calls through registers, a jump table, recursion and a count-register loop;
  every instruction there is a template for, on its own with random operands, translated and interpreted;
  random flows: functions of blocks, conditional branches, loops and (conditional) calls to leaves, in which any register
    may be read that an earlier block, a leaf or the caller has left, so that what the translator takes to be needed
    where is put to the test; they must leave the same translated and interpreted;
  a decrementer interrupt that lands inside a translated loop and comes back;
  a loop that waits for such an interrupt, and walks along a list, which look much like it: the translator lets the
    time of a wait pass at once, and must not do so for a walk (the time base says how long one took);
  a program that looks at the display's interrupt only between long stretches of code: one that falls due just after
    a field's end (as the GameCube's own libraries ask for it) must not be lost when the stretch runs past both;
  the floating-point unit switched off, which must trap at the first instruction that needs it.

Needs a C compiler (CC) only.  Usage: python3 tests/verify_gc_cpu.py [--programs N] [--seed N] [-v]
"""
import argparse, ctypes as C, math, os, random, struct, subprocess, sys, tempfile
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
BASE = 0x80003100; DATA = 0x80400000; OUT = 0x80600000; M32 = 0xffffffff
s32 = lambda v: ((v & M32) ^ 0x80000000) - 0x80000000
def f2b(x): return struct.unpack('>I', struct.pack('>f', x))[0]
def b2f(b): return struct.unpack('>f', struct.pack('>I', b & M32))[0]
def d2b(x): return struct.unpack('>Q', struct.pack('>d', x))[0]
def b2d(b): return struct.unpack('>d', struct.pack('>Q', b))[0]
def sg(x):
    try: return struct.unpack('>f', struct.pack('>f', x))[0]
    except OverflowError: return math.copysign(math.inf, x)
def mask(mb, me): x = M32 >> mb; y = (M32 << (31 - me)) & M32; return x & y if mb <= me else x | y
def rol(v, n): n &= 31; return ((v << n) | (v >> (32 - n))) & M32 if n else v
# ---- encodings
def D(op, d, a, i): return op << 26 | d << 21 | a << 16 | (i & 0xffff)
def X(op, d, a, b, xo, rc=0): return op << 26 | d << 21 | a << 16 | b << 11 | xo << 1 | rc
def A(op, d, a, b, c, xo): return op << 26 | d << 21 | a << 16 | b << 11 | c << 6 | xo << 1
def M(op, s, a, sh, mb, me, rc=0): return op << 26 | s << 21 | a << 16 | sh << 11 | mb << 6 | me << 1 | rc
def spr(op, d, n): return op | d << 21 | (n & 31) << 16 | (n >> 5) << 11
MTSPR, MFSPR = 31 << 26 | 467 << 1, 31 << 26 | 339 << 1
BLR = 0x4e800020
class Cpu:
    """The model: registers as Python numbers."""
    def __init__(self): self.r = [0] * 32; self.f = [0.0] * 32; self.g = [0.0] * 32; self.cr = [0] * 8; self.ca = 0; self.mem = {}; self.gqr = [0] * 8
    def cmp0(self, v): v = s32(v); self.cr[0] = 8 if v < 0 else 4 if v > 0 else 2
    def ld(self, a, n): return int.from_bytes(bytes(self.mem.get(a + k, 0) for k in range(n)), 'big')
    def st(self, a, n, v):
        for k in range(n): self.mem[a + k] = (v >> (8 * (n - 1 - k))) & 255
def load_imm(d, v): return [D(15, d, 0, v >> 16), D(24, d, d, v)]
# ---- the straight-line instructions: each maker returns (word, what it does to the model)
def int_ops(rnd):
    R = lambda: rnd.randrange(3, 11)
    def arith(xo, fn, rc=True):
        def make():
            d, a, b, r = R(), R(), R(), rnd.random() < .3 and rc
            def run(c):
                v = fn(c, c.r[a], c.r[b]); c.r[d] = v & M32
                if r: c.cmp0(c.r[d])
            return X(31, d, a, b, xo, int(r)), run
        return make
    def carry(c, t): c.ca = t >> 32; return t
    def logic(xo, fn):
        def make():
            s, a, b, r = R(), R(), R(), rnd.random() < .3
            def run(c):
                c.r[a] = fn(c, c.r[s], c.r[b]) & M32
                if r: c.cmp0(c.r[a])
            return X(31, s, a, b, xo, int(r)), run
        return make
    def imm(op, fn, sets=None):
        def make():
            d, a, i = R(), R(), rnd.randrange(65536); si = i - 65536 if i & 0x8000 else i
            def run(c): fn(c, d, a, i, si)
            return D(op, d, a, i), run
        return make
    def setr(c, d, v): c.r[d] = v & M32
    def sraw(c, v, n):
        n &= 63
        if n > 31: c.ca = v >> 31; return M32 if v >> 31 else 0
        c.ca = 1 if v >> 31 and n and v & ((1 << n) - 1) else 0; return s32(v) >> n
    def divw(c, a, b):
        a, b = s32(a), s32(b)
        if b == 0 or (a == -0x80000000 and b == -1): return -1 if a < 0 else 0
        return abs(a) // abs(b) * (1 if (a < 0) == (b < 0) else -1)
    def srawi():
        s, a, n, r = R(), R(), rnd.choice([rnd.randrange(32), rnd.randrange(12)]), rnd.random() < .3
        def run(c):
            c.r[a] = sraw(c, c.r[s], n) & M32
            if r: c.cmp0(c.r[a])
        return X(31, s, a, n, 824, int(r)), run
    def rl(op):
        def make():
            s, a, sh, mb, me, r = R(), R(), rnd.randrange(32), rnd.randrange(32), rnd.randrange(32), rnd.random() < .3; b = R() if op == 23 else sh
            def run(c):
                n = c.r[b] if op == 23 else sh; m = mask(mb, me); v = rol(c.r[s], n) & m
                c.r[a] = v | (c.r[a] & ~m & M32) if op == 20 else v
                if r: c.cmp0(c.r[a])
            return M(op, s, a, b, mb, me, int(r)), run
        return make
    def cmp(xo, signed, op=None):
        def make():
            f, a, b, i = rnd.randrange(8), R(), R(), rnd.randrange(65536)
            def run(c):
                x = c.r[a]; y = c.r[b] if op is None else ((i - 65536 if i & 0x8000 else i) & M32 if signed else i)
                if signed: x, y = s32(x), s32(y)
                c.cr[f] = 8 if x < y else 4 if x > y else 2
            return (X(31, f << 2, a, b, xo) if op is None else D(op, f << 2, a, i)), run
        return make
    def crop(xo, fn):
        def make():
            d, a, b = rnd.randrange(32), rnd.randrange(32), rnd.randrange(32)
            def run(c):
                g = lambda n: (c.cr[n >> 2] >> (3 - (n & 3))) & 1; v = fn(g(a), g(b)) & 1; s = 3 - (d & 3); c.cr[d >> 2] = (c.cr[d >> 2] & ~(1 << s)) | v << s
            return X(19, d, a, b, xo), run
        return make
    def mfcr():
        d = R()
        def run(c): c.r[d] = sum(c.cr[k] << (28 - 4 * k) for k in range(8))
        return X(31, d, 0, 0, 19), run
    def mtcrf():
        s, m = R(), rnd.randrange(1, 256)
        def run(c):
            for k in range(8):
                if m & (0x80 >> k): c.cr[k] = (c.r[s] >> (28 - 4 * k)) & 15
        return 31 << 26 | s << 21 | m << 12 | 144 << 1, run
    def addi(op):
        def make():
            d, a, i = R(), rnd.choice([0, R()]), rnd.randrange(65536); v = (i - 65536 if i & 0x8000 else i) if op == 14 else i << 16
            def run(c): c.r[d] = ((c.r[a] if a else 0) + v) & M32
            return D(op, d, a, i), run
        return make
    def addic(op):
        def make():
            d, a, i = R(), R(), rnd.randrange(65536); v = (i - 65536 if i & 0x8000 else i) & M32
            def run(c):
                c.r[d] = carry(c, c.r[a] + v) & M32
                if op == 13: c.cmp0(c.r[d])
            return D(op, d, a, i), run
        return make
    def memory():
        size, st, upd, idx, kind = rnd.choice([(4, 0, 0, 0, 'lwz'), (2, 0, 0, 0, 'lhz'), (2, 0, 0, 0, 'lha'), (1, 0, 0, 0, 'lbz'), (4, 1, 0, 0, 'stw'), (2, 1, 0, 0, 'sth'), (1, 1, 0, 0, 'stb'), (4, 0, 0, 1, 'lwbrx'), (2, 0, 0, 1, 'lhbrx'), (4, 1, 0, 1, 'stwbrx'), (2, 1, 0, 1, 'sthbrx'), (4, 0, 0, 1, 'lwzx'), (2, 0, 0, 1, 'lhax'), (4, 1, 0, 1, 'stwx'), (1, 0, 0, 1, 'lbzx'), (2, 1, 0, 1, 'sthx')])
        d, off = R(), rnd.randrange(0, 256)                                # r14 points at the data, r15 holds an offset; some are unaligned
        code = {'lwz': 32, 'lhz': 40, 'lha': 42, 'lbz': 34, 'stw': 36, 'sth': 44, 'stb': 38}; xo = {'lwbrx': 534, 'lhbrx': 790, 'stwbrx': 662, 'sthbrx': 918, 'lwzx': 23, 'lhax': 343, 'stwx': 151, 'lbzx': 87, 'sthx': 407}
        def run(c):
            ea = DATA + (off if not idx else c.r[15])
            if st:
                v = c.r[d] & ((1 << 8 * size) - 1)
                if 'br' in kind: v = int.from_bytes(v.to_bytes(size, 'big'), 'little')
                c.st(ea, size, v)
            else:
                v = c.ld(ea, size)
                if 'br' in kind: v = int.from_bytes(v.to_bytes(size, 'big'), 'little')
                if kind.startswith('lha'): v = (v ^ 0x8000) - 0x8000
                c.r[d] = v & M32
        return (D(code[kind], d, 14, off) if not idx else X(31, d, 14, 15, xo[kind])), run
    def cntlzw():
        s, a = R(), R()
        def run(c): c.r[a] = 32 - c.r[s].bit_length()
        return X(31, s, a, 0, 26), run
    def ext(xo, bits):
        def make():
            s, a = R(), R()
            def run(c): v = c.r[s] & ((1 << bits) - 1); c.r[a] = ((v ^ (1 << (bits - 1))) - (1 << (bits - 1))) & M32
            return X(31, s, a, 0, xo), run
        return make
    return [arith(266, lambda c, a, b: a + b), arith(40, lambda c, a, b: b - a), arith(10, lambda c, a, b: carry(c, a + b)), arith(8, lambda c, a, b: carry(c, (a ^ M32) + b + 1)), arith(138, lambda c, a, b: carry(c, a + b + c.ca)), arith(136, lambda c, a, b: carry(c, (a ^ M32) + b + c.ca)),
            arith(202, lambda c, a, b: carry(c, a + c.ca)), arith(200, lambda c, a, b: carry(c, (a ^ M32) + c.ca)), arith(234, lambda c, a, b: carry(c, a + M32 + c.ca)), arith(104, lambda c, a, b: -a), arith(235, lambda c, a, b: a * b), arith(75, lambda c, a, b: (s32(a) * s32(b)) >> 32), arith(11, lambda c, a, b: (a * b) >> 32),
            arith(491, divw), arith(459, lambda c, a, b: a // b if b else 0), logic(28, lambda c, s, b: s & b), logic(444, lambda c, s, b: s | b), logic(316, lambda c, s, b: s ^ b), logic(124, lambda c, s, b: ~(s | b)), logic(476, lambda c, s, b: ~(s & b)), logic(284, lambda c, s, b: ~(s ^ b)), logic(60, lambda c, s, b: s & ~b), logic(412, lambda c, s, b: s | ~b),
            logic(24, lambda c, s, b: 0 if b & 32 else s << (b & 31)), logic(536, lambda c, s, b: 0 if b & 32 else s >> (b & 31)), logic(792, sraw), srawi, rl(20), rl(21), rl(23), cmp(0, 1), cmp(32, 0), cmp(0, 1, 11), cmp(0, 0, 10),
            imm(24, lambda c, d, a, i, si: setr(c, a, c.r[d] | i)), imm(25, lambda c, d, a, i, si: setr(c, a, c.r[d] | i << 16)), imm(26, lambda c, d, a, i, si: setr(c, a, c.r[d] ^ i)), imm(27, lambda c, d, a, i, si: setr(c, a, c.r[d] ^ i << 16)),
            imm(28, lambda c, d, a, i, si: (setr(c, a, c.r[d] & i), c.cmp0(c.r[a]))), imm(7, lambda c, d, a, i, si: setr(c, d, c.r[a] * si)), imm(8, lambda c, d, a, i, si: setr(c, d, carry(c, (c.r[a] ^ M32) + (si & M32) + 1))), addi(14), addi(15), addic(12), addic(13),
            crop(257, lambda a, b: a & b), crop(449, lambda a, b: a | b), crop(193, lambda a, b: a ^ b), crop(33, lambda a, b: 1 - (a | b)), crop(289, lambda a, b: 1 - (a ^ b)), crop(129, lambda a, b: a & (1 - b)), crop(417, lambda a, b: a | (1 - b)), mfcr, mtcrf, memory, memory, memory, cntlzw, ext(954, 8), ext(922, 16)]
def estimate_r(d):
    if d == 0: return math.copysign(math.inf, d)
    return None
def fp_ops(rnd):
    F = lambda: rnd.randrange(1, 12)
    div = lambda a, b: math.nan if (b == 0 and a == 0) or a != a or b != b else math.copysign(math.inf, a) * math.copysign(1, b) if b == 0 else a / b
    both = lambda c, d, v: (c.f.__setitem__(d, v), c.g.__setitem__(d, v))
    def s3(xo, fn, mul=False):
        def make():
            d, a, b = F(), F(), F()
            def run(c): both(c, d, sg(fn(c.f[a], c.f[b])))
            return A(59, d, a, 0 if mul else b, b if mul else 0, xo), run
        return make
    def d3(xo, fn, mul=False):
        def make():
            d, a, b = F(), F(), F()
            def run(c): c.f[d] = fn(c.f[a], c.f[b])
            return A(63, d, a, 0 if mul else b, b if mul else 0, xo), run
        return make
    def s4(xo, fn):
        def make():
            d, a, b, cc = F(), F(), F(), F()
            def run(c): both(c, d, sg(fn(c.f[a], c.f[b], c.f[cc])))
            return A(59, d, a, b, cc, xo), run
        return make
    def d4(xo, fn):
        def make():
            d, a, b, cc = F(), F(), F(), F()
            def run(c): c.f[d] = fn(c.f[a], c.f[b], c.f[cc])
            return A(63, d, a, b, cc, xo), run
        return make
    def un(xo, fn, single=False):
        def make():
            d, b = F(), F()
            def run(c):
                v = fn(c.f[b])
                if single: both(c, d, sg(v))
                else: c.f[d] = v
            return X(63, d, 0, b, xo), run
        return make
    def ps(xo, fn, three=False, mul=False):
        def make():
            d, a, b, cc = F(), F(), F(), F()
            def run(c): x, y = fn(c, a, b, cc); c.f[d], c.g[d] = x, y
            return A(4, d, a, 0 if mul else b, cc, xo), run
        return make
    def merge(xo, p, q):
        def make():
            d, a, b = F(), F(), F()
            def run(c): x, y = (c.f, c.g)[p][a], (c.f, c.g)[q][b]; c.f[d], c.g[d] = x, y
            return X(4, d, a, b, xo), run
        return make
    def fcmp():
        f, a, b = rnd.randrange(8), F(), F()
        def run(c): x, y = c.f[a], c.f[b]; c.cr[f] = 8 if x < y else 4 if x > y else 2 if x == y else 1
        return X(63, f << 2, a, b, rnd.choice([0, 32])), run
    def fctiwz():
        d, b, off = F(), F(), 4 * rnd.randrange(64)
        def run(c):
            x = c.f[b]; v = 0x80000000 if x != x else 0x7fffffff if x >= 2147483648.0 else 0x80000000 if x <= -2147483649.0 else int(x) & M32
            c.f[d] = b2d(0xfff8000000000000 | v)
        return X(63, d, 0, b, 15), run
    def lf():
        d, off = F(), 4 * rnd.randrange(0, 60)
        def run(c): v = b2f(c.ld(DATA + 0x400 + off, 4)); both(c, d, v)
        return D(48, d, 14, 0x400 + off), run
    def stf():
        d, off = F(), 4 * rnd.randrange(0, 60)
        def run(c):
            if c.f[d] == c.f[d]: c.st(DATA + 0x600 + off, 4, f2b(sg(c.f[d])))
            else: c.st(DATA + 0x600 + off, 4, 0x7fc00000)
        return D(52, d, 14, 0x600 + off), run
    def stiw():
        d = F(); off = 4 * rnd.randrange(60)
        def run(c): c.st(DATA + c.r[16], 4, d2b(c.f[d]) & M32)
        return X(31, d, 14, 16, 983), run
    def psq():
        w, q, d, off, store = rnd.randrange(2), rnd.randrange(5), F(), 8 * rnd.randrange(0, 24), rnd.random() < .5
        size, lo, hi = [(4, 0, 0), (1, 0, 255), (2, 0, 65535), (1, -128, 127), (2, -32768, 32767)][q]
        def scale(c): v = (c.gqr[q] >> (8 if store else 24)) & 63; return v - 64 if v & 32 else v
        def run(c):
            ea = DATA + (0x700 if store else 0x300) + off
            def get(a):
                v = c.ld(a, size)
                if q == 0: return b2f(v)
                if lo < 0 and v >> (8 * size - 1): v -= 1 << 8 * size
                return v * 2.0 ** -scale(c)
            def put(a, x):
                if q == 0: c.st(a, 4, f2b(sg(x)) if x == x else 0x7fc00000); return
                x *= 2.0 ** scale(c); x = lo if not x > lo else hi if x > hi else x; c.st(a, size, int(x) & ((1 << 8 * size) - 1))
            if store:
                put(ea, c.f[d])
                if not w: put(ea + size, c.g[d])
            else: x = get(ea); c.g[d] = 1.0 if w else get(ea + size); c.f[d] = x
        return D(60 if store else 56, d, 14, 0) | w << 15 | q << 12 | ((0x700 if store else 0x300) + off), run
    P = lambda f: lambda c, a, b, cc: (sg(f(c.f[a], c.f[b], c.f[cc])), sg(f(c.g[a], c.g[b], c.g[cc])))
    return [s3(21, lambda a, b: a + b), s3(20, lambda a, b: a - b), s3(25, lambda a, b: a * b, True), s3(18, div), d3(21, lambda a, b: a + b), d3(20, lambda a, b: a - b), d3(25, lambda a, b: a * b, True), d3(18, div),
            s4(29, lambda a, b, c: a * c + b), s4(28, lambda a, b, c: a * c - b), s4(30, lambda a, b, c: -(a * c - b)), s4(31, lambda a, b, c: -(a * c + b)), d4(29, lambda a, b, c: a * c + b), d4(30, lambda a, b, c: -(a * c - b)), d4(23, lambda a, b, c: c if a >= 0 else b),
            un(40, lambda b: b2d(d2b(b) ^ 1 << 63)), un(264, lambda b: b2d(d2b(b) & ~(1 << 63))), un(136, lambda b: b2d(d2b(b) | 1 << 63)), un(72, lambda b: b), un(12, lambda b: b, True),
            ps(21, P(lambda a, b, c: a + b)), ps(20, P(lambda a, b, c: a - b)), ps(25, P(lambda a, b, c: a * c), mul=True), ps(18, P(lambda a, b, c: div(a, b))), ps(29, P(lambda a, b, c: a * c + b)), ps(28, P(lambda a, b, c: a * c - b)), ps(30, P(lambda a, b, c: -(a * c - b))), ps(31, P(lambda a, b, c: -(a * c + b))),
            ps(10, lambda c, a, b, cc: (sg(c.f[a] + c.g[b]), c.g[cc])), ps(11, lambda c, a, b, cc: (c.f[cc], sg(c.f[a] + c.g[b]))), ps(12, lambda c, a, b, cc: (sg(c.f[a] * c.f[cc]), sg(c.g[a] * c.f[cc])), mul=True), ps(13, lambda c, a, b, cc: (sg(c.f[a] * c.g[cc]), sg(c.g[a] * c.g[cc])), mul=True),
            ps(14, lambda c, a, b, cc: (sg(c.f[a] * c.f[cc] + c.f[b]), sg(c.g[a] * c.f[cc] + c.g[b]))), ps(15, lambda c, a, b, cc: (sg(c.f[a] * c.g[cc] + c.f[b]), sg(c.g[a] * c.g[cc] + c.g[b]))), ps(23, lambda c, a, b, cc: (c.f[cc] if c.f[a] >= 0 else c.f[b], c.g[cc] if c.g[a] >= 0 else c.g[b])),
            merge(528, 0, 0), merge(560, 0, 1), merge(592, 1, 0), merge(624, 1, 1), fcmp, fctiwz, lf, lf, stf, stiw, psq, psq, psq]
def program(rnd, n, only=None):
    """One function: registers loaded, random instructions, everything stored, return. The model's run is returned with it."""
    c = Cpu(); words = load_imm(3, 0) + [spr(MTSPR, 3, 1), 31 << 26 | 3 << 21 | 0xff << 12 | 144 << 1]      # no carry, no condition left from before
    ints = [rnd.choice([0, 1, 0x7fffffff, 0x80000000, M32, rnd.getrandbits(32), rnd.getrandbits(8), (M32 << rnd.randrange(32)) & M32, (M32 << rnd.randrange(12)) & M32]) for _ in range(8)]
    for k, v in enumerate(ints): words += load_imm(3 + k, v); c.r[3 + k] = v
    words += load_imm(14, DATA) + load_imm(15, rnd.randrange(0, 512)) + load_imm(16, 0xc00 + 4 * rnd.randrange(64)); c.r[14] = DATA
    c.r[15] = words[-3] & 0xffff; c.r[16] = words[-1] & 0xffff; c.r[15] = (words[-4] & 0xffff) << 16 | words[-3] & 0xffff
    for k in range(0, 0x1000): c.mem[DATA + k] = DATA_BYTES[k]
    for k in range(1, 12): words.append(D(48, k, 14, 0x400 + 4 * k)); v = b2f(c.ld(DATA + 0x400 + 4 * k, 4)); c.f[k] = c.g[k] = v
    c.gqr = list(GQR)
    I, P = int_ops(rnd), fp_ops(rnd)
    for _ in range(n):
        w, run = ((I + P)[only % len(I + P)] if only is not None else rnd.choice(I if rnd.random() < .55 else P))(); words.append(w); run(c)
    # results: the integer registers, the condition register, the carry, both halves of the floating-point registers (as doubles)
    words += [X(31, 0, 0, 0, 19)] + load_imm(12, OUT) + [D(36, k, 12, 4 * k) for k in range(3, 11)] + [D(36, 0, 12, 0)] + [spr(MFSPR, 0, 1), M(21, 0, 0, 3, 31, 31), D(36, 0, 12, 4)]
    for k in range(1, 12): words.append(D(54, k, 12, 0x40 + 8 * k))
    for k in range(1, 12): words += [X(4, k, k, k, 624), D(54, k, 12, 0xc0 + 8 * k)]
    return words + [BLR], c
def fp_same(a, b): return a == b or (b2d(a) != b2d(a) and b2d(b) != b2d(b))
DATA_BYTES = b''; GQR = [0, 0x00040004, 0x00050005, 0x00060006, 0x00070007, 0, 0, 0]
def dol(text, data):
    h = [0] * 64; t = b''.join(struct.pack('>I', w) for w in text); t += bytes(-len(t) % 32); d = data + bytes(-len(data) % 32)
    h[0] = 0x100; h[18] = BASE; h[36] = len(t); h[7] = 0x100 + len(t); h[25] = DATA; h[43] = len(d); h[56] = BASE
    return struct.pack('>64I', *h) + t + d
class Lib:
    def __init__(self, path, image):
        self.l = C.CDLL(str(path)); l = self.l; l.gc_mem_ptr.restype = C.c_void_p; l.gc_cpu_ptr.restype = C.c_void_p; l.gc_stop_info.restype = C.c_uint32; l.gc_run_until.argtypes = [C.c_int64]
        l.gc_clear_all(); self.mem = (C.c_uint32 * (0x1800000 // 4)).from_address(l.gc_mem_ptr()); self.put(BASE, image['text']); self.put(DATA, image['data']); l.gc_start_cpu(BASE); self.cpu = (C.c_uint32 * 900).from_address(l.gc_cpu_ptr())
    def put(self, a, b):
        b += bytes(-len(b) % 4)
        for k in range(0, len(b), 4): self.mem[((a & 0x1ffffff) + k) >> 2] = struct.unpack_from('>I', b, k)[0]
    def w(self, a): return self.mem[(a & 0x1ffffff) >> 2]
    def d(self, a): return self.w(a) << 32 | self.w(a + 4)
    def run(self, cycles): self.l.gc_run_until(cycles)
    def stop(self): return [hex(self.l.gc_stop_info(k)) for k in range(3)]
def build(tmp, image):
    (tmp / 't.dol').write_bytes(dol(image['words'], image['data'])); subprocess.run([sys.executable, str(ROOT / 'tools' / 'gc_translate.py'), str(tmp / 't.dol'), str(tmp / 'c'), '--shards', '4'], check=True, stdout=subprocess.DEVNULL)
    flags = ['-O1', '-fno-strict-aliasing', '-fwrapv', '-ffp-contract=off', '-fPIC', '-shared', '-I' + str(ROOT / 'src'), '-I' + str(tmp / 'c')]; rt = [str(ROOT / 'src' / 'generated' / 'gamecube.c'), str(ROOT / 'src' / 'gc_host.c')]
    stub = tmp / 'stub.c'; stub.write_text('#include "gc_cpu.h"\nconst u32 gc_func_count=0u,gc_text_lo=0u,gc_text_hi=0u;const u32 gc_func_start[1]={0};void (*const gc_func[1])(void)={0};\n')
    cc = os.environ.get('CC', 'cc')
    subprocess.run([cc, *flags, *rt, *map(str, sorted((tmp / 'c').glob('part_*.c'))), str(tmp / 'c' / 'gc_table.c'), str(tmp / 'c' / 'gc_interp.c'), '-lm', '-o', str(tmp / 'a.so')], check=True)
    subprocess.run([cc, *flags, *rt, str(stub), str(tmp / 'c' / 'gc_interp.c'), '-lm', '-o', str(tmp / 'b.so')], check=True)
    return {'translated': Lib(tmp / 'a.so', image), 'interpreted': Lib(tmp / 'b.so', image)}
def b_(at, to, link=0): return 18 << 26 | ((to - at) & 0x3fffffc) | link
def control(at):
    """Loops, calls, a jump table and recursion: r3 holds what comes of it. Placed at address at; returns the words and the expected value."""
    w = []; L = {}; fix = []; here = lambda: at + 4 * len(w)
    def label(n): L[n] = here()
    def br(n, cond=None, link=0): fix.append((len(w), n)); w.append((16 << 26 | cond << 16) if cond is not None else 18 << 26 | link)
    BNE, BEQ, BDNZ, BLT = 4 << 5 | 2, 12 << 5 | 2, 16 << 5, 12 << 5
    w += [D(37, 1, 1, -32), spr(MFSPR, 0, 8), D(36, 0, 1, 36), D(36, 31, 1, 28), D(36, 30, 1, 24)]
    w += load_imm(31, 0) + load_imm(0, 200) + [spr(MTSPR, 0, 9)]
    label('loop'); w += [D(14, 31, 31, 3), M(21, 31, 31, 1, 0, 31), D(26, 31, 31, 0x55)]; br('loop', BDNZ)            # a count-register loop
    w += load_imm(30, 0); label('table'); w += [M(21, 30, 4, 2, 27, 29)]; fix.append((len(w), 'jump+')); w += [0, 0, X(31, 0, 5, 4, 23), spr(MTSPR, 0, 9), 0x4e800420]   # computed jump through a table of eight
    w[-5:-3] = load_imm(5, 0); tab = len(w) - 5
    for k in range(8):
        label('case%d' % k); w += [D(14, 31, 31, 100 * k + 7), D(26, 31, 31, k << 3)]; br('after')
    label('after'); w += [D(14, 30, 30, 1), D(11, 0, 30, 40)]; br('table', BLT)
    w += [X(31, 31, 3, 31, 444), D(14, 3, 0, 9)]; br('fib', None, 1); w += [X(31, 31, 31, 3, 266)]                     # recursion
    fix.append((len(w), 'ptr')); w += load_imm(12, 0) + [spr(MTSPR, 12, 8), D(14, 3, 0, 21), 0x4e800021, X(31, 3, 31, 3, 266)]   # a call through the link register
    w += [D(32, 0, 1, 36), D(32, 31, 1, 28), D(32, 30, 1, 24), spr(MTSPR, 0, 8), D(14, 1, 1, 32), BLR]
    label('fib'); w += [D(11, 0, 3, 2)]; br('rec', 4 << 5); w += [BLR]
    label('rec'); w += [D(37, 1, 1, -16), spr(MFSPR, 0, 8), D(36, 0, 1, 20), D(36, 29, 1, 12), D(36, 28, 1, 8), X(31, 3, 29, 3, 444), D(14, 3, 3, -1)]; br('fib', None, 1); w += [X(31, 3, 28, 3, 444), D(14, 3, 29, -2)]; br('fib', None, 1)
    w += [X(31, 3, 28, 3, 266), D(32, 0, 1, 20), D(32, 29, 1, 12), D(32, 28, 1, 8), spr(MTSPR, 0, 8), D(14, 1, 1, 16), BLR]
    label('twice'); w += [X(31, 3, 3, 3, 266), BLR]
    for k, n in fix:
        if n == 'jump+': continue
        if n == 'ptr': w[k:k + 2] = load_imm(12, L['twice']); continue
        a = at + 4 * k; w[k] = w[k] | ((L[n] - a) & (0xfffc if w[k] >> 26 == 16 else 0x3fffffc))
    w[tab:tab + 2] = load_imm(5, DATA + 0x2000); table = b''.join(struct.pack('>I', L['case%d' % k]) for k in range(8))
    v = 0
    for _ in range(200): v = rol((v + 3) & M32, 1) ^ 0x55
    for k in range(40): v = ((v + 100 * (k & 7) + 7) & M32) ^ ((k & 7) << 3)
    return w, (v + 34 + 42) & M32, table
def flow(rnd, conditions):
    """Leaves and a function that calls them, one after the other; the second value is where the function starts (in words)."""
    I, P = int_ops(rnd), fp_ops(rnd)
    def one():
        while True:
            w = rnd.choice(I if rnd.random() < .75 else P)()[0]; op, xo = w >> 26, (w >> 1) & 1023
            # (no conditions but those the flow makes for itself: the ones that calls do not carry must not be read after one)
            if conditions or not (op in (10, 11, 19) or op == 31 and xo in (0, 19, 32, 144) or op == 63 and xo in (0, 32) or op == 4 and xo in (0, 32, 64, 96)): return w
    w, leaves = [], []; R = lambda: rnd.randrange(3, 11)      # (with conditions: any field may be read anywhere, also one that a function called left)
    compare = lambda f: [D(rnd.choice([10, 11]), f << 2, R(), rnd.choice([0, 1, 0x7fff, rnd.getrandbits(15)]))]
    cond = lambda f: (rnd.choice([4, 12]) << 21) | (4 * f + rnd.randrange(3)) << 16                        # the branch's two fields: taken or not taken on one bit of condition field f
    for _ in range(3):
        leaves.append(len(w)); w += [one() for _ in range(rnd.randrange(2, 8))]
        if rnd.random() < .5: f = rnd.randrange(1, 5); w += compare(f) + [19 << 26 | cond(f) | 16 << 1] + [one() for _ in range(rnd.randrange(1, 5))]      # an early return
        w.append(BLR)
    start = len(w); w.append(spr(MFSPR, 20, 8)); call = lambda c=None: w.append((16 << 26 | c | ((4 * (rnd.choice(leaves) - len(w))) & 0xfffc) | 1) if c is not None else 18 << 26 | ((4 * (rnd.choice(leaves) - len(w))) & 0x3fffffc) | 1)
    for _ in range(rnd.randrange(5, 12)):
        k = rnd.randrange(6)
        if k < 2: w += [one() for _ in range(rnd.randrange(1, 6))]
        elif k == 2: f = rnd.choice([0, 1, 2, 3, 4]); w += compare(f) if not conditions or rnd.random() < .5 else []; n = rnd.randrange(1, 5); w.append(16 << 26 | cond(f) | 4 * (n + 1)); w += [one() for _ in range(n)]
        elif k == 3: call()
        elif k == 4: f = rnd.randrange(1, 5); w += compare(f); call(cond(f))
        else:
            w += [D(14, 21, 0, rnd.randrange(2, 5)), spr(MTSPR, 21, 9)]; top = len(w); w += [one() for _ in range(rnd.randrange(1, 5))]
            if rnd.random() < .4: call()
            w += [one() for _ in range(rnd.randrange(0, 3))]; w.append(16 << 26 | 16 << 21 | (4 * (top - len(w)) & 0xfffc))
    return w + [spr(MTSPR, 20, 8), BLR], start
def every(rnd, times):
    """Each instruction the translator has a template for, with random operands, one to a function. Operands that are addresses point into the data."""
    sys.path.insert(0, str(ROOT / 'tools')); import gc_translate as T
    out = []; G = list(range(3, 12)) + list(range(22, 32))               # (registers given random values; 14 and 15 hold an address and a small offset)
    skip31 = {83, 146, 339, 467, 371, 595, 210, 659, 242, 4, 310, 438}; mem31 = {k for k in T.X31 if 'e=' in T.X31[k][0] or 'ST32' in T.X31[k][0] or 'dcbz' in T.X31[k][0]}
    R = lambda: rnd.choice(G); F = lambda: rnd.randrange(32)
    for _ in range(times):
        for op in sorted(T.D):
            fp = op in T.FP_D; d = F() if fp else R(); a = R()
            if 32 <= op <= 57 or op in (60, 61):
                if op in (46, 47): d, a, i = rnd.randrange(22, 32), 14, 4 * rnd.randrange(32)
                else: a, i = 14, rnd.randrange(0, 0x180)
                if op in (56, 57, 60, 61): i = 8 * rnd.randrange(16) | rnd.randrange(2) << 15 | rnd.randrange(5) << 12
                elif fp: i &= ~7
                out.append(D(op, d, a, i))
            elif op in (20, 21, 23): out.append(M(op, d, a, R() if op == 23 else rnd.randrange(32), rnd.randrange(32), rnd.randrange(32), rnd.randrange(2)))
            elif op in (10, 11): out.append(D(op, rnd.randrange(8) << 2, a, rnd.getrandbits(16)))
            else: out.append(D(op, d, rnd.choice([0, a]) if op in (14, 15) else a, rnd.getrandbits(16)))
        for xo in sorted(T.X31):
            if xo in skip31: continue
            fp = xo in T.FP_X31; d = F() if fp else R()
            if xo in (597, 725): out.append(X(31, rnd.randrange(22, 30), 14, rnd.randrange(1, 13), xo))
            elif xo in mem31: out.append(X(31, d, 14, 15, xo, 1 if xo == 150 else 0))
            elif xo in (0, 32): out.append(X(31, rnd.randrange(8) << 2, R(), R(), xo))
            elif xo == 144: out.append(31 << 26 | R() << 21 | rnd.randrange(1, 256) << 12 | 144 << 1)
            elif xo == 512: out.append(X(31, rnd.randrange(8) << 2, 0, 0, xo))
            elif xo in (54, 86, 246, 278, 470, 982, 598, 854, 306, 566): out.append(X(31, 0, 14, 15, xo))
            else: out.append(X(31, d, R(), R() if xo != 824 else rnd.randrange(32), xo, rnd.randrange(2) if T.X31[xo][1] else 0))
        for xo in sorted(T.X19):
            if xo: out.append(X(19, rnd.randrange(32), rnd.randrange(32), rnd.randrange(32), xo))
            else: out.append(X(19, rnd.randrange(8) << 2, rnd.randrange(8) << 2, 0, 0))
        for xo in sorted(T.X59): out.append(A(59, F(), F(), F(), F(), xo))
        for xo in sorted(T.X63A): out.append(A(63, F(), F(), F(), F(), xo))
        for xo in sorted(T.X63): out.append(X(63, (rnd.randrange(8) << 2 if xo in (0, 32, 64) else F()), (rnd.randrange(8) << 2 if xo == 64 else F()), F(), xo) if xo != 711 else 63 << 26 | 255 << 17 | F() << 11 | 711 << 1)
        for xo in sorted(T.X4A): out.append(A(4, F(), F(), F(), F(), xo))
        for xo in sorted(T.X4):
            if xo != 1014: out.append(X(4, (rnd.randrange(8) << 2 if xo in (0, 32, 64, 96) else F()), F(), F(), xo))
        for xo in sorted(T.X4P): out.append(4 << 26 | F() << 21 | 14 << 16 | 15 << 11 | rnd.randrange(2) << 10 | rnd.randrange(5) << 7 | xo << 1)
    return out
# what a flow leaves, to where r12 points: integer registers, the condition fields calls carry, the carry, both halves of the floating-point registers
DUMP = [D(36, k, 12, 4 * k) for k in range(3, 11)] + [X(31, 0, 0, 0, 19), M(21, 0, 0, 0, 4, 19), D(36, 0, 12, 0), spr(MFSPR, 0, 1), M(21, 0, 0, 3, 31, 31), D(36, 0, 12, 4)] + [D(54, k, 12, 0x40 + 8 * k) for k in range(1, 12)] + [x for k in range(1, 12) for x in (X(4, k, k, k, 624), D(54, k, 12, 0xc0 + 8 * k))] + [BLR]
FLOWS = 0x80c00000
# for single instructions: every register from a table at r12 (the integer ones, the floating-point ones' two halves, the condition register, the carry), and everything to r12 afterwards
EVERY, EVERY_OUT, EVERY_MEM = 0x80d00000, 0x80e00000, 0x80d80000
LOAD_ALL = [D(32, 0, 12, 0x80), 31 << 26 | 0xff << 12 | 144 << 1, D(32, 0, 12, 0x84), spr(MTSPR, 0, 1)] + [D(56, k, 12, 0x100 + 8 * k) for k in range(32)] + [D(32, k, 12, 4 * k) for k in list(range(3, 12)) + [14, 15] + list(range(22, 32))] + [BLR]
SAVE_ALL = [D(36, k, 12, 4 * k) for k in list(range(3, 12)) + [14, 15] + list(range(22, 32))] + [X(31, 0, 0, 0, 19), D(36, 0, 12, 0x80), spr(MFSPR, 0, 1), M(21, 0, 0, 0, 0, 2), D(36, 0, 12, 0x84)] + [D(54, k, 12, 0x100 + 8 * k) for k in range(32)] + [x for k in range(32) for x in (X(4, k, k, k, 624), D(54, k, 12, 0x200 + 8 * k))] + [BLR]
def table_of(rnd):
    """Sixty-four sets of registers."""
    t = bytearray(0x200 * 64); fl = [0.0, 1.0, -1.0, 0.5, 2.0, 3.25, -100.5, 1e-3, 65536.0, 1e10, -7.0, 0.3333]
    for k in range(64):
        for r in range(32): struct.pack_into('>I', t, 0x200 * k + 4 * r, rnd.choice([0, 1, 5, 31, 32, 63, 0x7fffffff, 0x80000000, M32, rnd.getrandbits(32), rnd.getrandbits(16), rnd.getrandbits(8)]))
        struct.pack_into('>I', t, 0x200 * k + 4 * 14, EVERY_MEM); struct.pack_into('>I', t, 0x200 * k + 4 * 15, 8 * rnd.randrange(32)); struct.pack_into('>II', t, 0x200 * k + 0x80, rnd.getrandbits(32), rnd.randrange(2) << 29)
        for r in range(64): struct.pack_into('>f', t, 0x200 * k + 0x100 + 4 * r, rnd.choice(fl) if rnd.random() < .6 else rnd.uniform(-1000, 1000))
    return bytes(t)
def main():
    global DATA_BYTES
    ap = argparse.ArgumentParser(); ap.add_argument('--programs', type=int, default=40); ap.add_argument('--seed', type=int, default=1); ap.add_argument('--length', type=int, default=80); ap.add_argument('--short', type=int, default=900); ap.add_argument('--flows', type=int, default=200); ap.add_argument('--every', type=int, default=6); ap.add_argument('-v', action='store_true'); ap.add_argument('--part', type=int, default=0); a = ap.parse_args(); rnd = random.Random(a.seed)
    # twice: a program in which no condition field is carried across a call in the way compiled code never does, and one in which some are (the translator then keeps them all everywhere)
    if a.part == 0: sys.exit(max(subprocess.call([sys.executable, __file__, *sys.argv[1:], '--part', p]) for p in '12'))
    if a.part == 1: a.every = 0
    else: a.programs, a.short = max(2, a.programs // 10), max(10, a.short // 10)
    floats = [0.0, -0.0, 1.0, -1.0, 0.5, 3.14159, -2.75e3, 1.0e-3, 65535.0, 1e10, -7.0, 0.333333]
    DATA_BYTES = bytes(rnd.getrandbits(8) for _ in range(0x400)) + b''.join(struct.pack('>f', rnd.choice(floats) if rnd.random() < .5 else rnd.uniform(-1000, 1000)) for _ in range(0x100)) + b''.join(struct.pack('>f', rnd.uniform(-50, 50)) for _ in range(0x80)) + bytes(rnd.getrandbits(7) for _ in range(0x600))
    DATA_BYTES = DATA_BYTES[:0x1000].ljust(0x1000, b'\0'); global GQR
    GQR = [0] + [t | rnd.randrange(0, 8) << 8 | t << 16 | rnd.randrange(0, 8) << 24 for t in (4, 5, 6, 7)] + [0, 0, 0]
    # the main program: set up, call each test function and record what it left, then loop for ever
    ones = every(random.Random(a.seed + 99), a.every); progs = [program(rnd, a.length) for _ in range(a.programs)] + [program(rnd, 1, k) for k in range(a.short)]; main_words = []; funcs = []; n_main = 900 + len(progs) * 60 + a.flows * 30 + len(ones) * 9      # (and every kind of instruction alone, several times over: in a long program most results are overwritten)
    LIST, order = 0x4000, rnd.sample(range(200), 200); nodes = bytearray(200 * 8)      # a list in a mixed order; the node a walk looks for is the last but one
    for k in range(199): struct.pack_into('>II', nodes, 8 * order[k], DATA + LIST + 8 * order[k + 1], 0x7777 if k == 198 else rnd.randrange(0x7000))
    struct.pack_into('>I', nodes, 8 * order[199] + 4, 0x7777)
    at = BASE + 4 * n_main
    for w, _ in progs: funcs.append(at); at += 4 * len(w)
    ctl_at = at; ctl, want, table = control(ctl_at); at += 4 * len(ctl); flows = [flow(rnd, a.part == 2) for _ in range(a.flows)]; flow_at = []; dump_at = at; at += 4 * len(DUMP)
    one_at = at; at += 4 * len(LOAD_ALL); one_fns = []
    for w in ones: one_fns.append(at); at += 8
    save_at = at; at += 4 * len(SAVE_ALL)
    for w, s in flows: flow_at.append(at + 4 * s); at += 4 * len(w)
    # the interrupt handlers live in low memory, as the console's do; they are never translated
    mw = main_words; mw += load_imm(1, 0x81000000) + load_imm(14, DATA)
    for k, v in enumerate(GQR): mw += load_imm(3, v) + [spr(MTSPR, 3, 912 + k)]
    mw += [X(31, 3, 0, 0, 83), D(24, 3, 3, 0x2000), X(31, 3, 0, 0, 146)]
    for k, f in enumerate(funcs):
        # fresh data, then the function, then its results copied out
        here = BASE + 4 * len(mw); src = load_imm(4, DATA + 0x3000) + load_imm(5, DATA) + load_imm(0, 0x400) + [spr(MTSPR, 0, 9), D(14, 4, 4, -4), D(14, 5, 5, -4), D(33, 6, 4, 4), D(37, 6, 5, 4), 16 << 26 | 16 << 21 | (-8 & 0xfffc)]
        mw += src; here = BASE + 4 * len(mw); mw.append(b_(here, f, 1))
        mw += load_imm(4, OUT) + load_imm(5, OUT + 0x1000 + k * 0x200) + load_imm(0, 0x80) + [spr(MTSPR, 0, 9), D(14, 4, 4, -4), D(14, 5, 5, -4), D(33, 6, 4, 4), D(37, 6, 5, 4), 16 << 26 | 16 << 21 | (-8 & 0xfffc)]
        mw += load_imm(4, DATA) + load_imm(5, OUT + 0x100000 + k * 0x1000) + load_imm(0, 0x400) + [spr(MTSPR, 0, 9), D(14, 4, 4, -4), D(14, 5, 5, -4), D(33, 6, 4, 4), D(37, 6, 5, 4), 16 << 26 | 16 << 21 | (-8 & 0xfffc)]
    here = BASE + 4 * len(mw); mw.append(b_(here, ctl_at, 1)); mw += load_imm(4, OUT + 0x800) + [D(36, 3, 4, 0)]
    for k, f in enumerate(flow_at):
        mw += load_imm(14, DATA) + load_imm(15, rnd.randrange(0, 512)) + [D(32, r, 14, 0x10 * k % 0x200 + 4 * r) for r in range(3, 11)] + [D(48, r, 14, 0x400 + 4 * (r + k) % 0x100) for r in range(1, 12)]; here = BASE + 4 * len(mw); mw.append(b_(here, f, 1)); mw += load_imm(12, FLOWS + 0x200 * k); here = BASE + 4 * len(mw); mw.append(b_(here, dump_at, 1))
    for k, f in enumerate(one_fns):
        mw += load_imm(12, EVERY + 0x200 * (k % 64)); here = BASE + 4 * len(mw); mw.append(b_(here, one_at, 1)); here = BASE + 4 * len(mw); mw.append(b_(here, f, 1)); mw += load_imm(12, EVERY_OUT + 0x300 * k); here = BASE + 4 * len(mw); mw.append(b_(here, save_at, 1))
    mw += load_imm(14, DATA)
    # a decrementer interrupt inside a loop: the handler adds one to a counter; the loop's own sum must not notice
    mw += load_imm(3, 2000) + [spr(MTSPR, 3, 22), X(31, 3, 0, 0, 83), D(24, 3, 3, 0x8000), X(31, 3, 0, 0, 146)] + load_imm(0, 60000) + [spr(MTSPR, 0, 9)] + load_imm(6, 0) + [D(14, 6, 6, 3), D(26, 6, 6, 1), 16 << 26 | 16 << 21 | (-8 & 0xfffc)] + load_imm(4, OUT + 0x804) + [D(36, 6, 4, 0), X(31, 3, 0, 0, 83), M(21, 3, 3, 0, 17, 15), X(31, 3, 0, 0, 146)]
    # the floating-point unit off: the next use of it must trap (the handler turns it on and counts)
    mw += [X(31, 3, 0, 0, 83), M(21, 3, 3, 0, 19, 17), X(31, 3, 0, 0, 146), 18 << 26 | 4, D(48, 1, 14, 0x404), A(59, 1, 1, 1, 0, 21)] + load_imm(4, OUT + 0x80c) + [D(52, 1, 4, 0)]
    # a loop that waits for the interrupt to change a word; then the same kind of loop that is not a wait: along a list, from the first node to the node after the last, in three shapes
    BNE = 16 << 26 | 4 << 21 | 2 << 16; back = lambda n: BNE | (-4 * n & 0xfffc); ticks = lambda d: spr(31 << 26 | 371 << 1, d, 268)
    mw += load_imm(4, OUT) + [D(32, 5, 4, 0x808), D(14, 5, 5, 1)] + load_imm(3, 2000) + [spr(MTSPR, 3, 22), X(31, 3, 0, 0, 83), D(24, 3, 3, 0x8000), X(31, 3, 0, 0, 146), D(32, 6, 4, 0x808), X(31, 0, 6, 5, 32), back(2), D(36, 6, 4, 0x814), X(31, 3, 0, 0, 83), M(21, 3, 3, 0, 17, 15), X(31, 3, 0, 0, 146)]
    head = load_imm(6, DATA + LIST + 8 * order[0])
    mw += head + [D(14, 7, 0, 0), ticks(8)] + [X(31, 6, 7, 6, 444), D(32, 6, 6, 0), D(10, 0, 6, 0), back(3), ticks(9), X(31, 9, 8, 9, 40), D(36, 9, 4, 0x818), D(36, 7, 4, 0x81c)]       # the node before the last one
    mw += head + [ticks(8)] + [D(32, 6, 6, 0), D(32, 7, 6, 4), D(10, 0, 7, 0x7777), back(3), ticks(9), X(31, 9, 8, 9, 40), D(36, 9, 4, 0x820), D(36, 6, 4, 0x824)]             # until a node holds a number
    mw += head + [ticks(8)] + [D(32, 7, 6, 0), X(31, 7, 6, 7, 444), D(32, 7, 7, 4), D(10, 0, 7, 0x7777), back(4), ticks(9), X(31, 9, 8, 9, 40), D(36, 9, 4, 0x828), D(36, 6, 4, 0x82c)]
    # the display's interrupt, 36 cycles into every frame, looked for between stretches of 400 instructions over four frames
    stretch = [D(14, 8, 8, 1)] * 400 + [D(32, 6, 11, 0), D(11, 0, 6, 0), 16 << 26 | 4 << 21 | 12, D(36, 7, 11, 0), D(14, 10, 10, 1)]
    mw += load_imm(11, 0xcc002034) + load_imm(7, 0x10010001) + [D(36, 7, 11, 0), D(14, 10, 0, 0)] + load_imm(0, 160000) + [spr(MTSPR, 0, 9), ticks(9)] + stretch + [16 << 26 | 16 << 21 | (-4 * len(stretch) & 0xfffc), ticks(8), X(31, 9, 9, 8, 40)] + load_imm(4, OUT) + [D(36, 9, 4, 0x830), D(36, 10, 4, 0x834)]
    mw += [X(31, 3, 0, 0, 83), M(21, 3, 3, 0, 19, 17), X(31, 3, 0, 0, 146), 18 << 26 | 4, D(14, 15, 0, 0x404), X(31, 1, 14, 15, 535)] + load_imm(4, OUT) + [D(32, 5, 4, 0x808), D(36, 5, 4, 0x83c), A(59, 1, 1, 1, 0, 21), D(52, 1, 4, 0x838)]      # the same with an indexed load, which must have trapped by the time the next instruction runs
    mw += load_imm(3, 0x600dcafe) + load_imm(4, OUT + 0x810) + [D(36, 3, 4, 0)]; end = BASE + 4 * len(mw); mw.append(b_(end, end))
    if len(mw) > n_main: raise SystemExit('main program too long')
    words = mw + [0x60000000] * (n_main - len(mw)) + [x for w, _ in progs for x in w] + ctl + DUMP + LOAD_ALL + [x for w in ones for x in (w, BLR)] + SAVE_ALL + [x for w, _ in flows for x in w]
    data = DATA_BYTES + bytes(0x1000) + table.ljust(0x1000, b'\0') + DATA_BYTES + bytes(nodes)
    image = {'words': words, 'data': data, 'text': b''.join(struct.pack('>I', w) for w in words)}
    # 0x900 (decrementer): save r3, r4; count at OUT+0x808; restore; rfi.  0x800 (floating point off): set the bit in the saved state, count in the same word's upper half
    dec = [spr(MTSPR, 3, 272), spr(MTSPR, 4, 273)] + [D(15, 4, 0, (OUT & 0x1ffffff) >> 16), D(32, 3, 4, 0x808), D(14, 3, 3, 1), D(36, 3, 4, 0x808)] + load_imm(3, 0x7fffffff) + [spr(MTSPR, 3, 22), spr(MFSPR, 3, 272), spr(MFSPR, 4, 273), 0x4c000064]
    fpu = [spr(MTSPR, 3, 272), spr(MTSPR, 4, 273)] + [D(15, 4, 0, (OUT & 0x1ffffff) >> 16), D(32, 3, 4, 0x808), D(15, 3, 3, 1), D(36, 3, 4, 0x808), spr(MFSPR, 3, 27), D(24, 3, 3, 0x2000), spr(MTSPR, 3, 27), spr(MFSPR, 3, 272), spr(MFSPR, 4, 273), 0x4c000064]
    bad = 0
    def check(what, ok, detail=''):
        nonlocal bad
        if not ok:
            bad += 1
            if bad < 12: print('FAIL', what, detail)
        elif a.v: print('ok  ', what)
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        libs = build(Path(t), image)
        for how, m in libs.items():
            m.put(EVERY, table_of(random.Random(5))); m.put(EVERY_MEM, DATA_BYTES); m.put(0x900, b''.join(struct.pack('>I', w) for w in dec)); m.put(0x800, b''.join(struct.pack('>I', w) for w in fpu)); m.run(150000000)
            check(how + ': ran to its end', m.w(OUT + 0x810) == 0x600dcafe, str(m.stop()))
            for k, (_, c) in enumerate(progs):
                at = OUT + 0x1000 + 0x200 * k
                for r in range(3, 11): check('%s program %d r%d' % (how, k, r), m.w(at + 4 * r) == c.r[r], '%08x, expected %08x' % (m.w(at + 4 * r), c.r[r]))
                cr = sum(c.cr[i] << (28 - 4 * i) for i in range(8)); check('%s program %d condition register' % (how, k), m.w(at) == cr, '%08x, expected %08x' % (m.w(at), cr)); check('%s program %d carry' % (how, k), m.w(at + 4) == c.ca, '%d, expected %d' % (m.w(at + 4), c.ca))
                for f in range(1, 12):
                    check('%s program %d f%d' % (how, k, f), fp_same(m.d(at + 0x40 + 8 * f), d2b(c.f[f])), '%016x, expected %016x' % (m.d(at + 0x40 + 8 * f), d2b(c.f[f])))
                    check('%s program %d f%d, second half' % (how, k, f), fp_same(m.d(at + 0xc0 + 8 * f), d2b(c.g[f])), '%016x, expected %016x' % (m.d(at + 0xc0 + 8 * f), d2b(c.g[f])))
                dm = OUT + 0x100000 + k * 0x1000; diff = [o for o in range(0, 0x1000, 4) if m.w(dm + o) != c.ld(DATA + o, 4) and not (0x600 <= o < 0x700 or 0x700 <= o < 0x800) or (m.w(dm + o) != c.ld(DATA + o, 4) and not (b2f(m.w(dm + o)) != b2f(m.w(dm + o)) and b2f(c.ld(DATA + o, 4)) != b2f(c.ld(DATA + o, 4))))]
                check('%s program %d memory' % (how, k), not diff, str([(hex(o), hex(m.w(dm + o)), hex(c.ld(DATA + o, 4))) for o in diff[:3]]))
            check(how + ': loops, calls, jump table, recursion', m.w(OUT + 0x800) == want, '%08x, expected %08x' % (m.w(OUT + 0x800), want))
            v = 0
            for _ in range(60000): v = ((v + 3) & M32) ^ 1
            check(how + ': a loop with an interrupt in it', m.w(OUT + 0x804) == v, '%08x, expected %08x' % (m.w(OUT + 0x804), v)); check(how + ': two decrementer interrupts, two floating-point traps', m.w(OUT + 0x808) == m.w(OUT + 0x83c) == 0x20002, '%08x' % m.w(OUT + 0x808))
            check(how + ': a loop that waits for an interrupt ends with it', m.w(OUT + 0x814) == 0x10002, '%08x' % m.w(OUT + 0x814))
            for n, (t_, e, want_) in enumerate(((0x818, 0x81c, order[199]), (0x820, 0x824, order[198]), (0x828, 0x82c, order[198]))):
                check('%s: list walk %d ends where it should' % (how, n), m.w(OUT + e) == DATA + LIST + 8 * want_, '%08x, expected %08x' % (m.w(OUT + e), DATA + LIST + 8 * want_)); check('%s: list walk %d takes the time of its instructions' % (how, n), 20 < m.w(OUT + t_) < 1000, '%d ticks for 200 nodes' % m.w(OUT + t_))
            frames = m.w(OUT + 0x830) * 12 / 16216200; check(how + ': the display\'s interrupt comes once a frame', 3.5 < frames < 6 and abs(m.w(OUT + 0x834) - frames) <= 1, '%d in %.2f frames' % (m.w(OUT + 0x834), frames))
            x = b2f(struct.unpack_from('>I', DATA_BYTES, 0x404)[0]); check(how + ': the trapped instruction then ran', m.w(OUT + 0x80c) == m.w(OUT + 0x838) == f2b(sg(x + x)), '%08x and %08x, expected %08x' % (m.w(OUT + 0x80c), m.w(OUT + 0x838), f2b(sg(x + x))))
        a_, b = libs['translated'], libs['interpreted']; nan = lambda v: v & 0x7ff00000 == 0x7ff00000            # (which not-a-number an operation gives is left to the compiler)
        diff = [o for o in range(0x1000, 0x1000 + 0x200 * len(progs), 4) if a_.w(OUT + o) != b.w(OUT + o) and not (nan(a_.w(OUT + (o & ~7))) and nan(b.w(OUT + (o & ~7))))]; check('translated and interpreted leave the same', not diff, str([(hex(o), hex(a_.w(OUT + o)), hex(b.w(OUT + o))) for o in diff[:4]]))
        diff = [o for o in range(0, 0x200 * a.flows, 4) if a_.w(FLOWS + o) != b.w(FLOWS + o) and not (o & 0x1ff >= 0x40 and nan(a_.w(FLOWS + (o & ~7))) and nan(b.w(FLOWS + (o & ~7))))]; check('random flows: translated and interpreted leave the same', not diff, '%d flows differ; %s' % (len({o >> 9 for o in diff}), [(o >> 9, hex(o & 0x1ff), hex(a_.w(FLOWS + o)), hex(b.w(FLOWS + o))) for o in diff[:4]])); check('random flows left something', sum(b.w(FLOWS + 0x200 * k + 12) != 0 for k in range(a.flows)) > a.flows // 2)
        diff = [o for o in range(0, 0x300 * len(ones), 4) if a_.w(EVERY_OUT + o) != b.w(EVERY_OUT + o) and not (o % 0x300 >= 0x100 and nan(a_.w(EVERY_OUT + (o & ~7))) and nan(b.w(EVERY_OUT + (o & ~7))))]; which = sorted({o // 0x300 for o in diff}); check('every instruction: translated and interpreted leave the same', not diff, '%d differ; %s' % (len(which), [(hex(ones[k]), hex(next(o for o in diff if o // 0x300 == k) % 0x300), hex(a_.w(EVERY_OUT + next(o for o in diff if o // 0x300 == k))), hex(b.w(EVERY_OUT + next(o for o in diff if o // 0x300 == k)))) for k in which[:8]]))
        diff = [o for o in range(0, 0x1000, 4) if a_.w(DATA + o) != b.w(DATA + o)]; diff += [o for o in range(0, 0x1000, 4) if a_.w(EVERY_MEM + o) != b.w(EVERY_MEM + o)]; check('and in memory', not diff, str([hex(o) for o in diff[:6]]))
    print('GameCube processor, %s: %d programs of %d instructions and %d of one, %d flows, %d single instructions of every kind, %s' % (['', 'conditions not carried', 'conditions carried'][a.part], a.programs, a.length, a.short, a.flows, len(ones), 'all checks passed' if not bad else '%d checks FAILED' % bad)); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
