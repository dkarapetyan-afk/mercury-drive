"""GameCube disc images and devices. No game is involved.

  Disc images made here (plain, CISO, and RVZ with zstd chunks, stored chunks and regenerated padding) must
  read the same at random places through tools/gc_disc.py and through the page's web/gc/disc.js (run by Node).
  The memory card is driven byte by byte over the expansion interface: identity, status, the formatted card's
  checksums, a page written and read back, a sector erased, the completion interrupt.
  The controller, the settings memory, the disc drive, the picture's interrupts and the sound DMA answer as
  documented. A voice of the mixer plays 16-bit, 8-bit and ADPCM samples worked out here, at its own rate,
  through a loop and to its end.

Needs a C compiler (CC), the zstd library, and node for the page's reader (skipped with a note without it).
Usage: python3 tests/verify_gc_devices.py [-v]
"""
import argparse, ctypes as C, ctypes.util, os, random, shutil, struct, subprocess, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]; sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from gc_disc import GameCubeDisc, junk
import verify_gc_gpu as G
CH = 0x20000
def compress(b):
    z = C.CDLL(ctypes.util.find_library('zstd') or 'libzstd.so.1'); z.ZSTD_compressBound.restype = z.ZSTD_compress.restype = C.c_size_t; z.ZSTD_compress.argtypes = [C.c_void_p, C.c_size_t, C.c_char_p, C.c_size_t, C.c_int]
    n = z.ZSTD_compressBound(C.c_size_t(len(b))); out = C.create_string_buffer(n); m = z.ZSTD_compress(out, n, b, len(b), 19); return out.raw[:m]
def image(rnd, size=CH * 20 + 12345):
    d = bytearray(size); d[:6] = b'TESTGC'; d[7] = 1; d[0x1c:0x20] = b'\xc2\x33\x9f\x3d'; words = [bytes(rnd.getrandbits(8) for _ in range(rnd.randrange(3, 40))) for _ in range(60)]; p = 0x440; pads = []
    while p < size:
        n = min(size - p, rnd.randrange(200, 90000)); k = rnd.randrange(4)
        if k == 0: d[p:p + n] = bytes(rnd.getrandbits(8) for _ in range(n))
        elif k == 1:
            t = bytearray()
            while len(t) < n: t += rnd.choice(words)
            d[p:p + n] = t[:n]
        elif k == 2:
            seed = bytes(rnd.getrandbits(8) for _ in range(68)); at = p
            while at < p + n:                             # the generator starts again at every 32 KB of disc
                m = min(p + n - at, 0x8000 - at % 0x8000, CH - at % CH); d[at:at + m] = junk(seed, at % 0x8000, m); pads.append((at, m, seed)); at += m
        p += n
    return bytes(d), pads
def rvz(d, pads):
    chunks = []; body = bytearray()
    for c in range(0, len(d), CH):
        raw = d[c:c + CH]; mine = [q for q in pads if c <= q[0] < c + CH and q[1] > 200]
        if not any(raw): chunks.append((0, 0, 0)); continue
        packed = 0
        if mine:
            out = bytearray(); at = c
            for s, n, seed in mine:
                if s > at: out += struct.pack('>I', s - at) + d[at:s]
                out += struct.pack('>I', 0x80000000 | n) + seed; at = s + n
            if at < c + len(raw): out += struct.pack('>I', c + len(raw) - at) + d[at:c + len(raw)]
            raw = bytes(out); packed = len(raw)
        z = compress(raw); small = len(z) < len(raw) and c // CH % 5 != 4; b = z if small else raw; chunks.append((len(body), len(b) | (0x80000000 if small else 0), packed)); body += b + bytes(-len(b) % 4)
    head = 0x48 + 0xdc; raws = compress(struct.pack('>QQII', 0x80, len(d) - 0x80, 0, len(chunks))); raw_at = head; groups = len(chunks); grp_at = raw_at + len(raws) + (-len(raws) % 4)
    def table(base): return compress(b''.join(struct.pack('>III', (base + o) >> 2 if s else 0, s, p) for o, s, p in chunks))
    base = grp_at + 12 * groups + 4096; base += -base % 4; gt = table(base)
    disc = struct.pack('>IIiI', 1, 5, 19, CH) + d[:0x80] + struct.pack('>IIQ20s', 0, 48, 0, b'') + struct.pack('>IQIIQI', 1, raw_at, len(raws), groups, grp_at, len(gt)) + bytes(8); disc = disc.ljust(0xdc, b'\0')
    h = b'RVZ\x01' + struct.pack('>III', 0x1000000, 0x30000, 0xdc) + bytes(20) + struct.pack('>QQ', len(d), base + len(body)) + bytes(20)
    return ((h + disc).ljust(raw_at, b'\0') + raws).ljust(grp_at, b'\0') + gt + bytes(base - grp_at - len(gt)) + bytes(body)
def ciso(d, block=0x8000):
    m = bytearray(0x7ff8); out = bytearray()
    for k in range(0, len(d), block):
        b = d[k:k + block].ljust(block, b'\0')
        if any(b): m[k // block] = 1; out += b
    return b'CISO' + struct.pack('<I', block) + bytes(m) + bytes(out)
NODE = r"""
const fs=require('fs'),{gcDiscOpen}=require(process.argv[2]),[,,,file,list]=process.argv;(async()=>{const f=fs.openSync(file,'r'),size=fs.fstatSync(f).size;const d=await gcDiscOpen({size,read:async(o,n)=>{const b=Buffer.alloc(n);fs.readSync(f,b,0,n,o);return new Uint8Array(b.buffer,b.byteOffset,n)}});const out=[];for(const [o,n] of JSON.parse(fs.readFileSync(list)))out.push(Buffer.from(await d.read(o,n)));process.stdout.write(Buffer.concat(out))})();
"""
def discs(tmp, rnd, check):
    d, pads = image(rnd); spots = [(0, 0x440), (0x7f, 3), (CH - 5, 11)] + [(lambda n: (rnd.randrange(0, len(d) - n), n))(rnd.randrange(1, 200000)) for _ in range(40)]; want = b''.join(d[o:o + n] for o, n in spots)
    for name, b in (('plain', d), ('RVZ', rvz(d, pads)), ('CISO', ciso(d))):
        p = tmp / ('disc.' + name); p.write_bytes(b); g = GameCubeDisc(p); check('%s image, the tools\' reader' % name, b''.join(g.read(o, n) for o, n in spots) == want and (g.id, g.revision) == ('TESTGC', 1), '')
        if shutil.which('node'):
            import json
            (tmp / 'spots.json').write_text(json.dumps(spots)); (tmp / 'run.cjs').write_text(NODE); r = subprocess.run(['node', str(tmp / 'run.cjs'), str(ROOT / 'web' / 'gc' / 'disc.js'), str(p), str(tmp / 'spots.json')], capture_output=True); check('%s image, the page\'s reader' % name, r.stdout == want, r.stderr.decode()[-300:])
        else: print('note: node not found, the page\'s reader is not checked')
class Dev:
    def __init__(self, path):
        self.n = G.Native(path); self.l = self.n.l; l = self.l; l.gc_io_read.argtypes = [C.c_int64] * 2; l.gc_io_read.restype = C.c_int64; l.gc_run_until.argtypes = [C.c_int64]; l.gc_time.restype = C.c_int64; l.gc_clear_all()
        self.FN = C.CFUNCTYPE(C.c_int, C.c_uint32, C.c_uint32, C.c_void_p); self.cb = self.FN(self.disc); l.gc_set_disc(self.cb); self.data = b''; self.hold = 0
    def disc(self, o, n, p):
        if self.hold: self.hold -= 1; return 0
        b = self.data[o:o + n]; C.memmove(p, b, len(b)); return 1
    def wr(self, a, v, n=4): self.l.gc_io_write(a, n, v)
    def rd(self, a, n=4): return self.l.gc_io_read(a, n)
    def m8(self, a, n): return b''.join(struct.pack('>I', int(self.n.mem[(a & ~3) + 4 * k >> 2])) for k in range(0, ((a & 3) + n + 3) // 4))[a & 3:][:n]
    def put(self, a, b):
        for k in range(0, len(b), 4): self.n.mem[(a + k) >> 2] = struct.unpack('>I', b[k:k + 4].ljust(4, b'\0'))[0]
    def card(self, cmd, out=b'', n=0):
        """Select the card, send bytes, read n bytes back, deselect."""
        self.wr(0x6800, 0x80); got = b''; b = cmd + out
        for k in range(0, len(b), 4): q = b[k:k + 4]; self.wr(0x6810, int.from_bytes(q.ljust(4, b'\0'), 'big')); self.wr(0x680c, 1 | 1 << 2 | (len(q) - 1) << 4)
        while len(got) < n: m = min(4, n - len(got)); self.wr(0x680c, 1 | 0 << 2 | (m - 1) << 4); got += (self.rd(0x6810) & 0xffffffff).to_bytes(4, 'big')[:m]
        self.wr(0x6800, 0); return got
def devices(tmp, rnd, check):
    G.build(tmp, False); d = Dev(tmp / 'dev.so'); l = d.l; hdr = bytearray(0x2480); hdr[:8] = b'TESTGC\0\1'
    # a disc whose loader returns at once: entry, then three pointers to routines that do nothing
    code = [0x3c808120, 0x60840100, 0x90830000, 0x90830004 & 0, 0x4e800020]
    loader = b''.join(struct.pack('>I', w) for w in ([0x3cc08120, 0x60c60040, 0x90c30000, 0x38c60010, 0x90c40000, 0x38c60010, 0x90c50000, 0x4e800020] + [0x60000000] * 8 + [0x4e800020] * 4 + [0x38600000, 0x4e800020, 0x60000000, 0x60000000] + [0x3c608000, 0x60633100, 0x4e800020, 0x60000000])); struct.pack_into('>III', hdr, 0x2450, 0x81200000, len(loader), 0); d.data = bytes(hdr[:0x2460]) + loader + bytes(0x1000) + bytes(rnd.getrandbits(8) for _ in range(0x20000)); l.gc_boot(); check('the disc\'s loader runs', l.gc_stop_info(0) == 0, str([hex(l.gc_stop_info(k)) for k in range(3)]))
    d.put(0x3100, struct.pack('>I', 0x48000000))                                             # the program: wait for ever
    now = lambda: l.gc_time(); wait = lambda n: l.gc_run_until(C.c_int64(now() + n))
    # ---- memory card
    check('card: present', d.rd(0x6800) & 0x1000 != 0); check('card: identity', d.card(b'\0\0', n=4) == b'\0\0\0\x10', d.card(b'\0\0', n=4).hex()); check('card: status', d.card(b'\x83\0', n=1) == b'\xc1')
    def page(a, n=512):
        out = b''
        for o in range(0, n, 512): x = a + o; out += d.card(b'\x52' + bytes([x >> 17 & 127, x >> 9 & 255, x >> 7 & 3, x & 127]) + bytes(4), n=512)
        return out
    def sums(b): w = struct.unpack('>%dH' % (len(b) // 2), b); return tuple(0 if v == 0xffff else v for v in (sum(w) & 0xffff, sum(x ^ 0xffff for x in w) & 0xffff))
    h = page(0); check('card: the header\'s checksums', sums(h[:0x1fc]) == struct.unpack('>HH', h[0x1fc:0x200]), str((sums(h[:0x1fc]), struct.unpack('>HH', h[0x1fc:0x200])))); t = struct.unpack('>Q', h[12:20])[0]; r = t; ok = True
    for k in range(12): r = ((r * 0x41c64e6d + 0x3039) & (1 << 64) - 1) >> 16; ok &= h[k] == r & 255; r = (((r * 0x41c64e6d + 0x3039) & (1 << 64) - 1) >> 16) & 0x7fff
    check('card: serial number and size', ok and h[32:36] == b'\0\0\0\x10', h[:40].hex())
    for b in (1, 2): q = page(b * 0x2000, 0x2000); check('card: directory %d' % b, sums(q[:0x1ffc]) == struct.unpack('>HH', q[0x1ffc:]) and q[:64] == b'\xff' * 64)
    for b in (3, 4): q = page(b * 0x2000, 0x2000); check('card: block map %d' % b, sums(q[4:]) == struct.unpack('>HH', q[:4]) and struct.unpack('>HH', q[6:10]) == (251, 4))
    data = bytes(rnd.getrandbits(8) for _ in range(128)); d.card(b'\x81\x01'); a = 0x2000 * 9 + 128; d.card(b'\xf2' + bytes([a >> 17 & 127, a >> 9 & 255, a >> 7 & 3, a & 127]), data); check('card: busy after a write', d.card(b'\x83\0', n=1)[0] & 0x80); wait(20000); check('card: ready, with an interrupt', d.card(b'\x83\0', n=1)[0] & 0x81 == 1 and d.rd(0x6800) & 2 != 0, hex(d.rd(0x6800))); d.card(b'\x89'); check('card: the interrupt is cleared', d.rd(0x6800) & 2 == 0); check('card: the page reads back', page(0x2000 * 9)[128:256] == data); d.card(b'\xf1' + bytes([0x2000 * 9 >> 17, 0x2000 * 9 >> 9 & 255])); wait(20000); check('card: a sector is erased', page(0x2000 * 9, 0x2000) == b'\xff' * 0x2000)
    # ---- settings, controller, disc drive, picture
    d.wr(0x6800, 0x100); d.wr(0x6810, 0x20000100); d.wr(0x680c, 1 | 1 << 2 | 3 << 4); s = b''
    for k in range(16): d.wr(0x680c, 1 | 3 << 4); s += (d.rd(0x6810) & 0xffffffff).to_bytes(4, 'big')
    d.wr(0x6800, 0); w = struct.unpack('>4H', s[0xc:0x14]); check('settings: checksums', struct.unpack('>HH', s[:4]) == (sum(w) & 0xffff, sum(x ^ 0xffff for x in w) & 0xffff), s.hex())
    c = d.n.cells; c[0x301:0x308] = [0x1100, 200, 60, 10, 250, 33, 99]; d.wr(0x6480, 0); d.wr(0x6434, 1); wait(60000); check('controller: what it is', d.rd(0x6480) == 0x09000000, hex(d.rd(0x6480))); d.wr(0x6430, 0x80); wait(8200000); check('controller: its report', (d.rd(0x6404) & 0x3fffffff, d.rd(0x6408) & 0xffffffff) == ((0x1180 << 16) | 200 << 8 | 60, 10 << 24 | 250 << 16 | 33 << 8 | 99), hex(d.rd(0x6404)))
    d.wr(0x6008, 0xa8000000); d.wr(0x600c, 0x2800 >> 2); d.wr(0x6010, 0x1000); d.wr(0x6014, 0x300000); d.wr(0x6018, 0x1000); d.wr(0x601c, 3); wait(9000000); check('disc drive: a read', d.m8(0x300000, 0x1000) == d.data[0x2800:0x3800] and d.rd(0x6000) & 0x10 and not d.rd(0x601c) & 1, hex(d.rd(0x6000)))
    d.wr(0x6000, 0x10); d.put(0x310000, b'\x55' * 0x1000); d.hold = 5; d.wr(0x6014, 0x310000); d.wr(0x6018, 0x1000); d.wr(0x601c, 3); wait(9000000); busy = d.rd(0x601c) & 1 and not d.rd(0x6000) & 0x10 and d.m8(0x310000, 16) == b'\x55' * 16; wait(4000000); check('disc drive: busy until the host has the data', busy and d.m8(0x310000, 0x1000) == d.data[0x2800:0x3800] and d.rd(0x6000) & 0x10 and not d.rd(0x601c) & 1, '%s %s' % (busy, hex(d.rd(0x601c))))
    f0 = int(c[0xc0]); t0 = now(); wait(486000000); check('picture: about sixty fields a second', int(c[0xc0]) - f0 in (59, 60), str(int(c[0xc0]) - f0)); d.wr(0x2030, 0x11070001); wait(8200000 * 2); check('picture: its interrupt comes', d.rd(0x2030) & 0x80000000 and d.rd(0x3000) & 0x100, hex(d.rd(0x2030)))
    # ---- sound: the mixer
    pcm = [int(12000 * np.sin(k / 5)) for k in range(400)]; ar = 0x3000000
    def put_ar(a, b): d.put(ar + a, b)
    def voice(fmt, start, end, loop=None, ratio=0x10000, vol=0x8000, coefs=(0,) * 16, pred=0, gain=0x800, env=0x7fff, bits=0):
        p = [0] * 96; p[6] = bits; p[13] = p[15] = vol // 2; p[7] = 1; p[9] = p[11] = vol; p[50] = env; p[55] = 1 if loop is not None else 0; p[56] = fmt; q = loop if loop is not None else 0; p[57], p[58] = q >> 16, q & 0xffff; p[59], p[60] = end >> 16, end & 0xffff; p[61], p[62] = start >> 16, start & 0xffff
        p[63:79] = [x & 0xffff for x in coefs]; p[79] = gain; p[80] = pred; p[83], p[84] = ratio >> 16, ratio & 0xffff; p[90] = pred; return p
    def play(p, frames=1):
        P, L, O, S = 0x10000, 0x20000, 0x30000, 0x40000; d.put(P, struct.pack('>96H', *[x & 0xffff for x in p])); d.put(0x50000, bytes(54)); out = []
        lst = [0, 0, 0x5000 >> 12 and 5, 0]; lst = struct.pack('>HI', 0, 0x50000) + struct.pack('>HI', 2, P) + struct.pack('>H', 3) + struct.pack('>HII', 0xe, S, O) + struct.pack('>H', 0xf); d.put(L, lst)
        for _ in range(frames): d.wr(0x5000, 0xbabe0000 | 32); d.wr(0x5000, L); out += [struct.unpack('>hh', d.m8(O + 4 * k, 4))[::-1] for k in range(160)]; wait(200000)
        return out, struct.unpack('>96H', d.m8(P, 192))
    def program(total):
        # a sound program is told by a checksum: 32 bytes with the one asked for
        b = bytearray(32)
        for k in range(4): b[8 * k] = total >> 8 * k & 255
        d.put(0x70000, bytes(b)); d.wr(0x500a, 1, 2); d.wr(0x500a, 0, 2)
        for m in (0x80f3a001, 0x70000, 0x80f3c002, 0, 0x80f3a002, 32, 0x80f3b002, 0, 0x80f3d001, 0x10): d.wr(0x5000, m)
        return int(c[0x1ec])
    check('sound: the first library\'s program is told', program(0x4e8a8b21) == 0x4e8a8b21, hex(int(c[0x1ec])))
    put_ar(0x1000, struct.pack('>400h', *pcm)); out, p = play(voice(0xa, 0x800, 0x800 + 399)); want = [0, 0, 0, 0] + pcm; got = [x[0] for x in out]; ok = any(all(abs(a - b) <= 2 for a, b in zip(got[8:], want[8 - s + 4:])) for s in range(0, 8)); check('mixer: sixteen-bit samples', ok and out[50][0] == out[50][1], str((got[:8], pcm[:8])))
    out, p = play(voice(0xa, 0x800, 0x800 + 99)); check('mixer: a voice ends', p[7] == 0 and all(x[0] == 0 for x in out[110:]), str((p[7], out[105:115])))
    out, p = play(voice(0xa, 0x800, 0x800 + 31, loop=0x800), 2); g = [x[0] for x in out]; check('mixer: a loop of 32 samples', p[7] == 1 and g[64:96] == g[96:128] == g[128:160] == g[256:288] and any(g[64:96]), str(g[64:72]))
    out, _ = play(voice(0xa, 0x800, 0x800 + 399, vol=0x4000)); check('mixer: half volume', all(abs(2 * a[0] - b) <= 3 for a, b in zip(out[8:], got[8:])))
    out, _ = play(voice(0xa, 0x800, 0x800 + 399, ratio=0x8000)); g = [x[0] for x in out]; check('mixer: half speed', any(all(abs(g[2 * k + 1] - got[k + s]) <= 3 for k in range(10, 60)) for s in range(-4, 5)), str(g[20:30]))
    put_ar(0x4000, bytes((v >> 8) & 255 for v in pcm)); out, _ = play(voice(0x19, 0x4000, 0x4000 + 399, gain=0x100)); check('mixer: eight-bit samples', any(all(abs(out[k][0] - ((pcm[k + s] >> 8) << 8)) <= 2 for k in range(10, 120)) for s in range(-6, 3)))
    coefs = [0, 0, 1800, 0, 3500, -1600, 900, 500] + [0] * 8; frames = bytearray(); dec = []; y1 = y2 = 0
    for k in range(16):
        hd = rnd.randrange(4) << 4 | rnd.randrange(6, 10); nib = [rnd.randrange(16) for _ in range(14)]; frames.append(hd); frames += bytes(nib[i] << 4 | nib[i + 1] for i in range(0, 14, 2))
        for v in nib: s = ((v ^ 8) - 8 << (hd & 15)) + ((0x400 + coefs[2 * (hd >> 4)] * y1 + coefs[2 * (hd >> 4) + 1] * y2) >> 11); s = max(-32768, min(32767, s)); y2, y1 = y1, s; dec.append(s)
    put_ar(0x8000, bytes(frames)); out, _ = play(voice(0, 0x8000 * 2 + 2, 0x8000 * 2 + 16 * 16 - 1, coefs=coefs, pred=frames[0])); g = [x[0] for x in out]; check('mixer: ADPCM', any(all(abs(g[k] - dec[k + s]) <= 2 for k in range(8, 150)) for s in range(-6, 3)), str((g[:12], dec[:12])))
    # ---- a later library: a bit for each bus and side, and the limiter
    check('sound: another program is told', program(0xe2136399) == 0xe2136399); put_ar(0x1000, struct.pack('>400h', *pcm)); both = {}
    for bits in (1, 2, 3, 0x11, 0x22): both[bits] = play(voice(0xa, 0x800, 0x800 + 399, bits=bits))[0]
    loud = lambda q, side: max(abs(x[side]) for x in q[20:]) > 5000; check('mixer: left alone, right alone, both', loud(both[1], 0) and not any(x[1] for x in both[1]) and loud(both[2], 1) and not any(x[0] for x in both[2]) and all(x[0] == x[1] for x in both[3]) and [x[0] for x in both[3]] == [x[0] for x in both[1]], str((both[1][50], both[2][50], both[3][50])))
    def play_list(p, body):
        P, L, O, S = 0x10000, 0x20000, 0x30000, 0x40000; d.put(P, struct.pack('>96H', *[x & 0xffff for x in p])); d.put(0x50000, bytes(54)); d.put(L, struct.pack('>HI', 0, 0x50000) + struct.pack('>HI', 2, P) + struct.pack('>H', 3) + body + struct.pack('>HII', 0xe, S, O) + struct.pack('>H', 0xf)); d.wr(0x5000, 0xbabe0000 | 64); d.wr(0x5000, L); out = [struct.unpack('>hh', d.m8(O + 4 * k, 4))[::-1] for k in range(160)]; wait(200000); return out
    d.put(0x61000, bytes(5760)); d.put(0x63000, bytes(5760)); play_list(voice(0xa, 0x800, 0x800 + 399, bits=0x11), struct.pack('>HII', 4, 0x61000, 0x63000)); aux = struct.unpack('>480i', d.m8(0x61000, 1920)); check('mixer: one side of an auxiliary bus', max(map(abs, aux[20:160])) > 2000 and not any(aux[160:]) and all(abs(2 * a - b[0]) <= 2 for a, b in zip(aux[:160], both[1])), str(aux[40:44]))
    ramps = b''.join(struct.pack('>160H', *[max(0, 32768 - 1000 * (k + 1))] * 160) for k in range(11)) + b''.join(struct.pack('>160H', *[32768 - 500 * (k + 1)] * 160) for k in range(3)); d.put(0x66000, ramps); limit = struct.pack('>HHHI', 0x12, 8000, 3, 0x66000); hot = voice(0xa, 0x800, 0x800 + 399, bits=3); quiet = voice(0xa, 0x800, 0x800 + 399, vol=0x1000, bits=3)
    r = [play_list(hot, limit), play_list(quiet, limit), play_list(quiet, limit), play_list(quiet, limit), play_list(quiet, limit)]; plain = play_list(quiet, b''); ok = all(abs(x[0] - y[0] * 31768 / 32768) <= 2 for x, y in zip(r[0], both[3])); ks = [31268, 31768, 32268, 32768]; check('mixer: the limiter attacks and lets go', ok and all(all(abs(x[0] - y[0] * k / 32768) <= 2 for x, y in zip(q, plain)) for q, k in zip(r[1:], ks)), str([(q[50], plain[50]) for q in r]))
    # ---- sound DMA: what is in memory comes out
    d.put(0x60000, struct.pack('>640h', *[(k * 37) % 20000 - 10000 for k in range(640)])); l.gc_run_until(C.c_int64(now() + 1000)); c[0x3c2] = 0; d.wr(0x6c00, 0x40); d.wr(0x5030, 0x60000); d.wr(0x5036, 0x8000 | 40, 2); wait(486000000 // 100); n = int(c[0x3c2]); a = [int(x) for x in c[0x170000:0x170000 + 300]]; w = struct.unpack('>300I', d.m8(0x60000, 1200)); check('sound DMA: the samples in memory come out', n >= 300 and a == list(w), str((n, a[:4], w[:4])))
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('-v', action='store_true'); a = ap.parse_args(); bad = 0; n = 0
    def check(what, ok, detail=''):
        nonlocal bad, n
        n += 1
        if not ok: bad += 1; print('FAIL', what, detail)
        elif a.v: print('ok  ', what)
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as t: discs(Path(t), random.Random(7), check); devices(Path(t), random.Random(8), check)
    print('GameCube disc images and devices: %s' % ('all %d checks passed' % n if not bad else '%d of %d checks FAILED' % (bad, n))); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
