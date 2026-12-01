// GameCube controllers from the browser's gamepads: a default arrangement, one's own for each kind of pad (kept in the browser's
// storage), and a picture of the pad in the hand beside the GameCube's with the same colour on what belongs together.
// A control is [name, bit or kind, label, x, y, size, colour]; an arrangement holds a list of inputs for each: {b: button} or {a: axis, s: direction}.
const GC_CTL = [['A', 0x100, 'A', 322, 128, 25, '#4cc38a'], ['B', 0x200, 'B', 282, 160, 15, '#ff6b6b'], ['X', 0x400, 'X', 364, 116, [22, 40], '#b7c4d1'], ['Y', 0x800, 'Y', 310, 84, [42, 22], '#d6dde6'], ['Z', 0x10, 'Z', 322, 46, [60, 14], '#b68cff'], ['L', 'L', 'L', 98, 28, [76, 20], '#6cb6ff'], ['R', 'R', 'R', 322, 28, [76, 20], '#ffa657'], ['Start', 0x1000, 'Start', 210, 118, 13, '#ffd166'],
  ['Up', 8, '▲', 148, 170, 'd', '#56d4c8'], ['Down', 4, '▼', 148, 206, 'd', '#56d4c8'], ['Left', 1, '◀', 130, 188, 'd', '#56d4c8'], ['Right', 2, '▶', 166, 188, 'd', '#56d4c8'],
  ['stick up', 'SU', '▲', 98, 88, 's', '#ff9bce'], ['stick down', 'SD', '▼', 98, 136, 's', '#ff9bce'], ['stick left', 'SL', '◀', 74, 112, 's', '#ff9bce'], ['stick right', 'SR', '▶', 122, 112, 's', '#ff9bce'],
  ['C up', 'CU', '▲', 272, 190, 's', '#f2d13e'], ['C down', 'CD', '▼', 272, 226, 's', '#f2d13e'], ['C left', 'CL', '◀', 254, 208, 's', '#f2d13e'], ['C right', 'CR', '▶', 290, 208, 's', '#f2d13e']];
const GC_STD = [[{ b: 0 }], [{ b: 2 }], [{ b: 1 }], [{ b: 3 }], [{ b: 5 }, { b: 4 }], [{ b: 6 }], [{ b: 7 }], [{ b: 9 }], [{ b: 12 }], [{ b: 13 }], [{ b: 14 }], [{ b: 15 }], [{ a: 1, s: -1 }], [{ a: 1, s: 1 }], [{ a: 0, s: -1 }], [{ a: 0, s: 1 }], [{ a: 3, s: -1 }], [{ a: 3, s: 1 }], [{ a: 2, s: -1 }], [{ a: 2, s: 1 }]];
const gcOwn = {};
function gcMap(id) { if (!(id in gcOwn)) { let m = null; try { m = JSON.parse(localStorage.getItem('mercury-drive-gc-pad:' + id)); } catch (e) { } gcOwn[id] = Array.isArray(m) && m.length === GC_CTL.length ? m : null; } return gcOwn[id] || GC_STD; }
const gcValue = (g, e) => e.b !== undefined ? (g.buttons[e.b] ? Math.max(g.buttons[e.b].value, g.buttons[e.b].pressed ? 1 : 0) : 0) : Math.max(0, e.s * (g.axes[e.a] || 0));
const gcHeld = (g, list) => list.reduce((m, e) => Math.max(m, gcValue(g, e)), 0);
// [buttons, stick x, y, C x, y, left trigger, right trigger] as the console reads them
function gcPadRead(g, m = gcMap(g.id)) {
  const v = GC_CTL.map((c, i) => gcHeld(g, m[i] || [])); let b = 0; for (let i = 0; i < 12; i++) if (typeof GC_CTL[i][1] === 'number' && v[i] > .5) b |= GC_CTL[i][1];
  const L = Math.round(v[5] * 255), R = Math.round(v[6] * 255); if (L > 220) b |= 0x40; if (R > 220) b |= 0x20;
  const stick = (p, n, q, o) => { let x = v[p] - v[n], y = v[q] - v[o]; const r = Math.hypot(x, y); if (r < .12) return [128, 128]; const k = Math.min(1, (r - .12) / .83) / r; return [128 + Math.round(x * k * 104), 128 + Math.round(y * k * 104)]; };
  const [x, y] = stick(15, 14, 12, 13), [cx, cy] = stick(19, 18, 16, 17); return [b, x, y, cx, cy, L, R];
}
// ---- the picture
const gcEsc = s => s.replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
function gcMake(id) { const s = id.toLowerCase(); if (/054c|playstation|dualshock|dualsense|sony/.test(s)) return { k: 'ps', f: ['✕', '○', '□', '△'], s: ['L1', 'R1', 'L2', 'R2'], m: ['Share', 'Options'], n: 'PlayStation style' }; if (/057e|nintendo|switch|pro controller/.test(s)) return { k: 'x', f: ['B', 'A', 'Y', 'X'], s: ['L', 'R', 'ZL', 'ZR'], m: ['−', '+'], n: 'Nintendo style' }; return { k: 'x', f: ['A', 'B', 'X', 'Y'], s: ['LB', 'RB', 'LT', 'RT'], m: ['View', 'Menu'], n: /045e|xbox|xinput/.test(s) ? 'Xbox style' : '' }; }
const gcKey = e => e.b !== undefined ? 'b' + e.b : 'a' + e.a + (e.s < 0 ? '-' : '+');
let gcShown = '', gcAsk = null;
const gcFirst = () => [...(navigator.getGamepads ? navigator.getGamepads() : [])].find(g => g && g.connected !== false);
function gcDraw(box, cap) {
  const g = gcFirst(); box.hidden = !g; if (!g) { gcShown = ''; return; }
  const m = gcMap(g.id), make = gcMake(g.id), tall = box.clientWidth > 0 && box.clientWidth < 660, sig = [g.id, g.mapping, JSON.stringify(m), tall, gcAsk && gcAsk.i].join('|'); if (sig === gcShown) return; gcShown = sig;
  const W = 420, H = 270, T = 26, ox = tall ? 0 : W + 40, oy = tall ? H + T + 20 : 0, spot = {}, names = {}, does = {}; m.forEach((l, i) => { for (const e of l || []) (does[gcKey(e)] = does[gcKey(e)] || []).push(i); });
  const pill = (x, y, w, h) => `<rect x="${x - w / 2}" y="${y - h / 2}" width="${w}" height="${h}" rx="${Math.min(w, h) / 2}"/>`, shape = (x, y, r) => Array.isArray(r) ? pill(x, y, r[0], r[1]) : r === 'd' ? `<rect x="${x - 9}" y="${y - 9}" width="18" height="18" rx="3"/>` : r === 's' ? `<circle cx="${x}" cy="${y}" r="9"/>` : `<circle cx="${x}" cy="${y}" r="${r}"/>`;
  const input = (k, x, y, r, name, nx, ny, an) => { const d = does[k], i = d ? d[0] : -1; spot[k] = [x, y]; names[k] = name; return `<g class="gpb${i < 0 ? ' idle' : ''}" data-k="${k}"${i >= 0 ? ` style="--c:${GC_CTL[i][6]}"` : ''}>${shape(x, y + T, r)}<text x="${x}" y="${y + T + 4}">${i >= 0 && r !== 's' ? gcEsc(GC_CTL[i][2]) : ''}</text>${name && nx !== undefined ? `<text class="nm" style="text-anchor:${an || 'middle'}" x="${x + nx}" y="${y + T + ny}">${gcEsc(name)}</text>` : ''}</g>`; };
  let mine = '';
  if (g.mapping === 'standard') {
    const ps = make.k === 'ps', dp = ps ? [102, 112] : [150, 176], ls = ps ? [150, 180] : [96, 112], rs = ps ? [262, 180] : [256, 180], fx = 318, fy = 120, G = 32;
    mine += `<path class="body" transform="translate(0 ${T})" d="M72 66C100 54 140 60 160 70L260 70C280 60 320 54 348 66C386 88 414 186 402 228C392 252 364 250 348 226L314 190L106 190L72 226C56 250 28 252 18 228C6 186 34 88 72 66Z"/>`;
    for (const [c, a, n] of [[ls, 0, 'left stick'], [rs, 2, 'right stick']]) { mine += `<circle class="ring" cx="${c[0]}" cy="${c[1] + T}" r="26"/>`; for (const [p, q, ax, s, w] of [[-18, 0, a, -1, 'left'], [18, 0, a, 1, 'right'], [0, -18, a + 1, -1, 'up'], [0, 18, a + 1, 1, 'down']]) mine += input('a' + ax + (s < 0 ? '-' : '+'), c[0] + p, c[1] + q, 's', n + ' ' + w); }
    [[0, -18, 'up'], [0, 18, 'down'], [-18, 0, 'left'], [18, 0, 'right']].forEach(([p, q, w], i) => { mine += input('b' + (12 + i), dp[0] + p, dp[1] + q, 'd', 'd-pad ' + w); });
    for (const [i, x, y, nx, ny] of [[0, fx, fy + G, 0, 30], [1, fx + G, fy, 18, -14], [2, fx - G, fy, -18, -14], [3, fx, fy - G, 0, -20]]) mine += input('b' + i, x, y, 16, make.f[i], nx, ny, nx > 0 ? 'start' : nx < 0 ? 'end' : 'middle');
    for (const [i, x, y, s, nx] of [[6, 100, 16, 2, -46], [7, 320, 16, 3, 46], [4, 100, 42, 0, -46], [5, 320, 42, 1, 46]]) mine += input('b' + i, x, y, [74, 20], make.s[s], nx, 4, nx < 0 ? 'end' : 'start');
    for (const [i, x, q] of [[8, 182, 0], [9, 238, 1]]) mine += input('b' + i, x, 112, [52, 18], make.m[q], 0, -14);
  } else { mine += `<rect class="body" x="8" y="${T + 20}" width="404" height="230" rx="26"/>`; for (let i = 0; i < Math.min(24, g.buttons.length); i++) mine += input('b' + i, 44 + (i % 8) * 48, 58 + (i >> 3) * 46, 15, 'button ' + i, 0, 27); for (let a = 0; a < Math.min(6, g.axes.length); a++) for (const s of [-1, 1]) mine += input('a' + a + (s < 0 ? '-' : '+'), 50 + a * 62 + (s > 0 ? 24 : 0), 226, 's', 'axis ' + a + (s < 0 ? ' minus' : ' plus')); }
  const body = `<g class="body" transform="translate(${ox} ${oy + T})">${pill(98, 30, 88, 30)}${pill(322, 30, 88, 30)}<path d="M74 50C110 34 160 42 180 52L240 52C260 42 310 34 346 50C398 74 414 168 404 232C398 262 366 262 352 236L326 196C306 234 244 238 232 206L188 206C176 226 120 232 102 200L68 236C54 262 22 262 16 232C6 168 22 74 74 50Z"/><circle cx="98" cy="112" r="38"/><circle cx="272" cy="208" r="30"/></g>`;
  let lines = '', orig = '', said = [];
  GC_CTL.forEach((c, i) => {
    const from = (m[i] || []).map(gcKey).filter(k => spot[k]); for (const k of from) if (!tall && i < 8) { const [x, y] = spot[k], x2 = c[3] + ox, y2 = c[4] + oy + T; lines += `<path class="gpl" data-i="${i}" style="--c:${c[6]}" d="M${x} ${y + T}C${x + 150} ${y + T} ${x2 - 150} ${y2} ${x2} ${y2}"/>`; }
    said.push(c[0] + ': ' + (from.length ? from.map(k => names[k]).join(' or ') : 'nothing on this pad'));
    orig += `<g class="gpc${from.length ? '' : ' idle'}" tabindex="0" role="button" data-i="${i}" data-set="${i}"${gcAsk && gcAsk.i === i ? ' data-ask="1"' : ''} style="--c:${c[6]}" aria-label="${gcEsc(c[0] + ', pressed by ' + (from.length ? from.map(k => names[k]).join(' or ') : 'nothing') + '. Choose to set it')}">${shape(c[3] + ox, c[4] + oy + T, c[5])}<title>${gcEsc(c[0])}: click, then press what you want for it</title><text${c[2].length > 2 ? ' class="sm"' : ''} x="${c[3] + ox}" y="${c[4] + oy + T + 4}">${gcEsc(c[2])}</text></g>`;
  });
  const vw = tall ? W : 2 * W + 40, vh = tall ? 2 * (H + T) + 20 : H + T;
  box.querySelector('.art').innerHTML = `<svg viewBox="0 0 ${vw} ${vh}" role="group" aria-label="${gcEsc('Your gamepad and the GameCube controller. ' + said.join('. '))}"><text class="hd" x="210" y="14">Your gamepad${make.n ? ' · ' + make.n : ''}</text><text class="hd" x="${ox + 210}" y="${oy + 14}">GameCube controller</text>${body}${mine.replace(/(<(?:path|rect) class="body"[^>]*\/>)/, '$1' + lines.replace(/\$/g, '$$$$'))}${orig}</svg>`;
  cap.textContent = gcAsk ? `Press what you want for ${GC_CTL[gcAsk.i][0]} on the pad. Esc leaves it as it is.` : 'The same colour is the same control; press one to see it light up on both. Click a control of the GameCube controller to choose another for it.';
}
function gcLight(box) {
  const g = gcFirst(); if (!g || box.hidden) return; const m = gcMap(g.id), on = new Set(); GC_CTL.forEach((c, i) => { if (gcHeld(g, m[i] || []) > .35) on.add(String(i)); });
  for (const e of box.querySelectorAll('.gpc')) e.classList.toggle('on', on.has(e.dataset.i)); for (const e of box.querySelectorAll('.gpl')) e.classList.toggle('on', on.has(e.dataset.i));
  for (const e of box.querySelectorAll('.gpb')) { const k = e.dataset.k, v = k[0] === 'b' ? gcValue(g, { b: +k.slice(1) }) : gcValue(g, { a: parseInt(k.slice(1)), s: k.endsWith('-') ? -1 : 1 }); e.classList.toggle('on', v > .35); }
}
// choosing one control: whatever is pressed next takes it, and loses what it did before
function gcSet(i) { const g = gcFirst(); if (!g) return; gcAsk = { i, rest: { b: g.buttons.map(x => x.value > .5), a: [...g.axes] }, ready: false }; gcShown = ''; }
function gcAskTick() {
  const g = gcFirst(); if (!gcAsk || !g) return; let hit = null;
  g.buttons.forEach((x, k) => { if (!hit && x.value > .5) hit = { b: k }; }); if (!hit) g.axes.forEach((v, k) => { if (!hit && Math.abs(v - gcAsk.rest.a[k]) > .6) hit = { a: k, s: v > gcAsk.rest.a[k] ? 1 : -1 }; });
  if (!gcAsk.ready) { if (!hit) gcAsk.ready = true; return; } if (!hit) return;
  const m = gcMap(g.id).map(l => (l || []).filter(e => gcKey(e) !== gcKey(hit))); m[gcAsk.i] = [hit]; gcOwn[g.id] = m; try { localStorage.setItem('mercury-drive-gc-pad:' + g.id, JSON.stringify(m)); } catch (e) { } gcAsk = null; gcShown = '';
}
function gcForget() { for (const g of navigator.getGamepads ? navigator.getGamepads() : []) if (g) { gcOwn[g.id] = null; try { localStorage.removeItem('mercury-drive-gc-pad:' + g.id); } catch (e) { } } gcShown = ''; }
