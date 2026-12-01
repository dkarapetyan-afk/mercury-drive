// WebGPU drawing for the GameCube module. The core (src/gamecube.m) decodes vertices and calls draw() for every batch that
// shares one state and copy() for every frame buffer copy; this file reads the graphics registers from the module's memory at
// that moment and carries the batch out: transform, lighting and texture coordinates in the vertex shader, the texture
// combiner in a fragment shader written for the combiner's settings, fixed-function blending and depth on the GPU.
const GC = { BP: 0x8a00, XFM: 0x8000, XFR: 0x8800, CP: 0x8900, TC: 0x8b10, TX: 0x8f80, GV: 0x9200, GVB: 0x600000, GIB: 0x800000, COPY: 0xffffffff };
async function gcGpuCreate(canvas, cells, opts = {}) {
  if (!navigator.gpu) throw new Error('This browser has no WebGPU.');
  const adapter = await navigator.gpu.requestAdapter({ powerPreference: 'high-performance' });
  if (!adapter) throw new Error('No WebGPU adapter.');
  const device = await adapter.requestDevice();
  const errors = []; device.addEventListener('uncapturederror', e => { if (errors.length < 8) { errors.push(e.error.message); console.error(e.error.message); } });
  const BU = GPUBufferUsage, TU = GPUTextureUsage, ST = GPUShaderStage;
  const i32 = new Int32Array(cells.buffer, cells.byteOffset, cells.length), f32 = new Float32Array(cells.buffer, cells.byteOffset, cells.length);
  const q = device.queue;
  // the frame buffer, its depths and the picture shown, at some multiple of the console's size (see resize)
  let scale, W, H, efb, zed, shown, efbView, zedView, shBg;
  function surfaces(n) {
    scale = n; W = 640 * n; H = 528 * n;
    efb = device.createTexture({ size: [W, H], format: 'rgba8unorm', usage: TU.RENDER_ATTACHMENT | TU.TEXTURE_BINDING | TU.COPY_SRC }); efbView = efb.createView();
    zed = device.createTexture({ size: [W, H], format: 'depth32float', usage: TU.RENDER_ATTACHMENT | TU.TEXTURE_BINDING }); zedView = zed.createView();
    shown = device.createTexture({ size: [W, H], format: 'rgba8unorm', usage: TU.TEXTURE_BINDING | TU.COPY_DST | TU.COPY_SRC });
  }
  surfaces(opts.scale || 1);
  let shownH = 480 * scale, shownW = 640 * scale;
  // ---- buffers filled over a frame and sent once
  const vbuf = device.createBuffer({ size: 0x200000 * 4, usage: BU.VERTEX | BU.COPY_DST }), ibuf = device.createBuffer({ size: 0x100000 * 4, usage: BU.INDEX | BU.COPY_DST });
  function ring(stride, n, use = BU.UNIFORM) { const a = new ArrayBuffer(stride * n); return { stride, n, used: 0, f: new Float32Array(a), i: new Int32Array(a), u: new Uint32Array(a), bytes: new Uint8Array(a), buf: device.createBuffer({ size: stride * n, usage: use | BU.COPY_DST }), at: -1 }; }
  // the combiner's numbers are a uniform block; matrices and lights are kept in storage buffers, and a record for each batch says which are its own
  const R = { px: ring(512, 2400), mat: ring(1408, 2400, BU.STORAGE), post: ring(1024, 600, BU.STORAGE), lit: ring(640, 600, BU.STORAGE), reg: ring(256, 2400, BU.STORAGE) }, RECS = 16384;
  const recs = new Uint32Array(8 * RECS), recBuf = device.createBuffer({ size: 32 * RECS, usage: BU.STORAGE | BU.COPY_DST }); let recLo = RECS, recHi = 0;
  const bgl0 = device.createBindGroupLayout({ entries: [
    { binding: 0, visibility: ST.FRAGMENT, buffer: { hasDynamicOffset: true, minBindingSize: 512 } }, ...[1, 2, 3, 4, 5].map(binding => ({ binding, visibility: ST.VERTEX, buffer: { type: 'read-only-storage' } }))] });
  const bg0 = device.createBindGroup({ layout: bgl0, entries: [{ binding: 0, resource: { buffer: R.px.buf, size: 512 } }, { binding: 1, resource: { buffer: R.mat.buf } }, { binding: 2, resource: { buffer: R.post.buf } }, { binding: 3, resource: { buffer: R.lit.buf } }, { binding: 4, resource: { buffer: recBuf } }, { binding: 5, resource: { buffer: R.reg.buf } }] });
  const bgl1 = device.createBindGroupLayout({ entries: [...Array(8).keys()].flatMap(k => [{ binding: 2 * k, visibility: ST.FRAGMENT, texture: {} }, { binding: 2 * k + 1, visibility: ST.FRAGMENT, sampler: {} }]) });
  const layout = device.createPipelineLayout({ bindGroupLayouts: [bgl0, bgl1] });
  // ---- vertex shader: one per vertex layout and number of texture coordinates
  const VHEAD = `
struct Mat { m: array<vec4f,64>, n: array<vec4f,24> };
struct Post { m: array<vec4f,64> };
struct Light { col: vec4f, cosa: vec4f, dist: vec4f, pos: vec4f, dir: vec4f };
struct Lights { l: array<Light,8> };
struct Lit { p0: vec4f, p1: vec4f, v0: vec4f, v1: vec4f, amb: array<vec4f,2>, mat: array<vec4f,2>, ctl: vec4u, misc: vec4u, gen: array<vec4u,2>, post: array<vec4u,2>, pad: array<vec4u,2> };
struct Rec { mat: u32, post: u32, lit: u32, reg: u32, ma: u32, mb: u32, p0: u32, p1: u32 };
@group(0) @binding(1) var<storage, read> MS: array<Mat>; @group(0) @binding(2) var<storage, read> PS: array<Post>; @group(0) @binding(3) var<storage, read> HS: array<Lights>; @group(0) @binding(5) var<storage, read> LS: array<Lit>; @group(0) @binding(4) var<storage, read> RS: array<Rec>;
var<private> gm: u32; var<private> gp: u32; var<private> gl: u32; var<private> gh: u32;
fn nm(i: u32) -> f32 { return MS[gm].n[i >> 2u][i & 3u]; }
fn rgba(c: u32) -> vec4f { return vec4f(f32(c >> 24u), f32((c >> 16u) & 255u), f32((c >> 8u) & 255u), f32(c & 255u)); }
fn attn(li: u32, ctl: u32, e: vec3f, n: vec3f) -> f32 {
  let l = &HS[gh].l[li]; let d = (*l).pos.xyz - e; let d2 = dot(d, d); let len = sqrt(d2); let fnc = (ctl >> 9u) & 3u;
  var ld = select(vec3f(0.0), d / max(len, 1e-30), d2 > 0.0); if (d2 <= 0.0 && (fnc == 0u || fnc == 2u)) { ld = n; }
  var att = 1.0; let df = (ctl >> 7u) & 3u;
  if (fnc == 3u) { let c = max(0.0, dot(ld, (*l).dir.xyz)); let a = max(0.0, (*l).cosa.x + (*l).cosa.y * c + (*l).cosa.z * c * c); let b = (*l).dist.x + (*l).dist.y * len + (*l).dist.z * d2; att = select(a / b, select(0.0, 1.0, a > 0.0), b == 0.0); }
  else if (fnc == 1u) { let c = select(0.0, max(0.0, dot((*l).dir.xyz, n)), dot(ld, n) >= 0.0); let v = vec3f(1.0, c, c * c); var ds = (*l).dist.xyz; if (df != 0u && dot(ds, ds) > 0.0) { ds = normalize(ds); } let a = max(0.0, dot(v, (*l).cosa.xyz)); let b = dot(v, ds); att = select(a / b, select(0.0, 1.0, a > 0.0), b == 0.0); }
  let nd = dot(ld, n);
  if (df == 0u) { return att; } if (df == 1u) { return att * nd; } return att * max(0.0, nd);
}
fn channel(i: u32, vtx: vec4f, e: vec3f, n: vec3f) -> vec4f {
  let cc = LS[gl].ctl[i]; let ac = LS[gl].ctl[2u + i]; let mat = vec4f(select(LS[gl].mat[i].rgb, vtx.rgb, (cc & 1u) != 0u), select(LS[gl].mat[i].a, vtx.a, (ac & 1u) != 0u));
  var rgb = mat.rgb; var al = mat.a;
  if ((cc & 2u) != 0u) { var s = select(LS[gl].amb[i].rgb, vtx.rgb, (cc & 64u) != 0u); let mask = ((cc >> 2u) & 15u) | (((cc >> 11u) & 15u) << 4u);
    for (var k = 0u; k < 8u; k++) { if (((mask >> k) & 1u) != 0u) { s += HS[gh].l[k].col.rgb * attn(k, cc, e, n); } }
    let v = vec3i(clamp(trunc(s), vec3f(0.0), vec3f(255.0))); rgb = vec3f((vec3i(mat.rgb) * (v + (v >> vec3u(7u)))) >> vec3u(8u)); }
  if ((ac & 2u) != 0u) { var s = select(LS[gl].amb[i].a, vtx.a, (ac & 64u) != 0u); let mask = ((ac >> 2u) & 15u) | (((ac >> 11u) & 15u) << 4u);
    for (var k = 0u; k < 8u; k++) { if (((mask >> k) & 1u) != 0u) { s += HS[gh].l[k].col.a * attn(k, ac, e, n); } }
    let v = i32(clamp(trunc(s), 0.0, 255.0)); al = f32((i32(mat.a) * (v + (v >> 7u))) >> 8u); }
  return vec4f(rgb, al);
}
`;
  const vmods = new Map();
  // lines and points, which the core has transformed and lit
  function lineModule(gens) {
    const key = 0x2000 * 16 + gens; let m = vmods.get(key); if (m) return m; const attrs = [{ shaderLocation: 0, offset: 0, format: 'uint32' }, { shaderLocation: 1, offset: 4, format: 'float32x4' }, { shaderLocation: 2, offset: 20, format: 'float32x4' }, { shaderLocation: 3, offset: 36, format: 'float32x4' }], K = [...Array(gens).keys()]; for (const k of K) attrs.push({ shaderLocation: 4 + k, offset: 52 + 12 * k, format: 'float32x3' });
    const code = VHEAD + `struct VOut { @builtin(position) pos: vec4f, @location(0) @interpolate(linear) c0: vec4f, @location(1) @interpolate(linear) c1: vec4f${K.map(k => `, @location(${2 + k}) t${k}: vec3f`).join('')} };
@vertex fn vs(@location(0) id: u32, @location(1) c: vec4f, @location(2) c0: vec4f, @location(3) c1: vec4f${K.map(k => `, @location(${4 + k}) t${k}: vec3f`).join('')}) -> VOut { var o: VOut; let rec = RS[id]; let v0 = LS[rec.reg].v0; let v1 = LS[rec.reg].v1;
  var z = (c.z * v0.z + c.w * v1.z) / 16777216.0; if (z < 0.0 && z > -1e-4 * abs(c.w)) { z = 0.0; } o.pos = vec4f((c.x * v0.x + c.w * v1.x) * ${2 / 640} - c.w, c.w - (c.y * v0.y + c.w * v1.y) * ${2 / 528}, z, c.w); o.c0 = c0; o.c1 = c1;${K.map(k => ` o.t${k} = t${k};`).join('')} return o; }`;
    m = { module: device.createShaderModule({ code }), buffers: [{ arrayStride: 148, attributes: attrs }], stride: 148 }; vmods.set(key, m); return m;
  }
  function vertexModule(mask, gens) {
    if (mask === 0x2000) return lineModule(gens);
    const key = mask * 16 + gens; let m = vmods.get(key); if (m) return m;
    let ins = [], attrs = [], off = 0, loc = 0; const add = (name, type, fmt, words) => { ins.push(`@location(${loc}) ${name}: ${type}`); attrs.push({ shaderLocation: loc++, offset: off, format: fmt }); off += 4 * words; };
    add('id', 'u32', 'uint32', 1); if (mask & 1) add('mi', 'vec3u', 'uint32x3', 3); if (mask & 0x1000) add('m0', 'u32', 'uint32', 1);
    add('pos', 'vec3f', 'float32x3', 3); if (mask & 2) add('nrm', 'vec4f', 'snorm16x4', 2); if (mask & 4) add('c0', 'u32', 'uint32', 1); if (mask & 8) add('c1', 'u32', 'uint32', 1);
    for (let k = 0; k < 8; k++) if (mask & (16 << k)) add('t' + k, 'vec2f', 'float32x2', 2);
    const outs = [...Array(gens).keys()].map(k => `@location(${2 + k}) t${k}: vec3f`);
    const idx = k => k === 0 && mask & 0x1000 ? 'in.m0' : mask & 1 ? `(in.mi[${k >> 2}] >> ${8 * (k & 3)}u) & 63u` : k < 5 ? `(rec.ma >> ${6 * k}u) & 63u` : `(rec.mb >> ${6 * (k - 5)}u) & 63u`;
    let code = VHEAD + `struct VIn { ${ins.join(', ')} };\nstruct VOut { @builtin(position) pos: vec4f, @location(0) @interpolate(linear) c0: vec4f, @location(1) @interpolate(linear) c1: vec4f${outs.length ? ', ' + outs.join(', ') : ''} };
fn src(k: u32, in: VIn) -> vec3f { switch (k) { case 0u: { return in.pos; } case 1u: { return ${mask & 2 ? 'in.nrm.xyz' : 'vec3f(0.0)'}; } ${[...Array(8).keys()].map(k => mask & (16 << k) ? `case ${5 + k}u: { return vec3f(in.t${k}, 1.0); }` : '').join(' ')} default: { return vec3f(0.0, 0.0, 1.0); } } }
@vertex fn vs(in: VIn) -> VOut { var o: VOut; let rec = RS[in.id]; gm = rec.mat; gp = rec.post; gh = rec.lit; gl = rec.reg; let mi = ${idx(0)}; let p = vec4f(in.pos, 1.0);
  let e = vec3f(dot(MS[gm].m[mi], p), dot(MS[gm].m[mi + 1u], p), dot(MS[gm].m[mi + 2u], p)); let L = &LS[gl];
  ${mask & 2 ? 'let ni = 3u * (mi & 31u); let r = in.nrm.xyz; var n = vec3f(nm(ni) * r.x + nm(ni + 1u) * r.y + nm(ni + 2u) * r.z, nm(ni + 3u) * r.x + nm(ni + 4u) * r.y + nm(ni + 5u) * r.z, nm(ni + 6u) * r.x + nm(ni + 7u) * r.y + nm(ni + 8u) * r.z); let nl = dot(n, n); n = select(vec3f(0.0), n / sqrt(max(nl, 1e-30)), nl > 0.0);' : 'let n = vec3f(0.0);'}
  let p0 = (*L).p0; let p1 = (*L).p1; let v0 = (*L).v0; let v1 = (*L).v1;
  var c: vec4f; if (p1.z == 0.0) { c = vec4f(p0.x * e.x + p0.y * e.z, p0.z * e.y + p0.w * e.z, p1.x * e.z + p1.y, -e.z); } else { c = vec4f(p0.x * e.x + p0.y, p0.z * e.y + p0.w, p1.x * e.z + p1.y, 1.0); }
  var z = (c.z * v0.z + c.w * v1.z) / 16777216.0; if (z < 0.0 && z > -1e-4 * abs(c.w)) { z = 0.0; }
  o.pos = vec4f((c.x * v0.x + c.w * v1.x) * ${2 / 640} - c.w, c.w - (c.y * v0.y + c.w * v1.y) * ${2 / 528}, z, c.w);
  let chans = (*L).misc.x; o.c0 = vec4f(0.0); o.c1 = vec4f(0.0);
  if (chans > 0u) { o.c0 = channel(0u, ${mask & 4 ? 'rgba(in.c0)' : 'vec4f(255.0)'}, e, n); }
  if (chans > 1u) { o.c1 = channel(1u, ${mask & 8 ? 'rgba(in.c1)' : 'vec4f(255.0)'}, e, n); }
`;
    if (gens) code += `  var made: array<vec3f, 8>;\n`;
    for (let k = 0; k < gens; k++) code += `  { let g = (*L).gen[${k >> 2}][${k & 3}]; let kind = (g >> 4u) & 7u; var t: vec3f;
    if (kind == 2u) { t = vec3f(o.c0.xy / 255.0, 1.0); } else if (kind == 3u) { t = vec3f(o.c1.xy / 255.0, 1.0); } else if (kind == 1u) { t = made[(g >> 12u) & 7u]; }
    else { var s = vec4f(src((g >> 7u) & 31u, in), 1.0); if ((g & 4u) == 0u) { s.z = 1.0; } let i = ${idx(k + 1)}; t = vec3f(dot(MS[gm].m[i], s), dot(MS[gm].m[i + 1u], s), 1.0); if ((g & 2u) != 0u) { t.z = dot(MS[gm].m[i + 2u], s); }
      if ((*L).misc.y != 0u) { let pi = (*L).post[${k >> 2}][${k & 3}]; if ((pi & 256u) != 0u) { let d = dot(t, t); t = select(t, t / sqrt(max(d, 1e-30)), d > 0.0); } let b = pi & 63u; let v = vec4f(t, 1.0); t = vec3f(dot(PS[gp].m[b], v), dot(PS[gp].m[(b + 1u) & 63u], v), dot(PS[gp].m[(b + 2u) & 63u], v)); } }
    o.t${k} = t; made[${k}] = t; }\n`;
    code += '  return o; }\n';
    m = { module: device.createShaderModule({ code }), buffers: [{ arrayStride: off, attributes: attrs }], stride: off }; vmods.set(key, m); return m;
  }
  // ---- fragment shader: the combiner, spelled out for its settings. Its whole numbers (below 2^24) are kept in floating point, which every GPU is quick at, with a floor where the
  // hardware drops bits; what is known when the shader is written (inputs of nought and one, values that cannot leave 0..255, the same texel used twice) is left out.
  const REG = ['prev', 'c0', 'c1', 'c2'], XYZW = 'rgba', NOUGHT = { e: '0.0', v: 0, k: true };
  const num = x => Number.isInteger(x) ? x + '.0' : String(x);
  const cmp = (f, a, b) => ['false', `${a} < ${b}`, `${a} == ${b}`, `${a} <= ${b}`, `${a} > ${b}`, `${a} != ${b}`, `${a} >= ${b}`, 'true'][f];
  const bp = k => cells[GC.BP + k];
  const atest = () => { const r = bp(0xf3), one = (f, v) => f === 6 && v === 0 || f === 3 && v === 255 ? 7 : f === 1 && v === 0 || f === 4 && v === 255 ? 0 : f; return one((r >> 16) & 7, r & 255) | one((r >> 19) & 7, (r >> 8) & 255) << 3 | ((r >> 22) & 3) << 6; };      // (comparisons whose answer their reference settles)
  let hh = 0, hg = 0; const eat = v => { hh = Math.imul(hh ^ v, 0x01000193); hg = Math.imul(hg ^ (v + (v >>> 13)), 0x85ebca6b); hg ^= hg >>> 15; hh ^= hh >>> 13; };
  function fragmentKey() {                        // a number for what the shader depends on
    hh = 0x811c9dc5 | 0; hg = 0x1b873593; const B = GC.BP, gen = cells[B], n = ((gen >> 10) & 15) + 1, ni = (gen >> 16) & 7;
    eat(gen & 0x7fc0f); eat(atest()); eat((cells[B + 0xf1] >>> 20) << 8 | (cells[B + 0xf5] & 15) | (cells[B + 0x43] & 0x40));
    for (let i = 0; i < n; i++) { const r = cells[B + 0x28 + (i >> 1)], k = cells[B + 0xf6 + (i >> 1)]; eat(i & 1 ? (r >> 12) & 0x3ff : r & 0x3ff); eat(cells[B + 0xc0 + 2 * i]); eat(cells[B + 0xc1 + 2 * i]); eat((k >> (i & 1 ? 14 : 4)) & 0x3ff); eat(cells[B + 0x10 + i]); }
    let sw = 0; for (let t = 0; t < 8; t++) sw |= (cells[B + 0xf6 + t] & 15) << (4 * t); eat(sw);
    if (ni) { eat(cells[B + 0x27]); eat(cells[B + 0x25]); eat(cells[B + 0x26]); }
    return (hh >>> 0) * 1048576 + ((hg >>> 0) & 0xfffff);
  }
  // what else it depends on, kept apart because it changes with other registers: which texture coordinates have no third component to divide by, which maps have smaller copies to choose from
  // (a second matrix that leaves the third component as it is does not make one), which of the combiner's registers start within 0..255
  let flat = 0, mips = 0, byte = 0, flatVer = -1, mipsVer = -1, byteVer = -1, varKey = 0; const ONE = 0x3f800000;
  function variant() {
    const a = ver(18) + ver(17), b = ver(8) + ver(10), c = ver(14); if (a === flatVer && b === mipsVer && c === byteVer) return;
    if (c !== byteVer) { byteVer = c; byte = 0; for (let k = 0; k < 4; k++) { const o = GC.TC + 4 * k; if (((i32[o] | i32[o + 1] | i32[o + 2]) & ~255) === 0) byte |= 1 << k; if ((i32[o + 3] & ~255) === 0) byte |= 16 << k; } }
    if (a !== flatVer) {
      flatVer = a; flat = 0; const dual = cells[GC.XFR + 0x12] & 1;
      for (let k = 0; k < 8; k++) { const g = cells[GC.XFR + 0x40 + k], kind = (g >> 4) & 7, pi = cells[GC.XFR + 0x50 + k], r = GC.XFM + 0x500 + 4 * (((pi & 63) + 2) & 63); if (kind === 2 || kind === 3 || kind === 0 && !(g & 2) && (!dual || !(pi & 256) && !cells[r] && !cells[r + 1] && cells[r + 2] === ONE && !cells[r + 3])) flat |= 1 << k; }
    }
    if (b !== mipsVer) { mipsVer = b; mips = 0; for (let k = 0; k < 8; k++) if (bp(k < 4 ? 0x80 + k : 0x9c + k) & 0x60) mips |= 1 << k; }
    varKey = flat | mips << 8 | byte << 16;
  }
  function konst(sel) {                           // a stage's constant, as text: its colour and its alpha
    const f = (x, al) => { if (x < 8) { const v = x === 0 ? 255 : Math.floor(((8 - x) * 255 + 4) / 8); return { e: al ? `${v}.0` : `vec3f(${v}.0)`, v, k: true }; } if (x < 12) return { e: al ? '0.0' : 'vec3f(0.0)', v: 0, k: true };
      const t = a => x < 16 ? `U.${a}[${x - 12}].${al ? 'a' : 'rgb'}` : al ? `U.${a}[${(x - 16) & 3}].${XYZW[(x - 16) >> 2]}` : `vec3f(U.${a}[${(x - 16) & 3}].${XYZW[(x - 16) >> 2]})`; return { e: t('k'), k: true, of: t('kc') }; };
    return [f(sel & 31, false), f((sel >> 5) & 31, true)];
  }
  const fmods = new Map(); let fmade = 0;
  function fragmentModule(key) {
    let base = fmods.get(key); if (!base) { base = { used: -1, regs: 0, gens: bp(0) & 15, by: new Map() }; fmods.set(key, base); }
    const now = (flat & ((1 << base.gens) - 1)) | (mips & base.used & 255) << 8 | (byte & base.regs) << 16; let m = base.used < 0 ? null : base.by.get(now); if (m) return m;
    const gen = bp(0), gens = gen & 15, n = ((gen >> 10) & 15) + 1, ni = (gen >> 16) & 7, used = new Set(), texels = new Map(); let body = '';
    const tab = t => { const a = bp(0xf6 + 2 * t), b = bp(0xf7 + 2 * t); return XYZW[a & 3] + XYZW[(a >> 2) & 3] + XYZW[b & 3] + XYZW[(b >> 2) & 3]; };
    const coord = c => gens ? `uv${c >= gens ? 0 : c}` : 'vec2f(0.0)';
    const sample = (map, uv) => { used.add(map); return `floor(${mips & (1 << map) ? `textureSampleBias(tx${map}, sm${map}, ${uv} * U.ts[${map}].xy, U.ts[${map}].z)` : `textureSampleLevel(tx${map}, sm${map}, ${uv} * U.ts[${map}].xy, 0.0)`} * 255.0 + 0.5)`; };
    const texel = (map, uv) => { const k = map + uv; let t = texels.get(k); if (!t) { t = 'x' + texels.size; texels.set(k, t); body += `  let ${t} = ${sample(map, uv)};\n`; } return t; };
    for (let i = 0; i < ni; i++) { const ref = bp(0x27) >> (6 * i), map = ref & 7, sc = bp(0x25 + (i >> 1)) >> (i & 1 ? 8 : 0); body += `  let ind${i} = vec4i(${sample(map, `(${coord((ref >> 3) & 7)} / vec2f(${1 << (sc & 15)}.0, ${1 << ((sc >> 4) & 15)}.0))`)});\n`; }
    const anyInd = ni > 0, kr = [], ka = [];      // which registers' colour and alpha are within 0..255
    let regs = 0; const first = [];             // (those whose first value is used)
    for (let k = 0; k < 4; k++) { kr.push(!!(byte & (1 << k))); ka.push(!!(byte & (16 << k))); }
    if (anyInd) body += '  var tc = vec2i(0); var bump = 0;\n';
    for (let i = 0; i < n; i++) {
      const r0 = bp(0x28 + (i >> 1)), r = i & 1 ? r0 >> 12 : r0, map = r & 7, co = (r >> 3) & 7, ras = (r >> 7) & 7, c = bp(0xc0 + 2 * i), a = bp(0xc1 + 2 * i), ks = bp(0xf6 + (i >> 1)) >> (i & 1 ? 14 : 4), ind = bp(0x10 + i);
      let uv = coord(co);
      if (anyInd) {
        body += `  { let b = vec2i(floor(${uv} * 128.0));\n`;
        if (ind === 0) body += '    tc = b; bump = 0;\n';
        else {
          const bt = Math.min(ind & 3, ni - 1), fmt = (ind >> 2) & 3, bias = (ind >> 4) & 7, bs = (ind >> 7) & 3, mi = (ind >> 9) & 3, mid = (ind >> 11) & 3, sw = (ind >> 13) & 7, tw = (ind >> 16) & 7, add = (ind >> 20) & 1, sh = fmt ? fmt + 2 : 0, bv = fmt ? 1 : -128;
          body += `    let v = vec3i(ind${bt}.a, ind${bt}.b, ind${bt}.g); let ic = (v >> vec3u(${sh}u)) + vec3i(${bias & 1 ? bv : 0}, ${bias & 2 ? bv : 0}, ${bias & 4 ? bv : 0});\n`;
          body += `    bump = ${bs === 0 ? '0' : ['', 'v.x', 'v.y', 'v.z'][bs]}; bump = ${['bump & 0xf8', '(bump << 5u) & 255', '(bump << 4u) & 255', '(bump << 3u) & 255'][fmt]};\n`;
          if (mi === 0) body += '    var d = vec2i(0);\n';
          else if (mid === 0) body += `    var d = vec2i(dot(U.im[${2 * (mi - 1)}].xyz, ic), dot(U.im[${2 * (mi - 1) + 1}].xyz, ic)) >> vec2u(3u); let q = U.im[${2 * (mi - 1)}].w; d = select(d << vec2u(u32(-q) & 31u), d >> vec2u(u32(q) & 31u), q >= 0);\n`;
          else body += `    var d = (b * ${mid === 1 ? 'ic.x' : 'ic.y'}) / 256; let q = U.im[${2 * (mi - 1)}].w; d = select(d << vec2u(u32(-q) & 31u), d >> vec2u(u32(q) & 31u), q >= 0);\n`;
          const wr = (s, w) => w === 0 ? s : w >= 6 ? '0' : `(${s} & ${(1 << (16 - w)) - 1})`;
          body += `    let w = vec2i(${wr('b.x', sw)}, ${wr('b.y', tw)}) + d; tc = ${add ? 'tc + w' : 'w'};\n`;
        }
        body += '  }\n'; uv = '(vec2f(tc) / 128.0)';
      }
      if ((r >> 6) & 1) { const t = !gens ? null : anyInd ? sample(map, uv) : texel(map, uv); body += t ? `  tex = ${t}.${tab((a >> 2) & 3)};\n` : '  tex = vec4f(0.0);\n'; }      // (texel adds to the body itself)
      body += `  ras = ${ras === 0 ? 'ca' : ras === 1 ? 'cb' : anyInd && (ras === 5 || ras === 6) ? (ras === 5 ? 'vec4f(f32(bump))' : 'vec4f(f32(bump | (bump >> 5u)))') : 'vec4f(0.0)'}.${tab(a & 3)};\n`;
      const [konC, konA] = konst(ks & 0x3ff);
      const colour = x => x >= 12 ? [{ e: 'vec3f(255.0)', v: 255, k: true }, { e: 'vec3f(128.0)', v: 128, k: true }, konC, { e: 'vec3f(0.0)', v: 0, k: true }][x - 12] : x >= 8 ? { e: ['tex.rgb', 'vec3f(tex.a)', 'ras.rgb', 'vec3f(ras.a)'][x - 8], k: true } : { e: x & 1 ? `vec3f(${REG[x >> 1]}.a)` : REG[x >> 1] + '.rgb', k: x & 1 ? ka[x >> 1] : kr[x >> 1] };
      const alpha = x => x < 4 ? { e: REG[x] + '.a', k: ka[x] } : [{ e: 'tex.a', k: true }, { e: 'ras.a', k: true }, konA, NOUGHT][x - 4];
      const low = x => x.k ? x.e : `(${x.e} - floor(${x.e} * 0.00390625) * 256.0)`;                          // its low eight bits
      // returns the text of the result and whether it is within 0..255
      for (const x of [(c >> 12) & 15, (c >> 8) & 15, (c >> 4) & 15, c & 15]) if (x < 8 && !first[x]) regs |= 1 << (x & 1 ? 4 + (x >> 1) : x >> 1);
      for (const x of [(a >> 13) & 7, (a >> 10) & 7, (a >> 7) & 7, (a >> 4) & 7]) if (x < 4 && !first[2 * x + 1]) regs |= 16 << x;
      const combine = (A, B, CC, DD, ctl, al) => {
        const bias = (ctl >> 16) & 3, sub = (ctl >> 18) & 1, clamp = (ctl >> 19) & 1, sh = (ctl >> 20) & 3, V = al ? x => num(x) : x => `vec3f(${num(x)})`, fin = (x, pos) => [clamp ? pos ? `min(${x}, ${V(255)})` : `clamp(${x}, ${V(0)}, ${V(255)})` : `clamp(${x}, ${V(-1024)}, ${V(1023)})`, !!clamp];
        if (bias === 3) {
          let test;
          if (sh === 3) test = `${low(A)} ${sub ? '==' : '>'} ${low(B)}`;
          else { const wa = low(colour((c >> 12) & 15)), wb = low(colour((c >> 8) & 15)), k = ['vec3f(1.0, 0.0, 0.0)', 'vec3f(1.0, 256.0, 0.0)', 'vec3f(1.0, 256.0, 65536.0)'][sh]; test = `dot(${wa}, ${k}) ${sub ? '==' : '>'} dot(${wb}, ${k})`; if (!al) test = `vec3<bool>(${test})`; }
          return fin(`${DD.e} + select(${V(0)}, ${low(CC)}, ${test})`);
        }
        const scale = sh === 1 ? 2 : sh === 2 ? 4 : 1, round = sh === 3 ? 0 : sub ? 127 : 128, bv = bias === 1 ? 128 : bias === 2 ? -128 : 0;
        // between A and B by C of 256 (C counts 128 and up as one more). Every number here is a whole one over 256 or fewer than 24 bits, so nothing is lost
        let T, zero = false; const whole = CC.v === undefined ? null : CC.v + (CC.v >> 7), lowC = whole === null ? low(CC) : '';
        const times = x => scale === 1 ? x : `${x} * ${V(scale)}`, off = V(round / 256);
        const part = whole !== null ? V(whole * scale / 256) : CC.of ? times(CC.of) : `(${times(`(${lowC} + step(${V(128)}, ${lowC}))`)} * ${V(1 / 256)})`;       // C of 256, over 256, times the scale
        if (A.e === B.e || whole === 0) { T = times(low(A)); zero = A.v === 0; }
        else if (whole === 256) { T = times(low(B)); zero = B.v === 0; }
        else if (A.v === 0) T = `floor(${low(B)} * ${part} + ${off})`;
        else if (B.v === 0) T = `floor(${low(A)} * (${V(scale)} - ${part}) + ${off})`;
        else { const p = low(A); T = `floor((${low(B)} - ${p}) * ${part} + (${times(p)} + ${off}))`; }
        if (DD.v === 0 && !bv) {                  // nothing is added: between 0 and 255 already, unless doubled
          if (zero) return [V(0), true];
          if (!sub && sh === 0) return [T, true]; if (!sub && sh === 3) return [`floor((${T}) * 0.5)`, true];
          return fin(sh === 3 ? `floor(-(${T}) * 0.5)` : sub ? `-(${T})` : T, !sub);
        }
        let D = DD.v !== undefined ? V((DD.v + bv) * scale) : bv ? times(`(${DD.e} + ${V(bv)})`) : times(DD.e);
        if (zero && !bv && sh === 0 && DD.k) return [DD.e, true];
        let t = zero ? D : `${D} ${sub ? '-' : '+'} ${sub ? `(${T})` : T}`; if (sh === 3) t = `floor((${t}) * 0.5)`;
        return fin(t, !sub && bias !== 2 && DD.k);
      };
      const [x, xk] = combine(colour((c >> 12) & 15), colour((c >> 8) & 15), colour((c >> 4) & 15), colour(c & 15), c, false), [y, yk] = combine(alpha((a >> 13) & 7), alpha((a >> 10) & 7), alpha((a >> 7) & 7), alpha((a >> 4) & 7), a, true), dc = (c >> 22) & 3, da = (a >> 22) & 3;
      body += `  { let x = ${x}; let y = ${y}; ${REG[dc]} = vec4f(x, ${REG[dc]}.a); ${REG[da]}.a = y; }\n`; kr[dc] = xk; ka[da] = yk; first[2 * dc] = first[2 * da + 1] = true;
    }
    const lc = (bp(0xc0 + 2 * (n - 1)) >> 22) & 3, la = (bp(0xc1 + 2 * (n - 1)) >> 22) & 3, at = atest(), p = cmp(at & 7, 'out.a', 'U.fog.z'), s = cmp((at >> 3) & 7, 'out.a', 'U.fog.w'), lg = at >> 6;
    const pass = ['(' + p + ') && (' + s + ')', '(' + p + ') || (' + s + ')', '(' + p + ') != (' + s + ')', '(' + p + ') == (' + s + ')'][lg], open = p === 'true' && s === 'true' ? lg !== 2 : lg === 1 && (p === 'true' || s === 'true');
    const fog = (bp(0xf1) >> 21) & 7, persp = !((bp(0xf1) >> 20) & 1), zt = bp(0xf5), own = ((zt >> 2) & 3) && !(bp(0x43) & 0x40);   // (a depth taken from a texture counts only when the depth test comes after texturing)
    let code = `struct Px { r: array<vec4f,4>, k: array<vec4f,4>, kc: array<vec4f,4>, ts: array<vec4f,8>, cs: array<vec4f,4>, im: array<vec4i,6>, fog: vec4f, fc: vec4f };      // (im: in the fourth components of the second rows, the fog's numbers and the depth's bias; fog: then the alpha test's references)
@group(0) @binding(0) var<uniform> U: Px;
${[...used].map(k => `@group(1) @binding(${2 * k}) var tx${k}: texture_2d<f32>; @group(1) @binding(${2 * k + 1}) var sm${k}: sampler;`).join('\n')}
struct FOut { @location(0) c: vec4f${own ? ', @builtin(frag_depth) z: f32' : ''} };
@fragment fn fs(@builtin(position) pos: vec4f, @location(0) @interpolate(linear) ic0: vec4f, @location(1) @interpolate(linear) ic1: vec4f${[...Array(gens).keys()].map(k => `, @location(${2 + k}) t${k}: vec3f`).join('')}) -> FOut {
  var prev = U.r[0]; var c0 = U.r[1]; var c1 = U.r[2]; var c2 = U.r[3]; var tex = vec4f(0.0); var ras = vec4f(0.0);
  let ca = floor(clamp(ic0, vec4f(0.0), vec4f(255.0)) + 0.5); let cb = floor(clamp(ic1, vec4f(0.0), vec4f(255.0)) + 0.5);
${[...Array(gens).keys()].map(k => `  let uv${k} = t${k}.xy ${flat & (1 << k) ? '' : `/ select(t${k}.z, 1.0, t${k}.z == 0.0) `}* U.cs[${k >> 1}].${k & 1 ? 'zw' : 'xy'};`).join('\n')}
${body}  var out = vec4f(${REG[lc]}.rgb, ${REG[la]}.a);${kr[lc] && ka[la] ? '' : ' out = out - floor(out * 0.00390625) * 256.0;'}
${open ? '' : `  if (!(${pass})) { discard; }\n`}`;
    let depth = 'pos.z * 16777216.0';
    if ((zt >> 2) & 3) { code += `  let ti = vec4i(tex); let zv = (U.im[5].w + ${['ti.a', '((ti.a << 8u) | ti.r)', '((ti.r << 16u) | (ti.g << 8u) | ti.b)', '0'][zt & 3]}${((zt >> 2) & 3) === 1 ? ' + i32(pos.z * 16777216.0)' : ''}) & 0xffffff;\n`; depth = 'f32(zv)'; }
    if (fog) {
      code += `  let fz = ${depth}; let ze = ${persp ? 'U.fog.x * 16777215.0 / f32(U.im[1].w - (i32(fz) >> u32(U.im[3].w)))' : 'U.fog.x * fz / 16777215.0'}; var ff = clamp(ze - U.fog.y, 0.0, 1.0);\n`;
      if (fog === 4) code += '  ff = 1.0 - exp2(-8.0 * ff);\n'; else if (fog === 5) code += '  ff = 1.0 - exp2(-8.0 * ff * ff);\n'; else if (fog === 6) code += '  ff = exp2(-8.0 * (1.0 - ff));\n'; else if (fog === 7) code += '  ff = exp2(-8.0 * (1.0 - ff) * (1.0 - ff));\n';
      code += '  let fi = floor(ff * 256.0); out = vec4f(floor((out.rgb * (256.0 - fi) + U.fc.rgb * fi) * 0.00390625), out.a);\n';
    }
    code += `  var o: FOut; o.c = out / 255.0;${own ? ' o.z = f32(zv) / 16777216.0;' : ''} return o; }\n`;
    let need = 0; for (const k of used) need |= 1 << k;
    base.used = need; base.regs = regs; m = { module: device.createShaderModule({ code }), used: need, id: fmade++, gens, code }; base.by.set((flat & ((1 << gens) - 1)) | (mips & need) << 8 | (byte & regs) << 16, m); return m;
  }
  // ---- pipelines
  const SF = ['zero', 'one', 'dst', 'one-minus-dst', 'src-alpha', 'one-minus-src-alpha', 'dst-alpha', 'one-minus-dst-alpha'], DF = ['zero', 'one', 'src', 'one-minus-src', 'src-alpha', 'one-minus-src-alpha', 'dst-alpha', 'one-minus-dst-alpha'];
  const ASF = ['zero', 'one', 'dst-alpha', 'one-minus-dst-alpha', 'src-alpha', 'one-minus-src-alpha', 'dst-alpha', 'one-minus-dst-alpha'], ADF = ['zero', 'one', 'src-alpha', 'one-minus-src-alpha', 'src-alpha', 'one-minus-src-alpha', 'dst-alpha', 'one-minus-dst-alpha'];
  const ZF = ['never', 'less', 'equal', 'less-equal', 'greater', 'not-equal', 'greater-equal', 'always'];
  const pipes = new Map();
  function pipeline(fm, mask) {
    const bm = bp(0x41) & 0xffff, zm = bp(0x40) & 31, pf = bp(0x43) & 7, cull = (bp(0) >> 14) & 3, key = ((fm.id * 16384 + mask) * 65536 + bm) * 256 + (zm | (pf === 1 ? 32 : 0) | cull << 6);
    let p = pipes.get(key); if (p) return p;
    const vm = vertexModule(mask, fm.gens), noA = pf !== 1, fix = x => noA ? (x === 'dst-alpha' ? 'one' : x === 'one-minus-dst-alpha' ? 'zero' : x) : x;
    let blend, wmask = (bm & 8 ? 7 : 0) | (bm & 16 ? 8 : 0);
    if (bm & 1) {
      if (bm & 0x800) blend = { color: { srcFactor: 'one', dstFactor: 'one', operation: 'reverse-subtract' }, alpha: { srcFactor: 'one', dstFactor: 'one', operation: 'reverse-subtract' } };
      else { const s = (bm >> 8) & 7, d = (bm >> 5) & 7; blend = { color: { srcFactor: fix(SF[s]), dstFactor: fix(DF[d]), operation: 'add' }, alpha: { srcFactor: fix(ASF[s]), dstFactor: fix(ADF[d]), operation: 'add' } }; }
    } else if (bm & 2) { const op = (bm >> 12) & 15; if (op === 5) wmask = 0; else if (op === 0) blend = { color: { srcFactor: 'zero', dstFactor: 'zero' }, alpha: { srcFactor: 'zero', dstFactor: 'zero' } }; }
    p = device.createRenderPipeline({ layout, vertex: { module: vm.module, entryPoint: 'vs', buffers: vm.buffers }, fragment: { module: fm.module, entryPoint: 'fs', targets: [{ format: 'rgba8unorm', blend, writeMask: wmask }] },
      primitive: { topology: 'triangle-list', cullMode: mask === 0x2000 ? 'none' : cull === 1 ? 'front' : cull === 2 ? 'back' : 'none', frontFace: 'ccw' },
      depthStencil: { format: 'depth32float', depthCompare: zm & 1 ? ZF[(zm >> 1) & 7] : 'always', depthWriteEnabled: (zm & 17) === 17 } });
    p.strideBytes = vm.stride; pipes.set(key, p); return p;
  }
  // ---- textures
  const samplers = new Map();
  function sampler(u) {
    const ws = cells[u + 3], wt = cells[u + 4], mag = cells[u + 5], min = cells[u + 6], mip = cells[u + 7], lo = cells[u + 9], hi = cells[u + 10], key = ws | wt << 2 | mag << 4 | min << 5 | mip << 6 | lo << 8 | hi << 16;
    let s = samplers.get(key); if (s) return s;
    const AM = ['clamp-to-edge', 'repeat', 'mirror-repeat', 'clamp-to-edge'];
    s = { s: device.createSampler({ addressModeU: AM[ws], addressModeV: AM[wt], magFilter: mag ? 'linear' : 'nearest', minFilter: min ? 'linear' : 'nearest', mipmapFilter: mip === 2 ? 'linear' : 'nearest', lodMinClamp: mip ? lo / 16 : 0, lodMaxClamp: mip ? Math.max(hi, lo) / 16 : 0 }), id: samplers.size }; samplers.set(key, s); return s;
  }
  let texId = 0; const textures = new Map(), copies = new Map(), dead = [];
  const none = { t: device.createTexture({ size: [1, 1], format: 'rgba8unorm', usage: TU.TEXTURE_BINDING | TU.COPY_DST }), id: texId++ }; none.v = none.t.createView();
  const noneS = { s: device.createSampler({}), id: -1 };
  function texture(u) {
    const base = cells[u], w = cells[u + 1], h = cells[u + 2], lv = cells[u + 11], times = cells[u + 12];
    if (base === GC.COPY) return copies.get(times) || none;
    let e = textures.get(base);
    if (e && e.times === times && e.w === w && e.h === h) return e;
    if (e) dead.push(e.t);
    const full = Math.floor(Math.log2(Math.max(w, h))) + 1, levels = Math.min(lv, full);
    const t = device.createTexture({ size: [w, h], format: 'rgba8unorm', mipLevelCount: levels, usage: TU.TEXTURE_BINDING | TU.COPY_DST });
    let at = base, lw = w, lh = h;
    for (let k = 0; k < levels; k++) {          // the core's texels have red in the top byte
      const n = lw * lh, src = cells.subarray(at, at + n), out = new Uint32Array(n); for (let i = 0; i < n; i++) { const v = src[i]; out[i] = (v >>> 24) | ((v >>> 8) & 0xff00) | ((v << 8) & 0xff0000) | (v << 24); }
      q.writeTexture({ texture: t, mipLevel: k }, out, { bytesPerRow: lw * 4 }, [lw, lh]); at += n; lw = Math.max(1, lw >> 1); lh = Math.max(1, lh >> 1);
    }
    e = { t, v: t.createView(), id: texId++, times, w, h }; textures.set(base, e); return e;
  }
  const groups = new Map(), gEnt = new Array(16);
  function texGroup(need) {
    let a = 0x811c9dc5 | 0, b = 0x1b873593, n = need, e = gEnt;
    for (let k = 0; k < 8; k++) { let t = none, s = noneS; if (need & (1 << k)) { const u = GC.TX + 16 * k; t = texture(u); s = sampler(u); a = Math.imul(a ^ t.id, 0x01000193) + s.id; b = Math.imul(b ^ (t.id * 131 + s.id + k), 0x85ebca6b); b ^= b >>> 15; } e[2 * k] = t; e[2 * k + 1] = s; }
    const key = (a >>> 0) * 1048576 + ((b >>> 0) & 0xfffff);
    let g = groups.get(key); if (g) return g;
    if (groups.size > 6000) groups.clear();
    g = device.createBindGroup({ layout: bgl1, entries: e.map((x, i) => ({ binding: i, resource: i & 1 ? x.s : x.v })) }); groups.set(key, g); return g;
  }
  // ---- uniforms, written when the registers behind them have changed
  const ver = k => cells[GC.GV + k], last = { px: -1, mat: -1, post: -1, lit: -1, reg: -1 };
  const fbits = new DataView(new ArrayBuffer(4)), fl = v => (fbits.setUint32(0, v >>> 0), fbits.getFloat32(0)), s11 = v => ((v & 0x7ff) ^ 0x400) - 0x400;
  const fogF = v => fl(((v & 0x80000) << 12) | ((v & 0x7f800) << 12) | ((v & 0x7ff) << 12));
  function next(r) { r.at = r.used++ * r.stride; return r.at >> 2; }
  function pxUniform(need) {
    const v = GC.GV, s = cells[v + 14] + cells[v + 3] + cells[v] + cells[v + 15] + cells[v + 8] + cells[v + 9] + cells[v + 10] + cells[v + 11] + cells[v + 19] + need * 1e9; if (s === last.px && R.px.at >= 0) return; last.px = s;
    const o = next(R.px), I = R.px.i, F = R.px.f;
    for (let k = 0; k < 32; k++) F[o + k] = i32[GC.TC + k]; for (let k = 16; k < 32; k++) { const v = i32[GC.TC + k] & 255; F[o + 16 + k] = (v + (v >> 7)) / 256; }
    for (let k = 0; k < 8; k++) if (need & (1 << k)) { const u = GC.TX + 16 * k; F[o + 48 + 4 * k] = 1 / (cells[u + 1] || 1); F[o + 49 + 4 * k] = 1 / (cells[u + 2] || 1); F[o + 50 + 4 * k] = i32[u + 8] / 32; }
    for (let k = 0, g = bp(0) & 15; k < g; k++) { F[o + 80 + 2 * k] = (bp(0x30 + 2 * k) & 0xffff) + 1; F[o + 81 + 2 * k] = (bp(0x31 + 2 * k) & 0xffff) + 1; }
    if ((bp(0) >> 16) & 7) for (let k = 0; k < 3; k++) { const a = bp(6 + 3 * k), b = bp(7 + 3 * k), c = bp(8 + 3 * k), sc = ((a >> 22) & 3) | (((b >> 22) & 3) << 2) | (((c >> 22) & 1) << 4); I[o + 96 + 8 * k] = s11(a); I[o + 97 + 8 * k] = s11(b); I[o + 98 + 8 * k] = s11(c); I[o + 99 + 8 * k] = 17 - sc; I[o + 100 + 8 * k] = s11(a >> 11); I[o + 101 + 8 * k] = s11(b >> 11); I[o + 102 + 8 * k] = s11(c >> 11); }
    I[o + 103] = bp(0xef) & 0xffffff; I[o + 111] = bp(0xf0) & 31; I[o + 119] = bp(0xf4) & 0xffffff;
    if ((bp(0xf1) >> 21) & 7) { F[o + 120] = fogF(bp(0xee)); F[o + 121] = fogF(bp(0xf1)); } F[o + 122] = bp(0xf3) & 255; F[o + 123] = (bp(0xf3) >> 8) & 255; const fc = bp(0xf2); F[o + 124] = (fc >> 16) & 255; F[o + 125] = (fc >> 8) & 255; F[o + 126] = fc & 255;
  }
  const xfPos = cells.subarray(GC.XFM, GC.XFM + 256), xfNrm = cells.subarray(GC.XFM + 0x400, GC.XFM + 0x460);
  function matUniform() { const s = ver(16); if (s === last.mat && R.mat.at >= 0) return; last.mat = s; const o = next(R.mat); R.mat.u.set(xfPos, o); R.mat.u.set(xfNrm, o + 256); }
  function postUniform() { const s = ver(17); if (s === last.post && R.post.at >= 0) return; last.post = s; const o = next(R.post); R.post.u.set(cells.subarray(GC.XFM + 0x500, GC.XFM + 0x600), o); }
  function litUniform() {
    const s = ver(20); if (s === last.lit && R.lit.at >= 0) return; last.lit = s;
    const o = next(R.lit), F = R.lit.f, col = (d, v) => { F[d] = v >>> 24; F[d + 1] = (v >>> 16) & 255; F[d + 2] = (v >>> 8) & 255; F[d + 3] = v & 255; };
    for (let k = 0; k < 8; k++) { const l = GC.XFM + 0x600 + 16 * k, d = o + 20 * k; col(d, cells[l + 3]); for (let j = 0; j < 3; j++) { F[d + 4 + j] = f32[l + 4 + j]; F[d + 8 + j] = f32[l + 7 + j]; F[d + 12 + j] = f32[l + 10 + j]; F[d + 16 + j] = f32[l + 13 + j]; } }
  }
  function regUniform() {
    const s = ver(18) * 65536 + ver(5); if (s === last.reg && R.reg.at >= 0) return; last.reg = s;
    const o = next(R.reg), F = R.reg.f, U = R.reg.u, col = (d, v) => { F[d] = v >>> 24; F[d + 1] = (v >>> 16) & 255; F[d + 2] = (v >>> 8) & 255; F[d + 3] = v & 255; };
    const x = GC.XFR; let d = o; for (let j = 0; j < 6; j++) F[d + j] = f32[x + 0x20 + j]; F[d + 6] = cells[x + 0x26];
    const so = bp(0x59), ox = ((so & 0x3ff) << 1) - 342, oy = (((so >> 10) & 0x3ff) << 1) - 342;
    d += 8; F[d] = f32[x + 0x1a]; F[d + 1] = f32[x + 0x1b]; F[d + 2] = f32[x + 0x1c]; F[d + 4] = f32[x + 0x1d] - 342 - ox; F[d + 5] = f32[x + 0x1e] - 342 - oy; F[d + 6] = f32[x + 0x1f];
    d += 8; col(d, cells[x + 0xa]); col(d + 4, cells[x + 0xb]); col(d + 8, cells[x + 0xc]); col(d + 12, cells[x + 0xd]); d += 16;
    for (let j = 0; j < 4; j++) U[d + j] = cells[x + 0xe + j]; d += 4; U[d] = cells[x + 9]; U[d + 1] = cells[x + 0x12] & 1; d += 4;
    for (let j = 0; j < 8; j++) { U[d + j] = cells[x + 0x40 + j]; U[d + 8 + j] = cells[x + 0x50 + j]; }
  }
  // ---- frames
  // Everything written over a field goes through buffers the processor has mapped: writeBuffer would wait for the GPU process to have taken the last field's.
  const staging = [], flight = [];
  function upload(todo) {
    let bytes = 0; for (const t of todo) bytes += t[2] * 4; bytes = Math.max(bytes + 8, 1);
    let s = staging.find(x => x.ready && x.size >= bytes);
    if (!s && staging.length >= 8) { for (const [src, from, n, dst, off] of todo) q.writeBuffer(dst, off, src, from, n); return device.createCommandEncoder().finish(); }      // (the GPU is far behind: wait for it)
    if (!s) { const size = Math.max(4 << 20, Math.ceil(bytes / 65536) * 65536); s = { size, ready: 1, b: device.createBuffer({ size, usage: BU.MAP_WRITE | BU.COPY_SRC, mappedAtCreation: true }) }; staging.push(s); }
    const up = device.createCommandEncoder(), to = new Uint32Array(s.b.getMappedRange()); let at = 0;
    for (const [src, from, n, dst, off] of todo) { to.set(src.subarray(from, from + n), at); up.copyBufferToBuffer(s.b, at * 4, dst, off, n * 4); at += n; }
    s.b.unmap(); s.ready = 0; flight.push(s); return up.finish();
  }
  let enc = null, pass = null, curPipe = null, curGroup = null, vSent = 0, iSent = 0, stats = { draws: 0, calls: 0, submits: 0, copies: 0 };
  function begin(clear) {
    if (!enc) enc = device.createCommandEncoder();
    pass = enc.beginRenderPass({ colorAttachments: [{ view: efbView, loadOp: clear ? 'clear' : 'load', clearValue: clear ? clear.c : undefined, storeOp: 'store' }], depthStencilAttachment: { view: zedView, depthLoadOp: clear ? 'clear' : 'load', depthClearValue: clear ? clear.z : undefined, depthStoreOp: 'store' } });
    pass.setIndexBuffer(ibuf, 'uint32'); pass.setVertexBuffer(0, vbuf); curPipe = curGroup = null; curPx = -1; setSc = -1;
  }
  // consecutive batches that need nothing set between them become one call
  let pend0 = 0, pendN = 0;
  const issue = () => { if (pendN) { pass.drawIndexed(pendN, 1, pend0); pendN = 0; stats.calls++; } };
  function end() { if (pass) { issue(); pass.end(); pass = null; } }
  function submit(again) {
    end();
    const vn = cells[GC.GV + 32], n = cells[GC.GV + 33], todo = [];
    if (vn > vSent) todo.push([cells, GC.GVB + vSent, vn - vSent, vbuf, vSent * 4]);
    if (n > iSent) todo.push([cells, GC.GIB + iSent, n - iSent, ibuf, iSent * 4]);
    for (const k in R) { const r = R[k]; if (r.used) todo.push([r.u, 0, r.used * r.stride >> 2, r.buf, 0]); r.used = 0; r.at = -1; }
    if (recHi > recLo) todo.push([recs, recLo * 8, (recHi - recLo) * 8, recBuf, recLo * 32]); recLo = RECS; recHi = 0;
    if (clrUsed > clrSent) todo.push([clrWords, clrSent * 64, (clrUsed - clrSent) * 64, clrBuf, clrSent * 256]); clrSent = clrUsed;
    if (cvUsed > cvSent) todo.push([cvWords, cvSent * 64, (cvUsed - cvSent) * 64, cvBuf, cvSent * 256]); cvSent = cvUsed;
    const list = []; if (todo.length) list.push(upload(todo)); if (enc) { list.push(enc.finish()); enc = null; stats.submits++; }
    if (list.length) q.submit(list); for (const s of flight) { s.ready = 0; s.b.mapAsync(GPUMapMode.WRITE).then(() => { s.ready = 1; }, () => { }); } flight.length = 0;
    vSent = vn; iSent = n; for (const t of dead) t.destroy(); dead.length = 0;
  }
  let lastKey = -1, lastVar = -1, lastFm = null, lastSum = -1, pFm = null, pMask = -1, pVer = -1, pPipe = null, gVer = -1, gNeed = -1, gGroup = null, sVer = -1, sx = 0, sy = 0, sw = 0, sh = 0, setSc = -1, curPx = -1; const offs = new Uint32Array(1);
  function draw(mask, vw, vn, ii, n) {
    const sum = ver(0) + ver(1) + ver(2) + ver(4) + ver(12) + ver(13) + ver(15); let fm = lastFm;
    variant(); if (sum !== lastSum) { lastSum = sum; lastKey = fragmentKey(); lastVar = -1; } if (lastVar !== varKey) { lastVar = varKey; fm = lastFm = fragmentModule(lastKey); }
    // scissor
    const sv = ver(2) + ver(5);
    if (sv !== sVer) {
      sVer = sv; const so = bp(0x59), ox = ((so & 0x3ff) << 1) - 342, oy = (((so >> 10) & 0x3ff) << 1) - 342, tl = bp(0x20), br = bp(0x21);
      const x0 = Math.max(0, ((tl >> 12) & 0x7ff) - 342 - ox), y0 = Math.max(0, (tl & 0x7ff) - 342 - oy), x1 = Math.min(640, ((br >> 12) & 0x7ff) - 341 - ox), y1 = Math.min(528, (br & 0x7ff) - 341 - oy); sx = x0 * scale; sy = y0 * scale; sw = (x1 - x0) * scale; sh = (y1 - y0) * scale; setSc = -1;
    }
    if (sw <= 0 || sh <= 0) return;
    const pv = ver(0) + ver(4); let pl = pPipe; if (pv !== pVer || fm !== pFm || mask !== pMask) { pl = pPipe = pipeline(fm, mask); pVer = pv; pFm = fm; pMask = mask; }
    // (the textures are looked up by the core when these have changed, and not otherwise)
    const tv = ver(0) + ver(2) + ver(8) + ver(9) + ver(10) + ver(11) + ver(19); let grp = gGroup; if (tv !== gVer || fm.used !== gNeed) { grp = gGroup = texGroup(fm.used); gVer = tv; gNeed = fm.used; }
    for (const k in R) if (R[k].used >= R[k].n) { submit(true); break; }        // (all four start again, so none of this draw's is lost)
    pxUniform(fm.used); matUniform(); postUniform(); litUniform(); regUniform();
    if (!pass) { begin(null); setSc = -1; }
    const id = cells[GC.GV + 49]; if (id >= RECS) return; const ro = 8 * id; recs[ro] = R.mat.at / 1408; recs[ro + 1] = R.post.at / 1024; recs[ro + 2] = R.lit.at / 640; recs[ro + 3] = R.reg.at / 256; recs[ro + 4] = cells[GC.CP + 0x30]; recs[ro + 5] = cells[GC.CP + 0x40]; if (id < recLo) recLo = id; if (id >= recHi) recHi = id + 1;
    if (pl !== curPipe || grp !== curGroup || R.px.at !== curPx || setSc !== sVer || pend0 + pendN !== ii) issue();
    if (pl !== curPipe) { pass.setPipeline(pl); curPipe = pl; }
    if (grp !== curGroup) { pass.setBindGroup(1, grp); curGroup = grp; }
    if (R.px.at !== curPx) { curPx = R.px.at; offs[0] = curPx; pass.setBindGroup(0, bg0, offs, 0, 1); }
    if (setSc !== sVer) { pass.setScissorRect(sx, sy, sw, sh); setSc = sVer; }
    if (!pendN) pend0 = ii; pendN += n; stats.draws++;
  }
  // a rectangle drawn over the frame buffer: clears, and conversions of copies
  const RECT = 'struct Q { @builtin(position) p: vec4f, @location(0) uv: vec2f };\n@vertex fn vs(@builtin(vertex_index) i: u32) -> Q { let c = vec2f(f32((i << 1u) & 2u), f32(i & 2u)); var o: Q; o.uv = c; o.p = vec4f(c * vec2f(2.0, -2.0) + vec2f(-1.0, 1.0), 0.0, 1.0); return o; }\n';
  const clrBuf = device.createBuffer({ size: 256 * 256, usage: BU.UNIFORM | BU.COPY_DST }), clrData = new Float32Array(64 * 256), clrWords = new Uint32Array(clrData.buffer); let clrUsed = 0, clrSent = 0;
  const clrBgl = device.createBindGroupLayout({ entries: [{ binding: 0, visibility: ST.FRAGMENT, buffer: { hasDynamicOffset: true, minBindingSize: 32 } }] }), clrBg = device.createBindGroup({ layout: clrBgl, entries: [{ binding: 0, resource: { buffer: clrBuf, size: 32 } }] });
  const clrMod = device.createShaderModule({ code: RECT + 'struct C { c: vec4f, z: vec4f };\n@group(0) @binding(0) var<uniform> U: C;\nstruct O { @location(0) c: vec4f, @builtin(frag_depth) z: f32 };\n@fragment fn fs(q: Q) -> O { var o: O; o.c = U.c; o.z = U.z.x; return o; }' }), clrPipes = new Map();
  function clearRect(x, y, w, h, c, z, mask, doZ) {
    const key = mask * 2 + (doZ ? 1 : 0); let p = clrPipes.get(key);
    if (!p) { p = device.createRenderPipeline({ layout: device.createPipelineLayout({ bindGroupLayouts: [clrBgl] }), vertex: { module: clrMod, entryPoint: 'vs' }, fragment: { module: clrMod, entryPoint: 'fs', targets: [{ format: 'rgba8unorm', writeMask: mask }] }, primitive: { topology: 'triangle-list' }, depthStencil: { format: 'depth32float', depthCompare: 'always', depthWriteEnabled: doZ } }); clrPipes.set(key, p); }
    if (clrUsed >= 256) { submit(true); clrUsed = clrSent = 0; }
    const o = clrUsed++; clrData.set([c[0], c[1], c[2], c[3], z, 0, 0, 0], o * 64);
    if (!pass) begin(null); issue();
    pass.setPipeline(p); pass.setBindGroup(0, clrBg, [o * 256]); pass.setScissorRect(x * scale, y * scale, w * scale, h * scale); pass.draw(3); curPipe = curGroup = null; curPx = -1; setSc = -1;
  }
  const cvSamp = device.createSampler({ magFilter: 'linear', minFilter: 'linear' }), cvPipes = new Map();
  function convertPipe(kind) {
    let p = cvPipes.get(kind); if (p) return p;
    const E = { r: 'vec4f(c.r)', y: 'vec4f(y)', a: 'vec4f(c.a)', g: 'vec4f(c.g)', b: 'vec4f(c.b)', ya: 'vec4f(y, y, y, c.a)', ra: 'vec4f(c.r, c.r, c.r, c.a)', rg: 'vec4f(c.r, c.r, c.r, c.g)', gb: 'vec4f(c.g, c.g, c.g, c.b)', rgb: 'vec4f(c.rgb, 1.0)', rgba: 'c' }[kind];
    const code = RECT + `@group(0) @binding(0) var t: texture_2d<f32>; @group(0) @binding(1) var s: sampler; struct K { r: vec4f };\n@group(0) @binding(2) var<uniform> U: K;\n@fragment fn fs(q: Q) -> @location(0) vec4f { let c = textureSample(t, s, U.r.xy + q.uv * U.r.zw); let y = dot(c.rgb, vec3f(0.257, 0.504, 0.098)) + 0.0627; return ${E}; }`;
    const m = device.createShaderModule({ code }); p = device.createRenderPipeline({ layout: 'auto', vertex: { module: m, entryPoint: 'vs' }, fragment: { module: m, entryPoint: 'fs', targets: [{ format: 'rgba8unorm' }] }, primitive: { topology: 'triangle-list' } }); cvPipes.set(kind, p); return p;
  }
  const zPipes = new Map();
  function zPipe(kind) {
    let p = zPipes.get(kind); if (p) return p;
    const E = { z8: 'vec4f(f32((z >> 16u) & 255u) / 255.0)', z16: 'vec4f(vec3f(f32((z >> 16u) & 255u)), f32((z >> 8u) & 255u)) / 255.0', z24: 'vec4f(f32((z >> 16u) & 255u), f32((z >> 8u) & 255u), f32(z & 255u), 255.0) / 255.0' }[kind];
    const code = RECT + `@group(0) @binding(0) var t: texture_depth_2d; struct K { r: vec4f };\n@group(0) @binding(2) var<uniform> U: K;\n@fragment fn fs(q: Q) -> @location(0) vec4f { let d = textureLoad(t, vec2i(q.p.xy * U.r.zw + U.r.xy), 0); let z = u32(d * 16777216.0); return ${E}; }`;
    const m = device.createShaderModule({ code }); p = device.createRenderPipeline({ layout: 'auto', vertex: { module: m, entryPoint: 'vs' }, fragment: { module: m, entryPoint: 'fs', targets: [{ format: 'rgba8unorm' }] }, primitive: { topology: 'triangle-list' } }); zPipes.set(kind, p); return p;
  }
  const cvBuf = device.createBuffer({ size: 256 * 64, usage: BU.UNIFORM | BU.COPY_DST }), cvData = new Float32Array(64 * 64), cvWords = new Uint32Array(cvData.buffer); let cvUsed = 0, cvSent = 0;
  function copy(reg) {
    stats.copies++;
    const tl = bp(0x49), wh = bp(0x4a), x = tl & 0x3ff, y = (tl >> 10) & 0x3ff, w = Math.min(640 - x, (wh & 0x3ff) + 1), h = Math.min(528 - y, ((wh >> 10) & 0x3ff) + 1), dst = (bp(0x4b) << 5) & 0x1ffffff;
    end(); if (!enc) enc = device.createCommandEncoder();
    if (reg & 0x4000) {
      enc.copyTextureToTexture({ texture: efb, origin: [x * scale, y * scale] }, { texture: shown }, [w * scale, h * scale]); shownW = w * scale; shownH = h * scale; api.fresh = true;
    } else {
      const serial = cells[GC.GV + 48], half = (reg >> 9) & 1, fm = (reg >> 3) & 15, real = (fm >> 1) + ((fm & 1) * 8), inten = (reg >> 15) & 1, isZ = (bp(0x43) & 7) === 3, cw = Math.max(1, (half ? w >> 1 : w)), ch = Math.max(1, (half ? h >> 1 : h)), tw = cw * scale, th = ch * scale;
      const old = copies.get('at' + dst); let e;
      if (old && old.tw === tw && old.th === th) e = old; else { if (old) dead.push(old.t); const t = device.createTexture({ size: [tw, th], format: 'rgba8unorm', usage: TU.TEXTURE_BINDING | TU.RENDER_ATTACHMENT }); e = { t, v: t.createView(), id: texId++, tw, th }; }
      if (old) copies.delete(old.serial); e.serial = serial; copies.set(serial, e); copies.set('at' + dst, e);
      const noA = (bp(0x43) & 7) !== 1; let kind;
      if (isZ) kind = real === 6 ? 'z24' : real === 3 || real === 11 || real === 12 ? 'z16' : 'z8';
      else if (inten) kind = real === 2 || real === 3 ? 'ya' : real === 4 ? 'rgb' : real === 5 || real === 6 ? 'rgba' : 'y';
      else kind = { 0: 'r', 1: 'r', 2: 'ra', 3: 'ra', 4: 'rgb', 5: 'rgba', 6: 'rgba', 7: 'a', 8: 'r', 9: 'g', 10: 'b', 11: 'rg', 12: 'gb' }[real] || 'rgba';
      if (noA && kind === 'rgba') kind = 'rgb';
      if (cvUsed >= 64) { submit(true); cvUsed = cvSent = 0; enc = device.createCommandEncoder(); }
      const o = cvUsed++ * 256, p = isZ ? zPipe(kind) : convertPipe(kind);
      cvData.set(isZ ? [x * scale, y * scale, half ? 2 : 1, half ? 2 : 1] : [x / 640, y / 528, w / 640, h / 528], o >> 2);
      const bg = device.createBindGroup({ layout: p.getBindGroupLayout(0), entries: isZ ? [{ binding: 0, resource: zedView }, { binding: 2, resource: { buffer: cvBuf, offset: o, size: 16 } }] : [{ binding: 0, resource: efbView }, { binding: 1, resource: cvSamp }, { binding: 2, resource: { buffer: cvBuf, offset: o, size: 16 } }] });
      const rp = enc.beginRenderPass({ colorAttachments: [{ view: e.v, loadOp: 'clear', storeOp: 'store' }] }); rp.setPipeline(p); rp.setBindGroup(0, bg); rp.draw(3); rp.end();
    }
    if (reg & 0x800) {
      const ar = bp(0x4f), gb = bp(0x50), z = (bp(0x51) & 0xffffff) / 16777216, m = bp(0x41), mask = (m & 8 ? 7 : 0) | (m & 16 ? 8 : 0), doZ = !!(bp(0x40) & 16), c = [(ar & 255) / 255, ((gb >> 8) & 255) / 255, (gb & 255) / 255, ((ar >> 8) & 255) / 255];
      if (mask || doZ) clearRect(x, y, w, h, c, z, mask, doZ);
    }
  }
  // ---- showing the picture
  const ctx = canvas ? canvas.getContext('webgpu') : null, fmt = ctx ? navigator.gpu.getPreferredCanvasFormat() : 'rgba8unorm';
  if (ctx) ctx.configure({ device, format: fmt, alphaMode: 'opaque' });
  const shMod = device.createShaderModule({ code: RECT + '@group(0) @binding(0) var t: texture_2d<f32>; @group(0) @binding(1) var s: sampler; struct K { r: vec4f };\n@group(0) @binding(2) var<uniform> U: K;\n@fragment fn fs(q: Q) -> @location(0) vec4f { return vec4f(textureSample(t, s, q.uv * U.r.xy).rgb, 1.0); }' });
  const shPipe = device.createRenderPipeline({ layout: 'auto', vertex: { module: shMod, entryPoint: 'vs' }, fragment: { module: shMod, entryPoint: 'fs', targets: [{ format: fmt }] }, primitive: { topology: 'triangle-list' } });
  const shBuf = device.createBuffer({ size: 16, usage: BU.UNIFORM | BU.COPY_DST }), showing = () => { shBg = device.createBindGroup({ layout: shPipe.getBindGroupLayout(0), entries: [{ binding: 0, resource: shown.createView() }, { binding: 1, resource: cvSamp }, { binding: 2, resource: { buffer: shBuf } }] }); }; showing();
  // what the display shows when that is not a frame buffer copy: a picture in memory (a film), which the core has worked out, or nothing
  let source = 1, memTex = null, memBg = null, memW = 0, memH = 0;
  function display(mode) {
    if (mode === 2) {
      if (!memTex) { memTex = device.createTexture({ size: [640, 576], format: 'rgba8unorm', usage: TU.TEXTURE_BINDING | TU.COPY_DST }); memBg = device.createBindGroup({ layout: shPipe.getBindGroupLayout(0), entries: [{ binding: 0, resource: memTex.createView() }, { binding: 1, resource: cvSamp }, { binding: 2, resource: { buffer: shBuf } }] }); }
      memW = cells[0x3c0]; memH = cells[0x3c1]; if (memW && memH) q.writeTexture({ texture: memTex }, cells.subarray(0x110000, 0x110000 + 640 * memH), { bytesPerRow: 2560 }, [640, memH]); api.fresh = true;
    } else if (mode !== source) api.fresh = true;
    source = mode;
  }
  // another size from now on: what has been drawn, and its depths, are carried over
  let rePipe = null;
  function resize(n) {
    if (n === scale) return; submit(true); const old = [efb, zed, shown], from = [efbView, zedView], k = scale / n; surfaces(n); showing(); sVer = -1; shownW = 640 * n; shownH = 480 * n; api.fresh = false;
    if (!rePipe) { const m = device.createShaderModule({ code: RECT + '@group(0) @binding(0) var t: texture_2d<f32>; @group(0) @binding(1) var d: texture_depth_2d; struct K { r: vec4f };\n@group(0) @binding(2) var<uniform> U: K;\nstruct O { @location(0) c: vec4f, @builtin(frag_depth) z: f32 };\n@fragment fn fs(q: Q) -> O { let p = vec2i(q.p.xy * U.r.x); var o: O; o.c = textureLoad(t, p, 0); o.z = textureLoad(d, p, 0); return o; }' });
      rePipe = device.createRenderPipeline({ layout: 'auto', vertex: { module: m, entryPoint: 'vs' }, fragment: { module: m, entryPoint: 'fs', targets: [{ format: 'rgba8unorm' }] }, primitive: { topology: 'triangle-list' }, depthStencil: { format: 'depth32float', depthCompare: 'always', depthWriteEnabled: true } }); }
    const u = device.createBuffer({ size: 16, usage: BU.UNIFORM | BU.COPY_DST }); q.writeBuffer(u, 0, new Float32Array([k, 0, 0, 0])); begin({ c: [0, 0, 0, 0], z: 1 }); pass.setPipeline(rePipe);
    pass.setBindGroup(0, device.createBindGroup({ layout: rePipe.getBindGroupLayout(0), entries: [{ binding: 0, resource: from[0] }, { binding: 1, resource: from[1] }, { binding: 2, resource: { buffer: u } }] })); pass.draw(3); submit(true); for (const t of old) t.destroy(); u.destroy();
  }
  const api = {
    device, errors, stats, fresh: false, draw, copy, resize, size: () => scale, display,
    // before a field: the vertex and index regions start again
    field() { submit(true); vSent = iSent = 0; clrUsed = clrSent = cvUsed = cvSent = 0; cells[GC.GV + 32] = cells[GC.GV + 33] = cells[GC.GV + 34] = cells[GC.GV + 36] = cells[GC.GV + 49] = 0; },
    present() {
      submit(true); if (!ctx) return; q.writeBuffer(shBuf, 0, new Float32Array(source === 2 ? [memW / 640, memH / 576, 0, 0] : [shownW / W, shownH / H, 0, 0]));
      const e = device.createCommandEncoder(), p = e.beginRenderPass({ colorAttachments: [{ view: ctx.getCurrentTexture().createView(), loadOp: 'clear', storeOp: 'store' }] }); if (source !== 3) { p.setPipeline(shPipe); p.setBindGroup(0, source === 2 ? memBg : shBg); p.draw(3); } p.end(); q.submit([e.finish()]); api.fresh = false;
    },
    // the picture as bytes (for tests)
    async grab() {
      if (source === 2) { const o = new Uint8Array(memW * memH * 4), b = new Uint8Array(cells.buffer, cells.byteOffset + 4 * 0x110000, 2560 * memH); for (let k = 0; k < memH; k++) o.set(b.subarray(k * 2560, k * 2560 + memW * 4), k * memW * 4); return { w: memW, h: memH, data: o }; }
      submit(true); const row = Math.ceil(shownW * 4 / 256) * 256, b = device.createBuffer({ size: row * shownH, usage: BU.COPY_DST | BU.MAP_READ }), e = device.createCommandEncoder();
      e.copyTextureToBuffer({ texture: shown }, { buffer: b, bytesPerRow: row }, [shownW, shownH]); q.submit([e.finish()]); await b.mapAsync(GPUMapMode.READ); const a = new Uint8Array(b.getMappedRange()), o = new Uint8Array(shownW * shownH * 4);
      for (let k = 0; k < shownH; k++) o.set(a.subarray(k * row, k * row + shownW * 4), k * shownW * 4); b.unmap(); b.destroy(); return { w: shownW, h: shownH, data: o };
    },
    counts: () => ({ fragments: fmade, vertices: vmods.size, pipelines: pipes.size, textures: textures.size, groups: groups.size }),
    shaders: () => [...fmods.values()].flatMap(b => [...b.by.values()].map(m => m.code)),
  };
  return api;
}
