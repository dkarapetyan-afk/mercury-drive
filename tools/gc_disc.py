"""Read a GameCube disc image: plain (.iso, .gcm), CISO, or RVZ with zstd or stored chunks. GameCubeDisc(path).read(offset, length)."""
import ctypes, ctypes.util, struct
def zstd(data, capacity):
    try:
        from compression import zstd as z
        return z.decompress(data)
    except ImportError: pass
    name = ctypes.util.find_library('zstd') or 'libzstd.so.1'
    try: lib = ctypes.CDLL(name)
    except OSError: raise SystemExit('reading this disc image needs the zstd library (libzstd)')
    lib.ZSTD_decompress.restype = ctypes.c_size_t; lib.ZSTD_decompress.argtypes = [ctypes.c_void_p, ctypes.c_size_t, ctypes.c_char_p, ctypes.c_size_t]; lib.ZSTD_isError.argtypes = [ctypes.c_size_t]
    out = ctypes.create_string_buffer(capacity); n = lib.ZSTD_decompress(out, capacity, data, len(data))
    if lib.ZSTD_isError(n): raise ValueError('damaged zstd data')
    return out.raw[:n]
def junk(seed, skip, n):
    """The padding between files is pseudo-random; an RVZ image keeps its seed."""
    b = list(struct.unpack('>17I', seed)) + [0] * 504
    for i in range(17, 521): b[i] = ((b[i - 17] << 23) ^ (b[i - 16] >> 9) ^ b[i - 1]) & 0xffffffff
    b = [(x & 0xff00ffff) | ((x >> 2) & 0x00ff0000) for x in b]
    def forward():
        for i in range(32): b[i] ^= b[i + 489]
        for i in range(32, 521): b[i] ^= b[i - 32]
    for _ in range(4): forward()
    while skip >= 2084: forward(); skip -= 2084
    out = bytearray(struct.pack('>521I', *b)[skip:])
    while len(out) < n: forward(); out += struct.pack('>521I', *b)
    return bytes(out[:n])
class GameCubeDisc:
    def __init__(self, path):
        self.f = open(path, 'rb'); h = self.f.read(0x48); self.kind = 'ISO'; self.f.seek(0, 2); self.size = self.f.tell(); self.cache = {}
        if h[:4] == b'RVZ\x01':
            self.kind = 'RVZ'; d = self.at(0x48, struct.unpack('>I', h[12:16])[0]); self.size = struct.unpack('>Q', h[0x24:0x2c])[0]
            self.comp, _, self.chunk = struct.unpack('>IiI', d[4:16]); self.head = d[16:144]
            if self.comp not in (0, 5): raise SystemExit('this RVZ uses a compression other than zstd; convert it')
            nr, ro, rs, ng, go, gs = struct.unpack('>IQIIQI', d[0xb4:0xd4]); un = lambda b, n: zstd(b, n) if self.comp == 5 else b
            rt, gt = un(self.at(ro, rs), nr * 24), un(self.at(go, gs), ng * 12)
            self.raw = [struct.unpack('>QQII', rt[k * 24:k * 24 + 24]) for k in range(nr)]; self.groups = [struct.unpack('>III', gt[k * 12:k * 12 + 12]) for k in range(ng)]
        elif h[:4] == b'CISO':
            self.kind = 'CISO'; self.block = struct.unpack('<I', h[4:8])[0]; m = self.at(8, 0x7ff8); o = 0x8000; self.map = []
            for x in m: self.map.append(o if x else -1); o += self.block if x else 0
            self.size = 1459978240
        if self.read(0x1c, 4) != b'\xc2\x33\x9f\x3d': raise SystemExit('not a GameCube disc image')
        self.id = self.read(0, 6).decode('latin1'); self.revision = self.read(7, 1)[0]
    def at(self, o, n): self.f.seek(o); return self.f.read(n)
    def group(self, g, size, where):
        if g not in self.cache:
            o, s, packed = self.groups[g]; small = s >> 31; s &= 0x7fffffff; b = bytes(size)
            if s:
                b = self.at(o << 2, s)
                if small: b = zstd(b, packed or size)
                if packed:
                    out = bytearray(); i = 0
                    while i < len(b) and len(out) < size:
                        k = struct.unpack('>I', b[i:i + 4])[0]; i += 4
                        if k >> 31: k &= 0x7fffffff; out += junk(b[i:i + 68], (where + len(out)) % 0x8000, k); i += 68
                        else: out += b[i:i + k]; i += k
                    b = bytes(out)
            if len(self.cache) > 64: self.cache.clear()
            self.cache[g] = b
        return self.cache[g]
    def read(self, off, n):
        out = bytearray()
        if self.kind == 'ISO': return self.at(off, n).ljust(n, b'\0')
        while n > 0:
            if self.kind == 'CISO':
                k = min(n, self.block - off % self.block); o = self.map[off // self.block] if off // self.block < len(self.map) else -1; b = self.at(o + off % self.block, k) if o >= 0 else bytes(k)
            elif off < 0x80: k = min(n, 0x80 - off); b = self.head[off:off + k]
            else:
                for ro, rs, gi, _ in self.raw:
                    base = ro & ~0x7fff
                    if base <= off < ro + rs: c = (off - base) // self.chunk; st = base + c * self.chunk; size = min(self.chunk, ro + rs - st); k = min(n, st + size - off); b = self.group(gi + c, size, st)[off - st:off - st + k]; break
                else: k = n; b = bytes(k)
            out += b; off += k; n -= k
        return bytes(out)
    def program(self):
        """The main program (a DOL)."""
        at = struct.unpack('>I', self.read(0x420, 4))[0]; h = self.read(at, 0x100); off = struct.unpack('>18I', h[:72]); size = struct.unpack('>18I', h[144:216])
        return self.read(at, max(o + s for o, s in zip(off, size)))
