// GameCube disc images for the page: plain images (.iso, .gcm), CISO and RVZ/WIA-style containers with zstd or stored chunks.
// gcDiscOpen(source) gives { size, read(offset, length) -> Promise<Uint8Array> }; source is { size, read(offset, length) -> Promise<Uint8Array> }.

// ---- Zstandard (RFC 8878), one frame, the decompressed size known beforehand
const zstdTables = (() => {
  const LLB = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 20, 22, 24, 28, 32, 40, 48, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16384, 32768, 65536], LLX = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 3, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16];
  const MLX = [...Array(32).fill(0), 1, 1, 1, 1, 2, 2, 3, 3, 4, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16], MLB = []; for (let k = 0, v = 3; k < 53; k++) { MLB.push(v); v += 1 << MLX[k]; }
  MLB[43] = 131; for (let k = 44; k < 53; k++) MLB[k] = MLB[k - 1] + (1 << MLX[k - 1]);
  const LLD = [4, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 3, 2, 1, 1, 1, 1, 1, -1, -1, -1, -1];
  const MLD = [1, 4, 3, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1, -1, -1];
  const OFD = [1, 1, 1, 1, 1, 1, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, -1, -1, -1, -1, -1];
  return { LLB, LLX, MLB, MLX, LLD, MLD, OFD };
})();
function fseTable(counts, log) {
  const size = 1 << log, sym = new Uint8Array(size), bits = new Uint8Array(size), base = new Uint16Array(size), next = new Uint16Array(counts.length); let high = size - 1;
  for (let s = 0; s < counts.length; s++) if (counts[s] === -1) { sym[high--] = s; next[s] = 1; } else next[s] = counts[s];
  const step = (size >> 1) + (size >> 3) + 3; let p = 0;
  for (let s = 0; s < counts.length; s++) for (let i = 0; i < counts[s]; i++) { sym[p] = s; do p = (p + step) & (size - 1); while (p > high); }
  for (let i = 0; i < size; i++) { const n = next[sym[i]]++, b = log - (31 - Math.clz32(n)); bits[i] = b; base[i] = (n << b) - size; }
  return { log, sym, bits, base };
}
const rleTable = s => ({ log: 0, sym: new Uint8Array([s]), bits: new Uint8Array(1), base: new Uint16Array(1) });
// a distribution of symbol counts at the byte position p: returns the table and where it ended
function fseRead(b, p, maxLog) {
  let bit = p * 8; const get = n => { let v = 0; for (let k = 0; k < n; k++, bit++) v |= ((b[bit >> 3] >> (bit & 7)) & 1) << k; return v; };
  const log = get(4) + 5; if (log > maxLog) throw new Error('zstd: table'); let left = (1 << log) + 1; const counts = [];
  while (left > 1) {
    const max = left, n = 32 - Math.clz32(max), low = (1 << n) - 1 - max, at = bit; let v = get(n - 1);
    if (v < low) { } else { bit = at; v = get(n); const half = 1 << (n - 1); if (v >= half) v -= low; }
    const c = v - 1; counts.push(c); left -= c < 0 ? 1 : c;
    if (c === 0) { let r; do { r = get(2); for (let k = 0; k < r; k++) counts.push(0); } while (r === 3); }
  }
  return { t: fseTable(counts, log), p: (bit + 7) >> 3 };
}
class BackBits {                                  // bits read from the end of a stream towards its start
  constructor(b, from, to) { this.b = b; this.from = from; let last = b[to - 1]; if (!last) throw new Error('zstd: stream'); this.bit = (to - 1) * 8 + (31 - Math.clz32(last)); this.start = from * 8; }
  get(n) { if (!n) return 0; this.bit -= n; return this.peek(this.bit, n); }
  peek(bit, n) {
    if (bit >= this.start) { const p = bit >> 3, s = bit & 7, b = this.b; const v = (b[p] | b[p + 1] << 8 | b[p + 2] << 16) + b[p + 3] * 16777216; return n + s <= 32 ? Math.floor(v / (1 << s)) % (n === 32 ? 4294967296 : 1 << n) >>> 0 : (Math.floor(v / (1 << s)) + b[p + 4] * 2 ** (32 - s)) % 2 ** n; }
    let v = 0; for (let k = 0; k < n; k++) { const q = bit + k; if (q >= this.start && (this.b[q >> 3] >> (q & 7)) & 1) v += 2 ** k; } return v;
  }
}
function huffTable(weights) {
  let sum = 0; for (const w of weights) if (w) sum += 1 << (w - 1);
  const log = 32 - Math.clz32(sum), rest = (1 << log) - sum; weights.push(32 - Math.clz32(rest)); const size = 1 << log, sym = new Uint8Array(size), len = new Uint8Array(size); let p = 0;
  for (let w = 1; w <= log; w++) for (let s = 0; s < weights.length; s++) if (weights[s] === w) { const n = 1 << (w - 1), l = log + 1 - w; for (let k = 0; k < n; k++) { sym[p] = s; len[p++] = l; } }
  return { log, sym, len };
}
function huffRead(b, p) {
  const h = b[p++]; const w = [];
  if (h >= 128) { const n = h - 127; for (let k = 0; k < n; k++) w.push(k & 1 ? b[p + (k >> 1)] & 15 : b[p + (k >> 1)] >> 4); return { t: huffTable(w), p: p + ((n + 1) >> 1) }; }
  const end = p + h, r = fseRead(b, p, 6), t = r.t, s = new BackBits(b, r.p, end); let x = s.get(t.log), y = s.get(t.log);
  for (;;) {
    w.push(t.sym[x]); if (s.bit - t.bits[x] < s.start) { w.push(t.sym[y]); break; } x = t.base[x] + s.get(t.bits[x]);
    w.push(t.sym[y]); if (s.bit - t.bits[y] < s.start) { w.push(t.sym[x]); break; } y = t.base[y] + s.get(t.bits[y]);
  }
  return { t: huffTable(w), p: end };
}
function huffStream(t, b, from, to, out, at, n) {
  const s = new BackBits(b, from, to), log = t.log, mask = (1 << log) - 1, sym = t.sym, len = t.len; let bit = s.bit; const start = s.start, safe = start + 32;
  let k = 0;
  while (k < n && bit - log >= safe) { const q = bit - log, p = q >> 3, v = ((b[p] | b[p + 1] << 8 | b[p + 2] << 16) >> (q & 7)) & mask; out[at + k++] = sym[v]; bit -= len[v]; }
  while (k < n) { const v = s.peek(bit - log, log); out[at + k++] = sym[v]; bit -= len[v]; }
}
function zstdDecode(src, size) {
  const b = new Uint8Array(src.length + 8); b.set(src); const out = new Uint8Array(size), { LLB, LLX, MLB, MLX, LLD, MLD, OFD } = zstdTables; let p = 0, o = 0;
  if ((b[0] | b[1] << 8 | b[2] << 16 | b[3] << 24) >>> 0 !== 0xfd2fb528) throw new Error('zstd: not a frame');
  const fh = b[4]; p = 5; const single = (fh >> 5) & 1; if (!single) p++; p += [0, 1, 2, 4][fh & 3]; p += [single ? 1 : 0, 2, 4, 8][fh >> 6];
  let rep0 = 1, rep1 = 4, rep2 = 8, huff = null, tl = null, to = null, tm = null; const lit = new Uint8Array(1 << 17);
  for (;;) {
    const bh = b[p] | b[p + 1] << 8 | b[p + 2] << 16; p += 3; const last = bh & 1, type = (bh >> 1) & 3, len = bh >> 3;
    if (type === 0) { out.set(b.subarray(p, p + len), o); o += len; p += len; }
    else if (type === 1) { out.fill(b[p++], o, o + len); o += len; }
    else {
      const end = p + len, h = b[p], lt = h & 3, sf = (h >> 2) & 3; let ln, lits = lit;
      if (lt < 2) {
        if (sf === 1) { ln = (h | b[p + 1] << 8) >> 4; p += 2; } else if (sf === 3) { ln = (h | b[p + 1] << 8 | b[p + 2] << 16) >> 4; p += 3; } else { ln = h >> 3; p++; }
        if (lt === 0) { lits = b.subarray(p, p + ln); p += ln; } else lit.fill(b[p++], 0, ln);
      } else {
        const hs = sf < 2 ? 3 : sf + 2, v = (b[p] | b[p + 1] << 8 | b[p + 2] << 16) + (b[p + 3]) * 16777216 + (hs > 4 ? b[p + 4] * 4294967296 : 0), nb = sf < 2 ? 10 : sf === 2 ? 14 : 18;
        ln = Math.floor(v / 16) % (1 << nb); let cn = Math.floor(v / (16 * 2 ** nb)) % (1 << nb); p += hs; const ce = p + cn;
        if (lt === 2) { const r = huffRead(b, p); huff = r.t; p = r.p; }
        if (sf === 0) huffStream(huff, b, p, ce, lit, 0, ln);
        else {
          const a = b[p] | b[p + 1] << 8, c = b[p + 2] | b[p + 3] << 8, d = b[p + 4] | b[p + 5] << 8, q = p + 6, n = (ln + 3) >> 2;
          huffStream(huff, b, q, q + a, lit, 0, n); huffStream(huff, b, q + a, q + a + c, lit, n, n); huffStream(huff, b, q + a + c, q + a + c + d, lit, 2 * n, n); huffStream(huff, b, q + a + c + d, ce, lit, 3 * n, ln - 3 * n);
        }
        p = ce;
      }
      let ns = b[p++]; if (ns >= 128) { if (ns < 255) ns = ((ns - 128) << 8) + b[p++]; else { ns = (b[p] | b[p + 1] << 8) + 0x7f00; p += 2; } }
      let li = 0;
      if (ns) {
        const modes = b[p++]; const table = (m, def, dl, max, prev) => { if (m === 0) return fseTable(def, dl); if (m === 1) return rleTable(b[p++]); if (m === 2) { const r = fseRead(b, p, max); p = r.p; return r.t; } return prev; };
        tl = table(modes >> 6, LLD, 6, 9, tl); to = table((modes >> 4) & 3, OFD, 5, 8, to); tm = table((modes >> 2) & 3, MLD, 6, 9, tm);
        const s = new BackBits(b, p, end); let sl = s.get(tl.log), so = s.get(to.log), sm = s.get(tm.log);
        for (let k = 0; k < ns; k++) {
          const oc = to.sym[so], mc = tm.sym[sm], lc = tl.sym[sl];
          let ov = oc <= 24 ? (1 << oc) + s.get(oc) : 2 ** oc + s.get(oc - 16) * 65536 + s.get(16); const ml = MLB[mc] + s.get(MLX[mc]), ll = LLB[lc] + s.get(LLX[lc]); let off;
          if (ov > 3) { off = ov - 3; rep2 = rep1; rep1 = rep0; rep0 = off; }
          else { const c = ll === 0 ? ov : ov - 1; if (c === 0) off = rep0; else { off = c === 1 ? rep1 : c === 2 ? rep2 : rep0 - 1; if (c > 1) rep2 = rep1; rep1 = rep0; rep0 = off; } }
          if (ll) { for (let j = 0; j < ll; j++) out[o + j] = lits[li + j]; li += ll; o += ll; }
          let f = o - off; if (f < 0) throw new Error('zstd: offset'); if (off >= ml) out.copyWithin(o, f, f + ml); else for (let j = 0; j < ml; j++) out[o + j] = out[f + j]; o += ml;
          if (k + 1 < ns) { sl = tl.base[sl] + s.get(tl.bits[sl]); sm = tm.base[sm] + s.get(tm.bits[sm]); so = to.base[so] + s.get(to.bits[so]); }
        }
      }
      out.set(lits.subarray(li, ln), o); o += ln - li; p = end;
    }
    if (last) break;
  }
  if (o !== size) throw new Error('zstd: size ' + o + ' of ' + size);
  return out;
}
// ---- the padding between a disc's files is pseudo-random and is stored as a seed
function junkBytes(seed, skip, n) {
  const b = new Uint32Array(521), dv = new DataView(seed.buffer, seed.byteOffset, 68); for (let i = 0; i < 17; i++) b[i] = dv.getUint32(4 * i);
  for (let i = 17; i < 521; i++) b[i] = (b[i - 17] << 23) ^ (b[i - 16] >>> 9) ^ b[i - 1];
  for (let i = 0; i < 521; i++) b[i] = (b[i] & 0xff00ffff) | ((b[i] >>> 2) & 0x00ff0000);
  const fwd = () => { for (let i = 0; i < 32; i++) b[i] ^= b[i + 489]; for (let i = 32; i < 521; i++) b[i] ^= b[i - 32]; }; for (let k = 0; k < 4; k++) fwd();
  while (skip >= 2084) { fwd(); skip -= 2084; } const out = new Uint8Array(n);
  for (let i = 0; i < n; i++) { if (skip === 2084) { fwd(); skip = 0; } out[i] = b[skip >> 2] >>> (24 - 8 * (skip & 3)); skip++; } return out;
}
async function gcDiscOpen(src) {
  const head = await src.read(0, 0x200), dv = new DataView(head.buffer, head.byteOffset, head.byteLength), u32 = (d, o) => d.getUint32(o), u64 = (d, o) => d.getUint32(o) * 4294967296 + d.getUint32(o + 4), magic = u32(dv, 0);
  if (magic === 0x52565a01 || magic === 0x57494101) {
    const rvz = magic === 0x52565a01, n = u32(dv, 12), size = u64(dv, 0x24), c = 0x48, comp = u32(dv, c + 4), chunk = u32(dv, c + 12), dhead = head.slice(c + 16, c + 144);
    if (u32(dv, c) !== 1) throw new Error('Not a GameCube disc.');
    if (comp !== 5 && comp !== 0) throw new Error('This disc image uses a compression the page does not read; convert it to RVZ with zstd, or to ISO.');
    const t = c + 0xb4 - 0x10 + 0x10, nr = u32(dv, t), ro = u64(dv, t + 4), rs = u32(dv, t + 12), ng = u32(dv, t + 16), go = u64(dv, t + 20), gs = u32(dv, t + 28);
    const un = (b, m) => comp === 5 ? zstdDecode(b, m) : b.subarray(0, m), raw = un(await src.read(ro, rs), nr * 24), grp = un(await src.read(go, gs), ng * (rvz ? 12 : 8)), rd = new DataView(raw.buffer, raw.byteOffset, raw.byteLength), gd = new DataView(grp.buffer, grp.byteOffset, grp.byteLength);
    const parts = [...Array(nr).keys()].map(k => ({ off: u64(rd, 24 * k), size: u64(rd, 24 * k + 8), g: u32(rd, 24 * k + 16) })), cache = new Map();
    async function group(g, want, at) {
      if (cache.has(g)) return cache.get(g);
      const e = rvz ? 12 : 8, o = u32(gd, e * g) * 4; let s = u32(gd, e * g + 4), packed = rvz ? u32(gd, e * g + 8) : 0, z = rvz ? s >>> 31 : comp === 5; s &= 0x7fffffff; let b;
      if (!s) b = new Uint8Array(want);
      else {
        b = await src.read(o, s); if (z) b = zstdDecode(b, packed || want);
        if (packed) { const out = new Uint8Array(want), d = new DataView(b.buffer, b.byteOffset, b.byteLength); let i = 0, k = 0; while (i < b.length && k < want) { let m = u32(d, i); i += 4; if (m >>> 31) { m &= 0x7fffffff; out.set(junkBytes(b.subarray(i, i + 68), (at + k) % 0x8000, m), k); i += 68; } else { out.set(b.subarray(i, i + m), k); i += m; } k += m; } b = out; }
      }
      if (cache.size >= 96) cache.delete(cache.keys().next().value); cache.set(g, b); return b;
    }
    return { size, kind: rvz ? 'RVZ' : 'WIA', read: async (off, len) => {
      const out = new Uint8Array(len); let k = 0;
      while (k < len && off + k < size) {
        const at = off + k; if (at < 0x80) { const m = Math.min(len - k, 0x80 - at); out.set(dhead.subarray(at, at + m), k); k += m; continue; }
        const r = parts.find(x => at >= x.off - x.off % 0x8000 && at < x.off + x.size); if (!r) break;
        const base = r.off - r.off % 0x8000, i = Math.floor((at - base) / chunk), st = base + i * chunk, want = Math.min(chunk, r.off + r.size - st), b = await group(r.g + i, want, st), m = Math.min(len - k, st + want - at); out.set(b.subarray(at - st, at - st + m), k); k += m;
      }
      return out; } };
  }
  if (magic === 0x4349534f) {                     // CISO: a map of the blocks that are there
    const bs = dv.getUint32(4, true), map = await src.read(8, 0x7ff8), at = []; let o = 0x8000; for (let k = 0; k < map.length; k++) { at.push(map[k] ? o : -1); if (map[k]) o += bs; }
    return { size: 1459978240, kind: 'CISO', read: async (off, len) => { const out = new Uint8Array(len); let k = 0; while (k < len) { const i = Math.floor((off + k) / bs), s = (off + k) % bs, m = Math.min(len - k, bs - s); if (at[i] >= 0) out.set(await src.read(at[i] + s, m), k); k += m; } return out; } };
  }
  if (u32(dv, 0x1c) !== 0xc2339f3d) throw new Error('Not a GameCube disc image.');
  return { size: src.size, kind: 'ISO', read: (off, len) => src.read(off, len) };
}
if (typeof module !== 'undefined') module.exports = { gcDiscOpen, zstdDecode };
