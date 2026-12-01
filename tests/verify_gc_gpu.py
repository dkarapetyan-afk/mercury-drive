"""GameCube graphics: the page's WebGPU drawing against the software renderer, and both against known answers. No game is involved.

Scenes of random triangles are made here as the bytes a program would write to the graphics port (texture
combiners of one to four stages with textures in every format, palettes, blending, depth tests, alpha tests,
fog, lights, texture matrices, copies of the frame buffer used as textures, matrix numbers in the vertices).
In every third scene the page's drawing size is changed and changed back half way, which must not show.
They are fed to the devices twice: to a native build, where the core rasterises, and to a WebAssembly build in
a page with web/gc/gpu.js, where the GPU does. Edges may fall a fraction of a pixel differently and filtered
colours by a level or two; the insides must agree. A few scenes have answers worked out here as well.

Needs a C compiler (CC), zig (ZIG) and a Chromium with WebGPU (--browser, or 'default' for Playwright's own); without --browser only the known
answers are checked.
Usage: python3 tests/verify_gc_gpu.py [--browser /path/to/chrome] [--scenes N] [--seed N] [-v]
"""
import argparse, base64, ctypes as C, functools, http.server, json, os, random, struct, subprocess, sys, tempfile, threading
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
BP, XFM, GS, GV, EFBC, EFBZ = 0x8a00, 0x8000, 0x9180, 0x9200, 0x10000, 0x70000
bits = lambda f: struct.unpack('>I', struct.pack('>f', f))[0]
class Fifo:
    def __init__(self): self.b = bytearray(); self.mem = []
    def bp(self, r, v): self.b += struct.pack('>BI', 0x61, r << 24 | v & 0xffffff)
    def cp(self, r, v): self.b += struct.pack('>BBI', 8, r, v)
    def xf(self, a, *v): self.b += struct.pack('>BHH', 0x10, len(v) - 1, a) + b''.join(struct.pack('>I', x if isinstance(x, int) else bits(x)) for x in v)
    def xfs(self, a, v):
        for k in range(0, len(v), 16): self.xf(a + k, *v[k:k + 16])
    def ram(self, at, data): self.mem.append((at, data))
    def draw(self, prim, vat, verts): self.b += struct.pack('>BH', 0x80 | prim << 3 | vat, len(verts)) + b''.join(verts)
def basics(f, w=640, h=480):
    f.bp(0x20, 342 << 12 | 342); f.bp(0x21, (342 + w - 1) << 12 | (342 + h - 1)); f.bp(0x59, 171 | 171 << 10)
    f.xf(0x101a, w / 2.0, -h / 2.0, 16777215.0, 342.0 + w / 2, 342.0 + h / 2, 16777215.0)
    f.xf(0x1020, 1.0, 0.0, 1.0, 0.0, 1.0, 0.0); f.xf(0x1026, 1)                         # orthographic: x, y in -1..1, z in -1..0
    f.xfs(0, [1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0] * 4); f.xfs(0x400, [1.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0]); f.xfs(0xf0, [1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0])
    f.cp(0x30, 60 << 6 | 60 << 12 | 60 << 18 | 60 << 24); f.cp(0x40, 60 | 60 << 6 | 60 << 12 | 60 << 18)
    f.bp(0x43, 0x40); f.bp(0x40, 0x1f); f.bp(0x41, 0x18); f.bp(0xf3, 0x3f0000); f.bp(0xf1, 0); f.bp(0xf5, 0)
    f.bp(0xf6, 0x4); f.bp(0xf7, 0xe); f.bp(0xf8, 0); f.bp(0xf9, 0xf)                       # swap tables: 0 plain, 1 all red and alpha
    f.xf(0x1009, 1); f.xf(0x100e, 0x401); f.xf(0x1010, 0x401); f.xf(0x1012, 0)
def texture_bytes(rnd, fmt, w, h):
    bw, bh, size = {0: (8, 8, 32), 1: (8, 4, 32), 2: (8, 4, 32), 3: (4, 4, 32), 4: (4, 4, 32), 5: (4, 4, 32), 6: (4, 4, 64), 8: (8, 8, 32), 9: (8, 4, 32), 14: (8, 8, 32)}[fmt]
    n = ((w + bw - 1) // bw) * ((h + bh - 1) // bh) * size; style = rnd.randrange(3)
    if style == 0: return bytes(rnd.getrandbits(8) for _ in range(n))
    a = bytes(rnd.getrandbits(8) for _ in range(32)); return (a * (n // 32 + 1))[:n] if style == 1 else bytes((k * 7 // 3 + rnd.getrandbits(3)) & 255 for k in range(n))
def set_texture(f, rnd, unit, fmt, w, h, addr, linear, wrap):
    b = 0x80 + unit if unit < 4 else 0x9c + unit
    f.bp(b, wrap | wrap << 2 | (0x10 | 0x80 if linear else 0)); f.bp(b + 4, 0); f.bp(b + 8, (w - 1) | (h - 1) << 10 | fmt << 20); f.bp(b + 20, addr >> 5)
    if fmt in (8, 9): pal = rnd.randrange(3); t = 0x400000 + unit * 0x400; f.ram(t, bytes(rnd.getrandbits(8) for _ in range(512))); f.bp(0x64, t >> 5); f.bp(0x65, (0x80 + unit * 2) | 16 << 10); f.bp(b + 24, (0x80 + unit * 2) | pal << 10)
def scene(seed):
    rnd = random.Random(seed); f = Fifo(); basics(f)
    f.bp(0x4f, rnd.getrandbits(8) | 0xff00); f.bp(0x50, rnd.getrandbits(16)); f.bp(0x51, 0xffffff)
    f.bp(0x49, 0); f.bp(0x4a, 639 | 479 << 10); f.bp(0x4b, 0x500000 >> 5); f.bp(0x4d, 40); f.bp(0x4e, 256); f.bp(0x52, 0x4803)          # a first copy clears
    fmts = [0, 1, 2, 3, 4, 5, 6, 8, 9, 14]; copy = rnd.random() < .25
    if copy:                                             # something drawn, copied, and used as a texture afterwards
        f.bp(0, 0x10 | 0 << 10); f.bp(0x28, 0 << 7); f.bp(0xc0, 0x8fffa); f.bp(0xc1, 0x8ffd0); f.xf(0x103f, 0); f.cp(0x50, 1 << 9 | 1 << 13); f.cp(0x60, 0); f.cp(0x70, 1 | 4 << 1 | 1 << 13 | 5 << 14)
        for _ in range(6): f.draw(2, 0, [struct.pack('>fffI', rnd.uniform(-1, -.2), rnd.uniform(.0, 1), -.5, rnd.getrandbits(32) | 255) for _ in range(3)])
        f.bp(0x49, 0); f.bp(0x4a, 127 | 127 << 10); f.bp(0x4b, 0x480000 >> 5); fm = rnd.choice([4, 5, 6, 0]); f.bp(0x4d, {4: 32, 5: 32, 6: 64, 0: 16}[fm]); f.bp(0x52, 0x800 | (fm >> 3 & 1 | (fm & 7) << 1) << 3); f.bp(0x66, 0)
    for d in range(rnd.randrange(4, 9)):
        n = rnd.randrange(1, 5); gens = rnd.randrange(1, 4); persp = rnd.random() < .5
        use_nrm = rnd.random() < .5; mtx = rnd.random() < .3; two = rnd.random() < .3
        f.bp(0, gens | (2 if two else 1) << 4 | (n - 1) << 10 | rnd.choice([0, 0, 1, 2]) << 14); f.xf(0x1009, 2 if two else 1); f.xf(0x103f, gens)
        proj = rnd.random() < .3
        for k in range(gens): f.xf(0x1040 + k, (rnd.choice([0x280, 0x280, 0x300]) if k else 0x280) | (2 if proj else 0)); s = rnd.choice([16, 32, 64]); f.bp(0x30 + 2 * k, s - 1); f.bp(0x31 + 2 * k, s - 1)
        ang = rnd.uniform(0, 6.28); c, s = np.cos(ang), np.sin(ang); sc = rnd.uniform(.5, 2)
        f.xfs(0xf0, [float(c * sc), float(-s * sc), 0.0, rnd.uniform(-1, 1), float(s * sc), float(c * sc), 0.0, rnd.uniform(-1, 1)] + ([rnd.uniform(-.2, .2), rnd.uniform(-.2, .2), 1.0, 0.0] if proj else [0.0, 0.0, 1.0, 0.0]))
        if persp: f.xf(0x1020, 1.0, 0.0, 1.0, 0.0, -0.1, -1.1); f.xf(0x1026, 0)
        else: f.xf(0x1020, 1.0, 0.0, 1.0, 0.0, 1.0, 0.0); f.xf(0x1026, 1)
        if rnd.random() < .5:                            # lit: two lights
            for l in range(2): f.xfs(0x600 + 16 * l, [0, 0, 0, rnd.getrandbits(32)] + [rnd.choice([1.0, 0.5]), rnd.choice([0.0, 0.5]), 0.0, 1.0, rnd.choice([0.0, 0.1]), 0.0] + [rnd.uniform(-5, 5), rnd.uniform(-5, 5), rnd.uniform(1, 6), 0.0, 0.0, 1.0])
            ctl = 2 | rnd.randrange(1, 4) << 2 | rnd.randrange(2) | rnd.randrange(2) << 6 | rnd.choice([0, 2, 1]) << 7 | rnd.choice([0, 2, 3]) << 9
        else: ctl = rnd.randrange(2) | 0x400
        f.xf(0x100a, rnd.getrandbits(32), rnd.getrandbits(32), rnd.getrandbits(32), rnd.getrandbits(32)); f.xf(0x100e, ctl, 0x401, ctl if rnd.random() < .5 else 0x401, 0x401)
        for u in range(n):
            if copy and u == 0: set_texture(f, rnd, 0, {4: 4, 5: 5, 6: 6, 0: 0}[fm], 128, 128, 0x480000, rnd.random() < .5, rnd.randrange(3)); continue
            fmt = rnd.choice(fmts); w = rnd.choice([16, 32, 64]); h = rnd.choice([16, 32, 64]); at = 0x200000 + (d * 8 + u) * 0x8000; f.ram(at, texture_bytes(rnd, fmt, w, h)); set_texture(f, rnd, u, fmt, w, h, at, rnd.random() < .5, rnd.randrange(3))
        f.bp(0x66, 0)
        wide = 11 if rnd.random() < .3 else 8                # (the registers hold -1024..1023, and their low eight bits are what is blended)
        for k in range(4): f.bp(0xe0 + 2 * k, (rnd.getrandbits(wide)) | rnd.getrandbits(wide) << 12); f.bp(0xe1 + 2 * k, rnd.getrandbits(wide) | rnd.getrandbits(wide) << 12); f.bp(0xe0 + 2 * k, 0x800000 | rnd.getrandbits(8) | rnd.getrandbits(8) << 12); f.bp(0xe1 + 2 * k, 0x800000 | rnd.getrandbits(8) | rnd.getrandbits(8) << 12)
        order = []
        for k in range(n):
            same = k and rnd.random() < .25                  # (the texel of an earlier stage once more)
            order.append((order[0] & 0x3f if same else k | rnd.randrange(gens) << 3) | 0x40 | rnd.choice([0, 0, 1 if two else 0, 7]) << 7); comp = rnd.random() < .12
            inp = lambda: rnd.choice([15, 8, 10, 0, 14, 12, 2, 4, 9, 11, 6, 13]); ain = lambda: rnd.choice([7, 4, 5, 0, 6, 1])
            f.bp(0xc0 + 2 * k, inp() | inp() << 4 | inp() << 8 | inp() << 12 | (3 if comp else rnd.choice([0, 0, 1, 2])) << 16 | rnd.randrange(2) << 18 | (rnd.random() >= .2) << 19 | rnd.choice([0, 0, 1, 2, 3]) << 20 | (0 if k == n - 1 else rnd.randrange(4)) << 22)
            f.bp(0xc1 + 2 * k, rnd.choice([0, 0, 1]) | rnd.choice([0, 0, 1]) << 2 | ain() << 4 | ain() << 7 | ain() << 10 | ain() << 13 | rnd.choice([0, 0, 1]) << 16 | rnd.choice([0, 0, 1]) << 18 | (rnd.random() >= .2) << 19 | rnd.choice([0, 0, 1, 3]) << 20 | (0 if k == n - 1 else rnd.randrange(4)) << 22)
        for k in range(0, n, 2): f.bp(0x28 + k // 2, order[k] | (order[k + 1] << 12 if k + 1 < n else 0))
        for k in range(0, n, 2): f.bp(0xf6 + k // 2, [4, 0xe][k // 2] | rnd.choice([0, 3, 12, 14, 20, 28]) << 4 | rnd.choice([0, 5, 28, 31]) << 9 | rnd.choice([0, 13, 17]) << 14 | rnd.choice([1, 29]) << 19)
        f.bp(0x40, rnd.choice([0x17, 0x17, 0x1f, 0x13, 0x07])); bl = rnd.choice([0x18, 0x18, 0x18 | 1 | 4 << 8 | 5 << 5, 0x18 | 1 | 1 << 8 | 1 << 5, 0x18 | 1 | 4 << 8 | 1 << 5, 0x18 | 1 | 2 << 8 | 0 << 5, 0x18 | 1 | 0x800, 0x08]); f.bp(0x41, bl)
        at = rnd.choice([0x3f0000, 0x3f0000, rnd.getrandbits(8) | 6 << 16 | 7 << 19 | 0 << 22, rnd.getrandbits(8) | rnd.getrandbits(8) << 8 | 6 << 16 | 3 << 19 | 1 << 22]); f.bp(0xf3, at); f.bp(0x43, 0x40 if at == 0x3f0000 else 0)      # (with an alpha test the depth is tested after it, as games do: a depth written for a pixel the alpha test then drops is not something a page can ask for)
        if rnd.random() < .3 and not persp: f.bp(0xee, (bits(1.5) >> 12) & 0xfffff); f.bp(0xf1, ((bits(.2) >> 12) & 0x7ffff) | 0x100000 | rnd.choice([2, 4, 5]) << 21); f.bp(0xf2, rnd.getrandbits(24))
        else: f.bp(0xf1, 0)
        f.cp(0x50, (1 if mtx else 0) | 1 << 9 | (1 << 11 if use_nrm else 0) | 1 << 13 | (1 << 15 if two else 0)); f.cp(0x60, sum(1 << 2 * k for k in range(gens))); f.cp(0x70, 1 | 4 << 1 | 3 << 10 | 1 << 13 | 5 << 14 | 1 << 17 | 5 << 18 | 1 << 21 | 4 << 22); f.cp(0x80, 1 | 4 << 1 | 1 << 9 | 4 << 10 | 1 << 31); f.cp(0x90, 0)
        prim = rnd.choice([2, 2, 3, 3, 4, 4, 0, 0, 5, 6, 7]); nv = {2: 12, 3: 10, 4: 8, 0: 12, 5: 12, 6: 9, 7: 12}[prim]; vs = []      # (triangles, strips, fans, quadrilaterals; lines, line strips, points)
        if prim > 4: f.bp(0x22, rnd.randrange(6, 100) | rnd.randrange(6, 200) << 8)
        cx, cy = rnd.uniform(-.7, .7), rnd.uniform(-.7, .7)
        for k in range(nv):
            z = rnd.uniform(1.2, 6); x, y = cx + rnd.uniform(-.6, .6), cy + rnd.uniform(-.6, .6)
            if prim in (3, 4): a = k * (.35 if prim == 4 else .5); x, y = (cx + (.0 if k == 0 else .6 * np.cos(a)), cy + (.0 if k == 0 else .6 * np.sin(a))) if prim == 4 else (cx - .6 + .13 * k, cy + (.3 if k & 1 else -.3))
            p = (x * z, y * z, -z) if persp else (x, y, -z / 8); v = (b'\0' if mtx else b'') + struct.pack('>fff', *map(float, p))
            if use_nrm: m = np.array([rnd.uniform(-1, 1), rnd.uniform(-1, 1), rnd.uniform(.2, 1)]); m /= np.linalg.norm(m); v += struct.pack('>hhh', *[int(q * 16384) for q in m])
            v += struct.pack('>I', rnd.getrandbits(32)) + (struct.pack('>I', rnd.getrandbits(32)) if two else b'')
            for k2 in range(gens): v += struct.pack('>ff', rnd.uniform(-1, 2), rnd.uniform(-1, 2))
            vs.append(v)
        f.draw(prim, 0, vs)
    f.bp(0x49, 0); f.bp(0x4a, 639 | 479 << 10); f.bp(0x4b, 0x500000 >> 5); f.bp(0x4d, 40); f.bp(0x52, 0x4003)                              # shown, not cleared
    f.b += bytes(-len(f.b) % 32) + bytes(32); return f
STUB = '#include "gc_cpu.h"\nconst u32 gc_func_count=0u,gc_text_lo=0u,gc_text_hi=0u;const u32 gc_func_start[1]={0};void (*const gc_func[1])(void)={0};\n'
def build(tmp, wasm):
    sys.path.insert(0, str(ROOT / 'tools')); from gc_translate import interpreter
    (tmp / 'stub.c').write_text(STUB); (tmp / 'interp.c').write_text(interpreter()); src = [str(tmp / 'stub.c'), str(tmp / 'interp.c'), str(ROOT / 'src' / 'generated' / 'gamecube.c'), str(ROOT / 'src' / 'gc_host.c')]; fl = ['-O2', '-fno-strict-aliasing', '-fwrapv', '-ffp-contract=off', '-I' + str(ROOT / 'src')]
    subprocess.run([os.environ.get('CC', 'cc'), *fl, '-fPIC', '-shared', *src, '-lm', '-o', str(tmp / 'dev.so')], check=True)
    if wasm: subprocess.run([os.environ.get('ZIG', 'zig'), 'cc', '-target', 'wasm32-freestanding', '-mcpu=generic+bulk_memory+sign_ext+nontrapping_fptoint', '-nostdlib', '-g0', '-fno-builtin', *fl, '-Wl,--no-entry', '-Wl,--export-memory', '-Wl,-z,stack-size=1048576', *['-Wl,--export=' + n for n in ('gc_clear_all', 'gc_slow_st', 'gc_fifo_flush', 'gc_io_write', 'gc_cells_ptr', 'gc_mem_ptr', 'gc_stop_info')], *src, '-o', str(tmp / 'dev.wasm')], check=True)
class Native:
    def __init__(self, path):
        self.l = l = C.CDLL(str(path)); l.gc_cells_ptr.restype = C.c_void_p; l.gc_mem_ptr.restype = C.c_void_p; l.gc_io_write.argtypes = [C.c_int64] * 3; l.gc_stop_info.restype = C.c_uint32
        self.cells = np.ctypeslib.as_array((C.c_uint32 * 0x900000).from_address(l.gc_cells_ptr())); self.mem = np.ctypeslib.as_array((C.c_uint32 * (0x4000000 // 4)).from_address(l.gc_mem_ptr()))
    def run(self, f):
        l = self.l; l.gc_clear_all(); l.gc_io_write(2, 2, 0x10)
        for at, d in f.mem: d += bytes(-len(d) % 4); self.mem[at >> 2:(at + len(d)) >> 2] = np.frombuffer(d, '>u4')
        for k in range(0, len(f.b) // 4 * 4, 4): l.gc_slow_st(0xcc008000, 4, int.from_bytes(f.b[k:k + 4], 'big'))
        l.gc_fifo_flush(); e = self.cells[EFBC:EFBC + 640 * 480].reshape(480, 640); return np.stack([e >> 24, e >> 16 & 255, e >> 8 & 255], -1).astype(np.uint8), [hex(l.gc_stop_info(k)) for k in range(3)]
def known(nat, check):
    """Pictures whose colours can be worked out by hand."""
    def one(setup, at=(320, 240), **kw):
        f = Fifo(); basics(f); f.bp(0x4f, 0xff10); f.bp(0x50, 0x2030); f.bp(0x51, 0xffffff); f.bp(0x49, 0); f.bp(0x4a, 639 | 479 << 10); f.bp(0x4b, 0x500000 >> 5); f.bp(0x4d, 40); f.bp(0x4e, 256); f.bp(0x52, 0x4803)
        f.bp(0, 0x10); f.bp(0x28, 0); f.bp(0xc0, 0x8fffa); f.bp(0xc1, 0x8ffd0); f.xf(0x103f, 0); f.cp(0x50, 1 << 9 | 1 << 13); f.cp(0x60, 0); f.cp(0x70, 1 | 4 << 1 | 1 << 13 | 5 << 14); setup(f); f.b += bytes(-len(f.b) % 32) + bytes(32); p, stop = nat.run(f); return tuple(int(x) for x in p[at[1], at[0]]), p
    quad = lambda c, z=-.5, s=.5: [struct.pack('>fffI', x, y, z, c) for x, y in ((-s, s), (s, s), (s, -s), (-s, -s))]
    v, p = one(lambda f: None); check('a copy clears to its colour', v == (0x10, 0x20, 0x30), str(v))
    v, p = one(lambda f: f.draw(0, 0, quad(0x40a0c0ff))); check('a plain quadrilateral', v == (0x40, 0xa0, 0xc0) and tuple(p[10, 10]) == (0x10, 0x20, 0x30), str(v)); n = int((p == (0x40, 0xa0, 0xc0)).all(-1).sum()); check('it covers exactly its pixels', n == 320 * 240, str(n))
    v, _ = one(lambda f: (f.draw(0, 0, quad(0xff0000ff, -.4)), f.bp(0x40, 0x13), f.draw(0, 0, quad(0x00ff00ff, -.3)), f.draw(0, 0, quad(0x0000ffff, -.6)))); check('depth test: less', v == (0, 0, 255), str(v))
    v, _ = one(lambda f: (f.draw(0, 0, quad(0x204060ff)), f.bp(0x41, 0x18 | 1 | 4 << 8 | 5 << 5), f.draw(0, 0, quad(0xff000080)))); w = ((255 * 129 + 0x20 * 127) >> 8, (0x40 * 127) >> 8, (0x60 * 127) >> 8); check('blending by the source alpha', v == w, '%s, expected %s' % (v, w))
    v, _ = one(lambda f: (f.bp(0xf3, 0x80 | 6 << 16 | 7 << 19), f.draw(0, 0, quad(0xffffff7f)))); check('alpha test: not enough', v == (0x10, 0x20, 0x30), str(v))
    v, _ = one(lambda f: (f.bp(0xe2, 0x7ff), f.bp(0xe3, 0), f.bp(0xc0, 2 << 12 | 15 << 8 | 15 << 4 | 2 | 1 << 19), f.draw(0, 0, quad(0x808080ff)))); check('a combiner register below zero', v[0] == 254, str(v))
    v, _ = one(lambda f: (f.bp(0, 0x10 | 2 << 14), f.draw(0, 0, quad(0xffffffff)))); check('culling one side', v == (0x10, 0x20, 0x30), str(v)); u, _ = one(lambda f: (f.bp(0, 0x10 | 1 << 14), f.draw(0, 0, quad(0xffffffff)))); check('and not the other', u == (255, 255, 255), str(u))
    f9 = lambda f: (f.ram(0x300000, bytes([0x12] * 32 + [0x34] * 32)), set_texture(f, random.Random(1), 0, 1, 16, 4, 0x300000, False, 0), f.bp(0x66, 0), f.bp(0, 0x11), f.bp(0x28, 0x40), f.bp(0xc0, 0x8fff8), f.xf(0x103f, 1), f.xf(0x1040, 0x280), f.bp(0x30, 15), f.bp(0x31, 3), f.cp(0x60, 1), f.cp(0x70, 1 | 4 << 1 | 1 << 13 | 5 << 14 | 1 << 21 | 4 << 22), f.draw(0, 0, [q + struct.pack('>ff', s, t) for q, (s, t) in zip(quad(0xffffffff), ((0, 0), (1, 0), (1, 1), (0, 1)))]))
    v, p = one(f9); check('an eight-bit texture', tuple(p[240, 200]) == (0x12,) * 3 and tuple(p[240, 440]) == (0x34,) * 3, str((tuple(p[240, 200]), tuple(p[240, 440]))))
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--browser'); ap.add_argument('--scenes', type=int, default=24); ap.add_argument('--seed', type=int, default=1); ap.add_argument('--keep'); ap.add_argument('-v', action='store_true'); a = ap.parse_args(); bad = 0
    def check(what, ok, detail=''):
        nonlocal bad
        if not ok: bad += 1; print('FAIL', what, detail)
        elif a.v: print('ok  ', what, detail)
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t:
        tmp = Path(t); build(tmp, bool(a.browser)); nat = Native(tmp / 'dev.so'); known(nat, check); scenes = [scene(a.seed * 1000 + k) for k in range(a.scenes)]; pics = []
        for k, f in enumerate(scenes):
            p, stop = nat.run(f); pics.append(p); check('scene %d runs' % k, stop[0] == '0x0', str(stop))
        if a.browser:
            from playwright.sync_api import sync_playwright
            (tmp / 'page.html').write_text('<!doctype html><script>' + (ROOT / 'web' / 'gc' / 'gpu.js').read_text() + '</script>')
            class H(http.server.SimpleHTTPRequestHandler):
                def log_message(self, *x): pass
            srv = http.server.ThreadingHTTPServer(('127.0.0.1', 0), functools.partial(H, directory=str(tmp))); threading.Thread(target=srv.serve_forever, daemon=True).start()
            with sync_playwright() as p:
                b = p.chromium.launch(executable_path=None if a.browser == 'default' else a.browser, headless=True, args=['--no-sandbox', '--disable-dev-shm-usage', '--enable-unsafe-webgpu', '--enable-features=Vulkan', '--use-webgpu-adapter=swiftshader']); pg = b.new_page(); pg.set_default_timeout(300000); pg.goto('http://127.0.0.1:%d/page.html' % srv.server_port)
                pg.evaluate("""async()=>{const i=await WebAssembly.instantiate(await(await fetch('dev.wasm')).arrayBuffer(),{env:{gc_host_draw:(m,v,vn,x,n)=>window.gpu.draw(m,v,vn,x,n),gc_host_copy:r=>window.gpu.copy(r>>>0),gc_host_disc:()=>0}});const e=window.ex=i.instance.exports;window.cells=new Uint32Array(e.memory.buffer,e.gc_cells_ptr(),0x900000);window.mem=new Uint32Array(e.memory.buffer,e.gc_mem_ptr(),0x1000000);
                  window.run=async(fifo,ram,change)=>{e.gc_clear_all();window.gpu=await gcGpuCreate(null,cells,{});cells[0x9180+63]=1;e.gc_io_write(2n,2n,16n);const dec=s=>Uint8Array.from(atob(s),c=>c.charCodeAt(0));for(const [at,s] of ram){const d=dec(s);for(let k=0;k+3<d.length;k+=4)mem[(at+k)>>2]=(d[k]<<24|d[k+1]<<16|d[k+2]<<8|d[k+3])>>>0}const b=dec(fifo);gpu.field();for(let k=0;k+3<b.length;k+=4){if(change&&k===((b.length>>1)&~3)){e.gc_fifo_flush();gpu.resize(2);gpu.resize(1)}e.gc_slow_st(0xcc008000,4,(b[k]<<24|b[k+1]<<16|b[k+2]<<8|b[k+3])|0)}e.gc_fifo_flush();const g=await gpu.grab();let s='';for(let k=0;k<g.data.length;k+=32768)s+=String.fromCharCode.apply(null,g.data.subarray(k,k+32768));const r=[g.w,g.h,btoa(s),gpu.errors.slice(0,2)];gpu.device.destroy();return r}}""")
                worst = 0; total = 0
                for k, f in enumerate(scenes):
                    w, h, s, err = pg.evaluate('([f,m,c])=>run(f,m,c)', [base64.b64encode(bytes(f.b)).decode(), [[at, base64.b64encode(d + bytes(-len(d) % 4)).decode()] for at, d in f.mem], k % 3 == 2]); q = np.frombuffer(base64.b64decode(s), np.uint8).reshape(h, w, 4)[:, :, :3]; d = np.abs(pics[k].astype(int) - q).max(-1); off = float((d > 12).mean()); worst = max(worst, off); total += 1
                    check('scene %d: the GPU reports no error' % k, not err, str(err)); check('scene %d: pictures agree' % k, off < .015 and float(np.median(d)) <= 2, '%.2f%% of pixels off by more than 12, median %g' % (100 * off, np.median(d)))
                    if a.keep: np.save(a.keep + '/%d_sw.npy' % k, pics[k]); np.save(a.keep + '/%d_gpu.npy' % k, q)
                b.close(); print('scenes compared: %d, worst share of pixels off by more than 12 levels: %.2f%%' % (total, 100 * worst))
    print('GameCube graphics: %s' % ('all checks passed' if not bad else '%d checks FAILED' % bad)); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
