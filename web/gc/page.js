// The player: loads the translated program, feeds it the disc and the controllers, and shows its picture and sound.
const $ = id => document.getElementById(id), say = t => { $('state').textContent = t; };
const DIVISOR = { DI: 0x220, PAD: 0x300, HOST: 0x3c0, AUDIO: 0x170000, GS: 0x9180 };
let core = null, cells = null, gpu = null, chosen = 1, disc = null, playing = false, epoch = 0, nextField = 0, ac = null, gain = null, nextSound = 0, fields = 0, muted = false;
const fetched = new Map();                        // disc ranges read ahead: offset -> bytes
let missed = 0;
const env = {
  gc_host_draw: (m, v, vn, i, n) => gpu.draw(m, v, vn, i, n), gc_host_copy: r => gpu.copy(r >>> 0),
  gc_host_disc: (off, len, ptr) => {
    off >>>= 0; const dst = new Uint8Array(core.memory.buffer, ptr, len);
    for (const [o, b] of fetched) if (off >= o && off + len <= o + b.length) { dst.set(b.subarray(off - o, off - o + len)); return 1; }
    missed++; return 0;                            // (not here yet: the drive is busy for a little longer)
  },
};
async function moduleBytes() {
  const tag = $('module'); if (tag && tag.textContent.trim()) { const raw = Uint8Array.from(atob(tag.textContent.trim()), c => c.charCodeAt(0)); tag.textContent = ''; return new Response(new Blob([raw]).stream().pipeThrough(new DecompressionStream('gzip'))).arrayBuffer(); }
  const r = await fetch('game.wasm'); if (!r.ok) throw new Error('The translated program (game.wasm) was not found next to this page.'); return r.arrayBuffer();
}
async function loadModule() {
  say('Compiling the program…'); const inst = await WebAssembly.instantiate(await moduleBytes(), { env }); core = inst.instance.exports;
  cells = new Uint32Array(core.memory.buffer, core.gc_cells_ptr(), 0x900000);
}
const fileSource = f => ({ size: f.size, read: async (o, n) => new Uint8Array(await f.slice(o, o + n).arrayBuffer()) });
async function openDisc(src) {
  disc = await gcDiscOpen(src); const h = await disc.read(0, 0x440), id = new TextDecoder().decode(h.subarray(0, 6)), dv = new DataView(h.buffer, h.byteOffset, h.byteLength);
  if (id !== GAME.id || h[7] !== GAME.revision) throw new Error('This page was made from ' + GAME.title + ' (' + GAME.id + ', revision ' + GAME.revision + '); the disc is ' + id + ' revision ' + h[7] + '.');
  // everything the disc's loader reads: from the start to the end of the file table
  const end = dv.getUint32(0x424) + dv.getUint32(0x428); say('Reading the disc…'); fetched.clear(); fetched.set(0, await disc.read(0, end + 0x8000));
  if (!core.gc_boot()) throw new Error('The disc did not start.');
  fetched.clear(); fields = 0; await cardLoad(); await gpuStart();
}
async function gpuStart() { if (!gpu) gpu = await gcGpuCreate($('screen'), cells, { scale: chosen = +$('scale').value || 1 }); cells[DIVISOR.GS + 63] = 1; }
// A disc command that is under way: the reading of it is begun as soon as the field that gave it is over, and the drive is busy until it has come. (Tests wait for what this returns, so that their runs are all alike.)
let wanted = null;
function discAhead() {
  const d = DIVISOR.DI; if (!(cells[d + 7] & 1) || cells[d + 2] >>> 24 !== 0xa8) { return null; }
  const off = (cells[d + 2] & 0xff) === 0x40 ? 0 : (cells[d + 3] * 4) >>> 0, len = cells[d + 6], key = off + ':' + len;
  if (wanted && wanted.key === key) return wanted.ready ? null : wanted.promise;
  const w = wanted = { key, ready: false }; w.promise = disc.read(off, len).then(b => { fetched.clear(); fetched.set(off, b); w.ready = true; }, e => { playing = false; say('The disc could not be read: ' + e.message); console.error(e); }); return w.promise;
}
// ---- controllers
const KEYS = { ArrowLeft: 'L', ArrowRight: 'R', ArrowUp: 'U', ArrowDown: 'D', KeyX: 0x100, KeyZ: 0x200, KeyC: 0x400, KeyV: 0x800, KeyD: 0x10, KeyA: 'TL', KeyS: 'TR', Enter: 0x1000, KeyJ: 'cL', KeyL: 'cR', KeyI: 'cU', KeyK: 'cD', KeyF: 1, KeyH: 2, KeyG: 4, KeyT: 8, ShiftLeft: 'walk', ShiftRight: 'walk' };
const held = new Set(); addEventListener('keydown', e => { if (KEYS[e.code] !== undefined && !e.ctrlKey && !e.altKey && !e.metaKey) { held.add(KEYS[e.code]); e.preventDefault(); } }); addEventListener('keyup', e => held.delete(KEYS[e.code])); addEventListener('blur', () => held.clear());
function pads() {
  const P = DIVISOR.PAD, gps = [...(navigator.getGamepads ? navigator.getGamepads() : [])].filter(g => g && g.connected !== false), key = $('keys').checked;
  for (let k = 0; k < 4; k++) {
    let b = 0, x = 128, y = 128, cx = 128, cy = 128, l = 0, r = 0, on = k === 0 ? 1 : 0; const g = gps[k];
    if (g) {
      on = 1; if (!gcAsk) [b, x, y, cx, cy, l, r] = gcPadRead(g);
    }
    if (k === 0 && key) {
      for (const h of held) if (typeof h === 'number') b |= h;
      const amt = held.has('walk') ? 45 : 100, dx = (held.has('R') ? 1 : 0) - (held.has('L') ? 1 : 0), dy = (held.has('U') ? 1 : 0) - (held.has('D') ? 1 : 0), m = dx && dy ? .75 : 1; if (dx) x = 128 + Math.round(dx * amt * m); if (dy) y = 128 + Math.round(dy * amt * m);
      const ex = (held.has('cR') ? 1 : 0) - (held.has('cL') ? 1 : 0), ey = (held.has('cU') ? 1 : 0) - (held.has('cD') ? 1 : 0); if (ex) cx = 128 + 100 * ex; if (ey) cy = 128 + 100 * ey;
      if (held.has('TL')) { l = 255; b |= 0x40; } if (held.has('TR')) { r = 255; b |= 0x20; }
    }
    if (forced[k]) [b, x, y, cx, cy, l, r] = forced[k];
    const c = P + 8 * k; cells[c] = on; cells[c + 1] = b; cells[c + 2] = x; cells[c + 3] = y; cells[c + 4] = cx; cells[c + 5] = cy; cells[c + 6] = l; cells[c + 7] = r;
  }
}
const forced = [null, null, null, null];           // for tests
// the motor in a controller, when the game runs it
const buzz = [0, 0, 0, 0];
function rumble() { const gps = [...(navigator.getGamepads ? navigator.getGamepads() : [])].filter(g => g && g.connected !== false); for (let k = 0; k < 4; k++) { const on = (cells[0x240 + 3 * k] & 3) === 1, g = gps[k]; if (on && g && g.vibrationActuator && g.vibrationActuator.playEffect && performance.now() - buzz[k] > 90) { buzz[k] = performance.now(); g.vibrationActuator.playEffect('dual-rumble', { duration: 120, strongMagnitude: .8, weakMagnitude: .5 }).catch(() => { }); } } }
// ---- the memory card in slot A, kept in this browser
const CARD = { at: 0x2800000 >> 2, words: 0x200000 >> 2, cell: 0x3d7 }; let cardSeen = 0, cardQuiet = 0, cardSaved = 0;
const cardDb = () => new Promise((ok, no) => { const r = indexedDB.open('mercury-drive-' + GAME.name, 1); r.onupgradeneeded = () => r.result.createObjectStore('card'); r.onsuccess = () => ok(r.result); r.onerror = () => no(r.error); });
const cardDo = (mode, f) => cardDb().then(db => new Promise((ok, no) => { const t = db.transaction('card', mode), q = f(t.objectStore('card')); t.oncomplete = () => { db.close(); ok(q.result); }; t.onerror = () => no(t.error); }));
const cardView = () => new Uint32Array(core.memory.buffer, core.gc_mem_ptr() + CARD.at * 4, CARD.words);
async function cardLoad() { try { const b = await cardDo('readonly', s => s.get('A')); if (b && b.byteLength === CARD.words * 4) cardView().set(new Uint32Array(b)); } catch (e) { $('card').textContent = 'Progress cannot be kept in this browser window.'; } cardSeen = cardSaved = cells[CARD.cell]; cardQuiet = 0; }
function cardKeep() {                              // a second after the game has last written to it
  const n = cells[CARD.cell]; if (n !== cardSeen) { cardSeen = n; cardQuiet = 0; return; } if (n === cardSaved || ++cardQuiet < 60) return; cardSaved = n;
  cardDo('readwrite', s => s.put(cardView().slice().buffer, 'A')).then(() => { $('card').textContent = 'Memory card saved ' + new Date().toLocaleTimeString() + '.'; }).catch(e => { $('card').textContent = 'The memory card could not be saved: ' + e.message; });
}
// ---- sound: each field's samples are played right after the last field's
const active = new Set();
async function soundOn() { if (!ac) { ac = new (window.AudioContext || window.webkitAudioContext)(); gain = ac.createGain(); gain.gain.value = +$('volume').value; gain.connect(ac.destination); } await ac.resume(); }
function sound() {
  const n = cells[DIVISOR.HOST + 2], rate = cells[DIVISOR.HOST + 3]; if (!ac || muted || !n || ac.state !== 'running') return;
  const b = ac.createBuffer(2, n, rate), l = b.getChannelData(0), r = b.getChannelData(1);
  for (let i = 0; i < n; i++) { const v = cells[DIVISOR.AUDIO + i]; r[i] = (v >> 16) / 32768; l[i] = ((v << 16) >> 16) / 32768; }
  if (nextSound < ac.currentTime + .01) nextSound = ac.currentTime + .06; if (nextSound > ac.currentTime + .35) return;
  const s = ac.createBufferSource(); s.buffer = b; s.connect(gain); active.add(s); s.onended = () => active.delete(s); s.start(nextSound); nextSound += n / rate;
}
// ---- running
const times = [];
function field() {
  gpu.field(); pads(); const t = performance.now(), ok = core.gc_frame(); times.push(performance.now() - t); if (times.length > 240) times.shift(); fields++; gpu.display(cells[DIVISOR.HOST + 5]);
  if (!ok) { playing = false; say('Stopped: ' + [0, 1, 2].map(k => (core.gc_stop_info(k) >>> 0).toString(16)).join(' ')); return false; }
  { const n = cells[DIVISOR.HOST + 4]; fit.dry = n === fit.pictures ? fit.dry + 1 : 0; fit.pictures = n; } sound(); cardKeep(); if (fields % 4 === 0) rumble(); return true;
}
// Fields are run by the display's refreshes. When these come about as often as fields, each runs one (two, or none, once the game's clock is a whole field off), so that
// every picture is shown and shown once; at other rates a field is run when it is due. A page that gets no refreshes (hidden) is kept going by a timer.
const FIELD = 1000 / 59.94; let refreshed = 0, every = 0, inRun = false;
async function run(n, tag) {                       // (between fields run one after the other there is no time for a read to come in, so it is waited for)
  if (inRun) return; inRun = true; try { for (; n > 0 && playing && tag === epoch; n--) { if (!field()) return; nextField += FIELD; const w = discAhead(); if (w && n > 1) await w; } } finally { inRun = false; }
}
function late(now) { if (now - nextField > 250) nextField = now; return (now - nextField) / FIELD; }
// Where refreshes keep coming late although the processor has time to spare and nothing new is being compiled, the GPU is behind: the picture is drawn at the console's own size
// until the game next pauses to load. If that does not help, it is the display that is slow, and the size chosen is kept.
const fit = { state: 'full', n: 0, before: 0, made: 0, dry: 0, pictures: 0, off: false };
function fitSize() {
  if (!gpu || fit.off || chosen < 2) return; const made = gpu.counts().pipelines, busy = times.length ? times.slice(-60).reduce((a, b) => a + b) / Math.min(60, times.length) : 0;
  if (fit.state === 'full') { fit.n = every > FIELD * 1.12 && busy < 12 && made === fit.made ? fit.n + 1 : 0; fit.made = made; if (fit.n > 45) { fit.before = every; fit.state = 'trial'; fit.n = 0; gpu.resize(1); } }
  else if (fit.state === 'trial') { if (++fit.n > 75) { fit.n = 0; if (every < FIELD * 1.06 || fit.before - every > .5 * (fit.before - FIELD)) fit.state = 'low'; else { fit.state = 'full'; fit.off = true; gpu.resize(chosen); } } }
  else if (fit.dry >= 6) { fit.state = 'full'; fit.n = 0; gpu.resize(chosen); }
}
const chan = new MessageChannel(); chan.port1.onmessage = e => run(e.data[0], e.data[1]);
function refresh(t, tag) {                         // shows the last picture first and runs the next field afterwards: the refresh itself is short, and the GPU draws while the last one is put on the screen
  if (!playing || tag !== epoch) return; requestAnimationFrame(u => refresh(u, tag)); if (gpu.fresh) gpu.present();
  const gap = t - refreshed; refreshed = t; if (gap > 0 && gap < 100) every = every ? every + (gap - every) * .05 : gap; fitSize();
  const behind = late(t); chan.port2.postMessage([every > FIELD * .85 && every < FIELD * 1.2 ? (behind > 1 ? 2 : behind < -1 ? 0 : 1) : Math.max(0, Math.min(3, Math.floor(behind + .25) + 1)), tag]);
}
function pump(tag) {
  if (!playing || tag !== epoch) return; const still = performance.now() - refreshed > 120;
  if (still) run(Math.max(0, Math.min(3, Math.floor(late(performance.now())) + 1)), tag);
  setTimeout(() => pump(tag), still ? 4 : 40);
}
// the picture of the pads follows what is connected and held
function padView() { const box = $('gpview'); gcAskTick(); gcDraw(box, $('gpcap')); gcLight(box); setTimeout(padView, playing ? 100 : 40); }
$('gpview').addEventListener('click', e => { const t = e.target.closest('[data-set]'); if (t) gcSet(+t.dataset.set); }); $('gpview').addEventListener('keydown', e => { const t = e.target.closest && e.target.closest('[data-set]'); if (t && (e.key === 'Enter' || e.key === ' ')) { e.preventDefault(); gcSet(+t.dataset.set); } });
addEventListener('keydown', e => { if (e.key === 'Escape' && gcAsk) { gcAsk = null; gcShown = ''; } }); $('forget').addEventListener('click', gcForget); padView();
async function play() {
  if (!disc) return; if (playing) { playing = false; epoch++; say('Paused'); $('play').textContent = 'Play'; return; }
  if (!muted) try { await Promise.race([soundOn(), new Promise(r => setTimeout(r, 400))]); } catch (e) { }
  playing = true; nextField = performance.now(); nextSound = 0; const tag = ++epoch; say('Running'); $('play').textContent = 'Pause'; refreshed = performance.now(); requestAnimationFrame(t => refresh(t, tag)); pump(tag);
}
setInterval(() => { if (!playing) return; const s = [...times].sort((a, b) => a - b); $('speed').textContent = s.length ? `${(s.reduce((a, b) => a + b) / s.length).toFixed(1)} ms a field, slowest twentieth ${s[Math.floor(s.length * .95)].toFixed(1)}` : ''; }, 1000);
async function choose(file) { try { $('start').classList.add('busy'); if (!core) await loadModule(); await openDisc(fileSource(file)); $('start').hidden = true; await play(); } catch (e) { say(e.message); console.error(e); } finally { $('start').classList.remove('busy'); } }
$('file').addEventListener('change', e => { if (e.target.files[0]) choose(e.target.files[0]); });
addEventListener('dragover', e => e.preventDefault()); addEventListener('drop', e => { e.preventDefault(); if (e.dataTransfer.files[0]) choose(e.dataTransfer.files[0]); });
$('play').addEventListener('click', play); $('full').addEventListener('click', () => { const v = $('view'); document.fullscreenElement ? document.exitFullscreen() : v.requestFullscreen(); });
$('scale').addEventListener('change', () => { try { localStorage.setItem('mercury-drive-gamecube-scale', $('scale').value); } catch (e) { } if (gpu) $('card').textContent = 'The new picture size takes effect when the page is opened again.'; });
try { const v = localStorage.getItem('mercury-drive-gamecube-scale'); if (v) $('scale').value = v; } catch (e) { }
{ const v = new URLSearchParams(location.search).get('scale'); if (v) $('scale').value = v; }
$('volume').addEventListener('input', e => { if (gain) gain.gain.value = +e.target.value; });
