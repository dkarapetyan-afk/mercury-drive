// How fast does emulated code run when it is translated to WebAssembly at run time instead of interpreted?
// Run through tools/translate_probe.py, which writes the two generated disc images and the loop's machine code.
// One R3000A loop (load with its delay, arithmetic, shifts, store, branch with delay slot) is run three ways on the
// core's own memory: by the core's interpreter, by a WebAssembly function generated here from the loop's machine code
// with the registers left in the core's cells, and by a second one that keeps them in WebAssembly locals. The two
// generated functions are checked against a plain JavaScript model of the loop before they are timed. This is a
// measurement of what the technique could give, not a translator the core uses.
const fs = require('fs'); const K = process.argv[2] + '/', J = JSON.parse(fs.readFileSync(K + 'bench.json'));
const PS = 0x4d0000, RAM = 0x390000, IDLE = PS + 3590;
const leb = n => { const o = []; do { let b = n & 127; n >>>= 7; if (n) b |= 128; o.push(b) } while (n); return o };
const sleb = n => { const o = []; for (;;) { const b = n & 127; n >>= 7; if ((n === 0 && !(b & 64)) || (n === -1 && (b & 64))) { o.push(b); break } o.push(b | 128) } return o };
function translate(loop, cellBase, cached) {
  // code bytes for: func (param budget) (result budget left); locals: 1..32 guest registers (when cached), 33 pending-load value, 34..36 scratch
  const c = [], reg = r => cellBase + 4 * (PS + r), LV = 33, A = 34, B = 35, used = new Set();
  const get = r => { if (r === 0) c.push(0x41, 0); else if (cached) { used.add(r); c.push(0x20, r) } else c.push(0x41, 0, 0x28, 2, ...leb(reg(r))) };
  const setFrom = (r, emit) => { if (r === 0) { emit(); c.push(0x1a); return } if (cached) { used.add(r); emit(); c.push(0x21, r) } else { c.push(0x41, 0); emit(); c.push(0x36, 2, ...leb(reg(r))) } };
  const ramAddr = (rs, imm) => { get(rs); c.push(0x41, ...sleb(imm), 0x6a, 0x41, ...sleb(0x1ffffc), 0x71) };          // (rs + imm) & 0x1ffffc
  const ramBase = cellBase + 4 * RAM; let pending = 0;                                                               // register a load is on its way to
  const body = (o) => {
    const op = o >>> 26, rs = (o >>> 21) & 31, rt = (o >>> 16) & 31, rd = (o >>> 11) & 31, sa = (o >>> 6) & 31, fn = o & 63, imm = (o << 16) >> 16, was = pending; pending = 0;
    // operands are read before a load in flight lands, as the interpreter does
    get(rs); c.push(0x21, A); get(rt); c.push(0x21, B);
    if (was) setFrom(was, () => c.push(0x20, LV));
    const a = () => c.push(0x20, A), b = () => c.push(0x20, B);
    if (op === 0x23) { c.push(0x20, A, 0x41, ...sleb(imm), 0x6a, 0x41, ...sleb(0x1ffffc), 0x71, 0x28, 2, ...leb(ramBase), 0x21, LV); pending = rt }
    else if (op === 0x2b) { c.push(0x20, A, 0x41, ...sleb(imm), 0x6a, 0x41, ...sleb(0x1ffffc), 0x71); b(); c.push(0x36, 2, ...leb(ramBase)) }
    else if (op === 0x09) setFrom(rt, () => { a(); c.push(0x41, ...sleb(imm), 0x6a) });
    else if (op === 0x0d) setFrom(rt, () => { a(); c.push(0x41, ...sleb(o & 0xffff), 0x72) });
    else if (op === 0x0c) setFrom(rt, () => { a(); c.push(0x41, ...sleb(o & 0xffff), 0x71) });
    else if (op === 0x0f) setFrom(rt, () => c.push(0x41, ...sleb((o & 0xffff) << 16)));
    else if (op === 0 && fn === 0x21) setFrom(rd, () => { a(); b(); c.push(0x6a) });
    else if (op === 0 && fn === 0x23) setFrom(rd, () => { a(); b(); c.push(0x6b) });
    else if (op === 0 && fn === 0x24) setFrom(rd, () => { a(); b(); c.push(0x71) });
    else if (op === 0 && fn === 0x25) setFrom(rd, () => { a(); b(); c.push(0x72) });
    else if (op === 0 && fn === 0x26) setFrom(rd, () => { a(); b(); c.push(0x73) });
    else if (op === 0 && fn === 0x00) setFrom(rd, () => { b(); c.push(0x41, sa, 0x74) });
    else if (op === 0 && fn === 0x02) setFrom(rd, () => { b(); c.push(0x41, sa, 0x76) });
    else if (op === 0 && fn === 0x03) setFrom(rd, () => { b(); c.push(0x41, sa, 0x75) });
    else if (op === 0 && fn === 0x2b) setFrom(rd, () => { a(); b(); c.push(0x49) });
    else throw new Error('instruction not in the prototype: ' + o.toString(16));
  };
  const n = loop.length, br = loop[n - 2]; if ((br >>> 26) !== 5 && (br >>> 26) !== 4) throw new Error('loop must end in beq/bne and its delay slot');
  c.push(0x03, 0x40);                                                                    // loop
  for (let i = 0; i < n - 2; i++) body(loop[i]);
  // the branch reads its operands, then the delay slot runs, then the branch is taken or not
  const C = 36; { const rs = (br >>> 21) & 31, rt = (br >>> 16) & 31, was = pending; pending = 0; get(rs); get(rt); c.push((br >>> 26) === 5 ? 0x47 : 0x46, 0x21, C); if (was) setFrom(was, () => c.push(0x20, LV)) }
  body(loop[n - 1]); if (pending) { setFrom(pending, () => c.push(0x20, LV)); pending = 0 }
  c.push(0x20, 0, 0x41, ...sleb(n), 0x6b, 0x22, 0, 0x41, ...sleb(n), 0x4e);                // budget -= n; budget >= n ?
  c.push(0x20, C, 0x71, 0x0d, 0, 0x0b);                                                  // and branch taken: go round again
  const pre = [], post = [];
  if (cached) for (const r of used) { pre.push(0x41, 0, 0x28, 2, ...leb(reg(r)), 0x21, r); post.push(0x41, 0, 0x20, r, 0x36, 2, ...leb(reg(r))) }
  const code = [1, 36, 0x7f, ...pre, ...c, ...post, 0x20, 0, 0x0b], sec = (id, b) => [id, ...leb(b.length), ...b];
  const imp = [1, 3, 0x65, 0x6e, 0x76, 6, 0x6d, 0x65, 0x6d, 0x6f, 0x72, 0x79, 2, 0, 1], exp = [1, 3, 0x72, 0x75, 0x6e, 0, 0];
  return new Uint8Array([0, 0x61, 0x73, 0x6d, 1, 0, 0, 0, ...sec(1, [1, 0x60, 1, 0x7f, 1, 0x7f]), ...sec(2, imp), ...sec(3, [1, 0]), ...sec(7, exp), ...sec(10, [1, ...leb(code.length), ...code])]);
}
(async () => {
  const boot = async iso => { const { instance } = await WebAssembly.instantiate(fs.readFileSync('web/drive.wasm'), {}); const m = instance.exports, b = fs.readFileSync(K + iso);
    new Uint8Array(m.memory.buffer, m.md_cart_ptr(), b.length).set(b); m.md_load(b.length); return m };
  const cellsOf = m => new Uint32Array(m.memory.buffer, m.md_debug_ptr(), 0x600000), ms = () => Number(process.hrtime.bigint()) / 1e6;
  const timeFrames = (m, n) => { const t = ms(); for (let i = 0; i < n; i++) m.md_step(0); return (ms() - t) / n };
  // 1. the interpreter, and the same machine with nothing to interpret (a loop the core proves idle and leaves out)
  const mi = await boot('bench.iso'), ci = cellsOf(mi); if (ci[55] !== 4) throw new Error('not detected as PlayStation'); ci[IDLE + 1] = 0; mi.md_step(0);
  const clock0 = ci[IDLE + 5], left0 = ci[IDLE + 8], tI = (timeFrames(mi, 100), timeFrames(mi, 400)), per = (ci[IDLE + 5] - clock0) / 500, skipped = ci[IDLE + 8] - left0;
  const mh = await boot('halt.iso'), ch = cellsOf(mh); mh.md_step(0); const tH = (timeFrames(mh, 100), timeFrames(mh, 400));
  const nsI = (tI - tH) * 1e6 / per;
  console.log(`interpreter: ${tI.toFixed(3)} ms a frame running ${per.toFixed(0)} instructions (none left out: ${skipped === 0}); the machine with an idle program: ${tH.toFixed(3)} ms; so ${nsI.toFixed(2)} ns an instruction`);
  // 2. the same loop translated; checked against a plain JavaScript model of the ten instructions first
  for (const cached of [false, true]) {
    const m = await boot('halt.iso'), c = cellsOf(m), base = m.md_debug_ptr(), bytes = translate(J.loop, base, cached), t0 = ms();
    const inst = new WebAssembly.Instance(new WebAssembly.Module(bytes), { env: { memory: m.memory } }), compileMs = ms() - t0, run = inst.exports.run, P = PS;
    const seed = () => { for (let i = 0; i < 4096; i++) c[RAM + 0x40000 + i] = Math.imul(i + 1, 0x9e3779b1) >>> 0; c[P + 2] = 0; c[P + 3] = 0x1234; c[P + 8] = 7; c[P + 11] = 0; c[P + 16] = 0x80100000; c[P + 17] = 0x80104000 };
    // model: one pass at a time, with the load landing one instruction late
    seed(); const mem = new Uint32Array(4096); for (let i = 0; i < 4096; i++) mem[i] = c[RAM + 0x40000 + i]; let v0 = 0, v1 = 0x1234, t0r = 7, t1 = 0, t2 = 0, t3 = 0, s0 = 0x80100000 | 0;
    const passes = 4096 * 3 + 100; for (let k = 0; k < passes; k++) { if ((s0 >>> 0) === 0x80104000) s0 = 0x80100000 | 0; const ld = mem[((s0 >>> 0) - 0x80100000) >>> 2]; s0 = (s0 + 4) | 0; t0r = ld | 0; v0 = (v0 + t0r) | 0; v1 ^= v0; t1 = v0 << 3; t2 = v0 >>> 29; v0 = t1 | t2; mem[((s0 >>> 0) - 4 - 0x80100000) >>> 2] = v1 >>> 0; t3 = (t3 + 1) | 0 }
    let left = passes * 10; while (left >= 10) { if (c[P + 16] === 0x80104000) c[P + 16] = 0x80100000; const r = run(left); if (r === left) throw new Error('no progress'); left = r }
    let same = (c[P + 2] | 0) === v0 && (c[P + 3] | 0) === v1 && (c[P + 16] | 0) === s0 && (c[P + 11] | 0) === t3 && (c[P + 8] | 0) === t0r; for (let i = 0; i < 4096 && same; i++) same = c[RAM + 0x40000 + i] === mem[i];
    // timing: as many instructions as the interpreter runs in 400 frames
    seed(); const total = Math.round(per) * 400; left = total; const t1s = ms(); while (left >= 10) { if (c[P + 16] === 0x80104000) c[P + 16] = 0x80100000; left = run(left) } const el = ms() - t1s;
    console.log(`translated, registers ${cached ? 'in WebAssembly locals' : 'in the core cells'}: ${(el * 1e6 / total).toFixed(2)} ns an instruction (${(nsI / (el * 1e6 / total)).toFixed(1)} times the interpreter); matches the model: ${same}; module ${bytes.length} bytes, compiled and instantiated in ${compileMs.toFixed(2)} ms`);
  }
})().catch(e => { console.error('FAILED', e.message); process.exit(1) });
