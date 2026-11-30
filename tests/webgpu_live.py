"""Run the page's WebGPU drawing of the PlayStation in real browsers and report what happened.

tests/verify_ps1_gpu.py compares the WebGPU frame store with the core's in headless Chromium, which
has only a software adapter and no compositor for a WebGPU canvas. This tool does the same and more
in the browsers a person actually uses, with their graphics processor: it starts each browser with a
throwaway profile on a copy of the packed page that carries a small driver script, opened from disk
as the page normally is, and the driver reports back to a server this tool runs on localhost.

From WSL the Windows browsers are found and started through interop (their profiles and the page
copy live under .local/tmp in the checkout, which Windows can see; the driver reaches the server
through WSL's localhost forwarding). On Linux or macOS give the browsers with --browser.

What each browser is asked to do:
  1. say what it is: user agent, whether a page from disk gets WebGPU and which adapter, what its
     compiler says about the two shaders;
  2. the random-command cases of verify_ps1_gpu.py: frame store after every frame against the
     core's, word for word, and the picture on the canvas against the screen shader's;
  3. for each --disc: run it under a pad schedule, comparing frame store and picture with reference
     checksums (from --ref, or worked out here by the core, which is slow), then time the same
     stretch of play with WebGPU drawing and with the core drawing, turn about, and run the page's
     own play loop for ten seconds each way.

A disc is given as 'path=ZIP;pad=A:B:MASK,...;play=N;frames=N;every=N;ref=FILE': pad holds MASK from
frame A to B, from frame `play` on a fixed pattern of held directions and buttons is used (as the
native harness does), `frames` is where the comparison ends and the timing starts.

Usage: python3 tests/webgpu_live.py [--browser NAME=PATH ...] [--cases N] [--disc SPEC ...] [--window N]
The discs never leave the machine: the server listens on 127.0.0.1 only.
"""
import argparse, json, os, platform, queue, shutil, subprocess, sys, threading, time, urllib.parse
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from verify_ps1_gpu import make_case
VRAM = 0x410000; M = 0xffffffff
WSL = 'microsoft' in platform.release().lower()
def checksum(words, mask):
    """The checksum the driver and the native harness use: two 32-bit running values."""
    a = 2166136261; b = 0x9e3779b9
    for x in words: x &= mask; a = ((a ^ x) * 16777619) & M; b = ((((b << 5) | (b >> 27)) & M) + x * 0x85ebca6b) & M
    return '%08x%08x' % (a, b)
def store_sum(m): return checksum(np.array(m.debug[VRAM:VRAM + 524288]).tolist(), 0xffff)
def picture_sum(m):
    p = m.picture.astype(np.uint32); return '%dx%d' % (p.shape[1], p.shape[0]) + checksum((p[:, :, 0] | (p[:, :, 1] << 8) | (p[:, :, 2] << 16)).ravel().tolist(), 0xffffff)
DRIVER = r"""
(async () => {
  const q = new URLSearchParams(location.search), live = q.get('live'), who = q.get('name');
  const post = (kind, data) => fetch(live + '/report', { method: 'POST', body: JSON.stringify(Object.assign({ kind, who }, data)) }).catch(() => {});
  const errors = [];
  addEventListener('error', e => errors.push('error: ' + e.message)); addEventListener('unhandledrejection', e => errors.push('rejection: ' + (e.reason && e.reason.message || e.reason)));
  // No timers and no animation frames in the driver's own loops: the window may be covered or in the background.
  const turn = () => new Promise(r => { const c = new MessageChannel(); c.port1.onmessage = () => r(); c.port2.postMessage(0) });
  const until = async (test, ms) => { const t = performance.now(); while (!test()) { if (performance.now() - t > ms) return false; await turn() } return true };
  const hash = (v, n, mask, h) => { let a = h[0], b = h[1]; for (let i = 0; i < n; i++) { const x = v[i] & mask; a = Math.imul(a ^ x, 16777619) >>> 0; b = (((b << 5) | (b >>> 27)) + Math.imul(x, 0x85ebca6b)) >>> 0 } h[0] = a; h[1] = b };
  const hex = x => x.toString(16).padStart(8, '0'), notice = () => document.getElementById('notice').textContent;
  const sum = (v, n, mask) => { const h = [2166136261, 0x9e3779b9]; hash(v, n, mask, h); return hex(h[0]) + hex(h[1]) };
  try {
    if (!await until(() => core && debug, 30000)) throw new Error('the core did not start');
    const env = { agent: navigator.userAgent, secure: isSecureContext, api: !!navigator.gpu, address: location.protocol };
    let adapter = null;
    if (navigator.gpu) { try { adapter = await navigator.gpu.requestAdapter() } catch (e) { env.adapterError = String(e && e.message || e) } }
    if (adapter) {
      const i = adapter.info || {}; env.adapter = { vendor: i.vendor, architecture: i.architecture, device: i.device, description: i.description, fallback: !!(adapter.isFallbackAdapter || i.isFallbackAdapter) };
      // The two shaders compiled on a device of the driver's own, to pass on what this browser's compiler says.
      try { const dev = await adapter.requestDevice(); env.shaders = [];
        for (const [name, code] of [['draw', psDrawWgsl], ['show', psShowWgsl]]) {
          dev.pushErrorScope('validation'); const m = dev.createShaderModule({ code }), info = m.getCompilationInfo ? await m.getCompilationInfo() : { messages: [] }, err = await dev.popErrorScope();
          env.shaders.push({ name, messages: info.messages.map(x => x.type + ' line ' + x.lineNum + ': ' + x.message).slice(0, 8), error: err ? err.message : '' }) }
        dev.destroy() } catch (e) { env.shaderError = String(e && e.message || e) }
    }
    await until(() => gpu, 8000); env.renderer = !!gpu; env.notice = notice(); env.errors = errors.splice(0); await post('env', env);
    if (!gpu) { await post('done', {}); return }
    window.__gpu = gpu;
    const store = async () => gpuOn ? await gpu.read() : Uint16Array.from(cells.subarray(0x410000, 0x410000 + 524288));
    const meta = t => ({ id: 'custom', ext: 'iso', platform: 'CUSTOM', title: t, genre: 'WebGPU check', help: '', keys: [] });
    // The picture on the page's canvas, taken in the same task as it is drawn, against the screen shader drawn into a texture.
    const canvasCheck = async () => {
      paint(); const w = canvas3.width, h = canvas3.height, c2 = document.createElement('canvas'); c2.width = w; c2.height = h;
      const x = c2.getContext('2d', { willReadFrequently: true }); x.drawImage(canvas3, 0, 0); const got = x.getImageData(0, 0, w, h).data, want = await gpu.shot(w, h); let diff = 0;
      for (let i = 0; i < w * h * 4; i += 4) if (got[i] !== want[i] || got[i + 1] !== want[i + 1] || got[i + 2] !== want[i + 2]) diff++;
      return { w, h, diff, pic: w + 'x' + h + sum(new Uint32Array(want.buffer), w * h, 0xffffff), shown: canvas3.style.display !== 'none' && canvas.style.display === 'none' } };
    const stopped = () => /WebGPU drawing stopped/.test(notice());
    for (const c of await (await fetch(live + '/cases')).json()) {
      const bytes = new Uint8Array(await (await fetch(live + '/case/' + c.n)).arrayBuffer());
      gpu = c.soft ? null : window.__gpu; load(meta(c.name), bytes); const bad = [], badPic = [];
      for (let f = 1; f <= c.frames; f++) {
        if (f > 1) { if (f - 1 === c.soft) { gpu = window.__gpu; hostDraw() } if (!step(0)) throw new Error('the core stopped in case ' + c.n) }
        if (sum(await store(), 524288, 0xffff) !== c.store[f - 1]) bad.push(f);
        if (gpuOn) { const w = debug[23], h = debug[63]; if (w + 'x' + h + sum(new Uint32Array((await gpu.shot(w, h)).buffer), w * h, 0xffffff) !== c.pics[f - 1]) badPic.push(f) }
      }
      const cv = gpuOn ? await canvasCheck() : null;
      await post('case', { n: c.n, frames: c.frames, soft: c.soft, bad, badPic, canvas: cv, want: c.pics[c.frames - 1], on: gpuOn, notice: notice(), errors: errors.splice(0) });
      if (stopped()) break;
    }
    for (const d of stopped() ? [] : await (await fetch(live + '/discs')).json()) {
      await post('note', { text: 'fetching ' + d.name });
      const blob = await (await fetch(live + '/disc/' + d.n)).blob(); gpu = window.__gpu;
      await post('note', { text: 'loading ' + d.name + ' (' + blob.size + ' bytes)' });
      await loadZipFile(new File([blob], d.name));
      if (debug[55] !== 4 || !gpuOn) { await post('disc', { n: d.n, name: d.name, error: 'not running as a PlayStation disc with WebGPU: ' + notice() }); continue }
      const pad = f => { let v = 0; for (const [a, b, p] of d.pad) if (f >= a && f < b) v = p; if (f >= d.play) { const k = (f - d.play) % 600; v = k < 200 ? 1 : k < 330 ? 9 : k < 460 ? 0x11 : 5 } return v };
      const badStore = [], badPic = []; let f = 1, checked = 0;
      for (; f < d.frames && gpuOn; f++) {
        if (!step(pad(f))) throw new Error('the core stopped at frame ' + f);
        const ref = d.ref[f];
        if (ref) { checked++; if (sum(await store(), 524288, 0xffff) !== ref[0]) badStore.push(f);
          const w = debug[23], h = debug[63]; if (w + 'x' + h + sum(new Uint32Array((await gpu.shot(w, h)).buffer), w * h, 0xffffff) !== ref[1]) badPic.push(f) }
        else if ((f & 31) === 0) await turn();
        if (f % 500 === 0) await post('progress', { n: d.n, name: d.name, frame: f, of: d.frames });
      }
      const report = { n: d.n, name: d.name, frames: f, checked, badStore, badPic, canvas: gpuOn ? await canvasCheck() : null, timing: [], loops: [] };
      // The same stretch of play drawn by WebGPU and by the core, turn about. 'wait' has every frame's
      // drawing finished on the graphics processor before the next begins; otherwise it is left to queue
      // and only the end of the window waits for it.
      const run = async mode => {
        if (mode === 'core') { if (gpuOn) await hostDrawOff() } else if (!gpuOn) hostDraw();
        const s0 = Object.assign({}, window.__gpu.stats), t = performance.now(); let inCore = 0, inList = 0;
        for (let i = 0; i < d.window; i++, f++) {
          const a = performance.now(); core.md_step(pad(f)); const b = performance.now(); if (gpuOn) gpu.frame(); const c = performance.now(); inCore += b - a; inList += c - b; cdFrame();
          if (debug[19]) throw new Error('the core stopped at frame ' + f);
          if (mode === 'webgpu wait') await gpu.done(); else if ((i & 15) === 15) await turn();
        }
        if (gpuOn) await gpu.done();
        const ms = (performance.now() - t) / d.window, per = {}; for (const k in s0) per[k] = (window.__gpu.stats[k] - s0[k]) / d.window;
        report.timing.push({ mode, ms, core: inCore / d.window, list: inList / d.window, per }) };
      for (const mode of ['webgpu', 'core', 'webgpu wait', 'core', 'webgpu', 'core', 'webgpu wait']) { if (stopped()) break; await run(mode) }
      // The page's own loop, as when someone plays (this one does need the window to be drawing).
      const loop = async mode => {
        if (mode === 'core') { if (gpuOn) await hostDrawOff() } else if (!gpuOn) hostDraw();
        muted = true; let refreshes = 0, alive = true; const count = () => { refreshes++; if (alive) requestAnimationFrame(count) }; requestAnimationFrame(count);
        const f0 = debug[22], t = performance.now(); await play(); await new Promise(r => setTimeout(r, 10000));
        const ran = debug[22] - f0, seconds = (performance.now() - t) / 1000; alive = false; if (playing) pause();
        report.loops.push({ mode, frames: ran, seconds, refreshes, visible: document.visibilityState, focus: document.hasFocus() }) };
      if (!stopped()) { await loop('webgpu'); await loop('core') }
      report.notice = notice(); report.errors = errors.splice(0); await post('disc', report);
    }
    await post('done', { errors });
  } catch (e) { await post('done', { failed: String(e && e.stack || e), errors, notice: notice() }) }
})();
"""
class Session:
    def __init__(self): self.reports = queue.Queue(); self.cases = []; self.discs = []
def serve(session, port):
    class Handler(BaseHTTPRequestHandler):
        protocol_version = 'HTTP/1.1'
        def log_message(self, *a): pass
        def reply(self, body, kind='application/json'):
            self.send_response(200); self.send_header('Content-Type', kind); self.send_header('Content-Length', str(len(body))); self.send_header('Access-Control-Allow-Origin', '*'); self.send_header('Cache-Control', 'no-store'); self.end_headers(); self.wfile.write(body)
        def do_GET(self):
            p = self.path.split('?')[0]
            if p == '/ping': return self.reply(b'pong', 'text/plain')
            if p == '/cases': return self.reply(json.dumps([{k: v for k, v in c.items() if k != 'iso'} for c in session.cases]).encode())
            if p == '/discs': return self.reply(json.dumps([{k: v for k, v in d.items() if k != 'path'} for d in session.discs]).encode())
            if p.startswith('/case/'): return self.reply(session.cases[int(p[6:])]['iso'], 'application/octet-stream')
            if p.startswith('/disc/'):
                path = session.discs[int(p[6:])]['path']; size = path.stat().st_size
                self.send_response(200); self.send_header('Content-Type', 'application/zip'); self.send_header('Content-Length', str(size)); self.send_header('Access-Control-Allow-Origin', '*'); self.end_headers()
                with open(path, 'rb') as fh: shutil.copyfileobj(fh, self.wfile, 1 << 20)
                return
            self.send_response(404); self.send_header('Content-Length', '0'); self.end_headers()
        def do_POST(self):
            body = self.rfile.read(int(self.headers.get('Content-Length', '0')))
            try: session.reports.put(json.loads(body))
            except ValueError: pass
            self.reply(b'{}')
        def do_OPTIONS(self):
            self.send_response(204); self.send_header('Access-Control-Allow-Origin', '*'); self.send_header('Access-Control-Allow-Headers', '*'); self.send_header('Content-Length', '0'); self.end_headers()
    httpd = ThreadingHTTPServer(('127.0.0.1', port), Handler); httpd.daemon_threads = True
    threading.Thread(target=httpd.serve_forever, daemon=True).start(); return httpd
def winpath(p): return subprocess.run(['wslpath', '-w', str(p)], capture_output=True, text=True, check=True).stdout.strip()
def file_url(p):
    if WSL: return 'file:///' + urllib.parse.quote(winpath(p).replace('\\', '/'), safe='/:')
    return Path(p).resolve().as_uri()
def find_browsers():
    found = {}
    if WSL:
        for name, tails in (('chrome', ('Google/Chrome/Application/chrome.exe',)), ('firefox', ('Mozilla Firefox/firefox.exe',))):
            for base in ('/mnt/c/Program Files', '/mnt/c/Program Files (x86)'):
                for t in tails:
                    if (Path(base) / t).is_file() and name not in found: found[name] = str(Path(base) / t)
    else:
        for name, exes in (('chrome', ('google-chrome', 'chromium', 'chromium-browser')), ('firefox', ('firefox',))):
            for e in exes:
                if shutil.which(e) and name not in found: found[name] = shutil.which(e)
    return found
def launch(name, exe, profile, url):
    prof = winpath(profile) if WSL and exe.lower().endswith('.exe') else str(profile)
    if 'firefox' in Path(exe).name.lower():
        (profile / 'user.js').write_text('\n'.join('user_pref("%s", %s);' % kv for kv in (
            ('browser.shell.checkDefaultBrowser', 'false'), ('browser.aboutwelcome.enabled', 'false'), ('datareporting.policy.dataSubmissionEnabled', 'false'),
            ('datareporting.healthreport.uploadEnabled', 'false'), ('toolkit.telemetry.reportingpolicy.firstRun', 'false'), ('app.update.auto', 'false'),
            ('browser.startup.homepage_override.mstone', '"ignore"'), ('startup.homepage_welcome_url', '""'), ('startup.homepage_welcome_url.additional', '""'),
            ('browser.sessionstore.resume_from_crash', 'false'), ('browser.tabs.warnOnClose', 'false'))) + '\n')
        args = [exe, '-profile', prof, '-no-remote', '-new-instance', url]
    else:
        args = [exe, '--user-data-dir=' + prof, '--no-first-run', '--no-default-browser-check', '--disable-background-networking', '--disable-sync', '--disable-extensions',
                '--disable-component-update', '--disable-features=Translate,MediaRouter', '--new-window', '--window-size=1180,960', url]
    return subprocess.Popen(args, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, stdin=subprocess.DEVNULL)
def stop(proc, marker):
    """Close the browser this tool started and no other: by the throwaway profile named on its command line."""
    if WSL:
        ps = "Get-CimInstance Win32_Process | Where-Object { $_.CommandLine -like '*%s*' -and $_.Name -notlike 'powershell*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }" % marker
        subprocess.run(['powershell.exe', '-NoProfile', '-Command', ps], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=60)
    try: proc.terminate(); proc.wait(timeout=10)
    except Exception: pass
def build_cases(n, seed, tmp):
    out = []
    for case in range(n):
        c = make_case(seed, case); path = tmp / ('case%d.iso' % case); path.write_bytes(c['iso']); m = Machine(path); sums = []; pics = []
        for f in range(c['frames']): m.step(0); sums.append(store_sum(m)); pics.append(picture_sum(m))
        out.append({'n': case, 'name': path.name, 'frames': c['frames'], 'soft': c['soft'], 'store': sums, 'pics': pics, 'iso': c['iso']})
    return out
def build_disc(n, spec, window):
    f = dict(kv.split('=', 1) for kv in spec.split(';') if kv); path = Path(f['path']).resolve(); assert path.is_file(), path
    pad = [[int(x, 0) for x in t.split(':')] for t in f.get('pad', '').split(',') if t]; frames = int(f.get('frames', 600)); play = int(f.get('play', 1 << 30)); every = int(f.get('every', 50)); ref = {}
    if 'ref' in f:
        for line in open(f['ref']):
            t = line.split()
            if len(t) == 8 and t[0] == 'v' and int(t[1]) < frames: ref[int(t[1])] = [t[2] + t[3], '%sx%s%s%s' % (t[4], t[5], t[6], t[7])]
    else:
        print('working out reference checksums for %s with the core (slow)...' % path.name, flush=True); m = Machine(path)
        for k in range(frames):
            v = 0
            for a, b, p in pad:
                if a <= k < b: v = p
            if k >= play: j = (k - play) % 600; v = 1 if j < 200 else 9 if j < 330 else 0x11 if j < 460 else 5
            m.step(v)
            if (k + 1) % every == 0: ref[k] = [store_sum(m), picture_sum(m)]
    return {'n': n, 'name': path.name, 'path': path, 'pad': pad, 'play': play, 'frames': frames, 'ref': ref, 'window': window}
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--browser', action='append', default=[], help='NAME=PATH; default: the Chrome and Firefox found')
    ap.add_argument('--cases', type=int, default=4); ap.add_argument('--seed', type=int, default=1); ap.add_argument('--disc', action='append', default=[]); ap.add_argument('--window', type=int, default=200)
    ap.add_argument('--port', type=int, default=8765); ap.add_argument('--timeout', type=int, default=1800); ap.add_argument('--quiet-for', type=int, default=420); ap.add_argument('--json'); a = ap.parse_args()
    browsers = dict(b.split('=', 1) for b in a.browser) or find_browsers()
    if not browsers: print('no browser found; give one with --browser NAME=PATH'); sys.exit(2)
    tmp = ROOT / '.local' / 'tmp' / ('webgpu-live-%d' % os.getpid()); tmp.mkdir(parents=True); session = Session(); failed = 0; results = {}
    try:
        page = (ROOT / 'web' / 'mercury-drive.html').read_text(encoding='utf-8'); assert page.count('</body></html>') == 1
        (tmp / 'live.html').write_text(page.replace('</body></html>', '<script>' + DRIVER + '</script></body></html>'), encoding='utf-8')
        print('preparing %d random-command cases...' % a.cases, flush=True); session.cases = build_cases(a.cases, a.seed, tmp)
        session.discs = [build_disc(n, spec, a.window) for n, spec in enumerate(a.disc)]
        httpd = serve(session, a.port); base = 'http://localhost:%d' % a.port
        if WSL:
            r = subprocess.run(['powershell.exe', '-NoProfile', '-Command', "(Invoke-WebRequest -UseBasicParsing %s/ping).Content" % base], capture_output=True, text=True, timeout=90)
            if 'pong' not in r.stdout: print('Windows cannot reach the server in WSL at %s (is localhost forwarding off?): %s' % (base, (r.stderr or r.stdout).strip()[:300])); sys.exit(2)
        for name, exe in browsers.items():
            profile = tmp / ('profile-' + name); profile.mkdir(); marker = tmp.name; got = results[name] = {'cases': [], 'discs': []}
            url = file_url(tmp / 'live.html') + '?live=' + urllib.parse.quote(base, safe='') + '&name=' + name
            print('%s: starting %s' % (name, Path(exe).name), flush=True); proc = launch(name, exe, profile, url); t0 = time.time(); last = t0; ended = None
            while ended is None:
                try: r = session.reports.get(timeout=5)
                except queue.Empty:
                    if time.time() - t0 > a.timeout: ended = 'gave up after %d s' % a.timeout
                    elif time.time() - last > a.quiet_for: ended = 'nothing heard for %d s' % a.quiet_for
                    continue
                if r.get('who') != name: continue
                last = time.time(); kind = r.get('kind')
                if kind == 'env':
                    got['env'] = r; ad = r.get('adapter')
                    print('%s: %s' % (name, r.get('agent')))
                    print('%s: page opened from %s secure context %s, WebGPU API %s, adapter %s' % (name, r.get('address'), r.get('secure'), 'present' if r.get('api') else 'ABSENT',
                          ('%s %s %s %s%s' % (ad.get('vendor') or '?', ad.get('architecture') or '', ad.get('device') or '', ad.get('description') or '', ' (software fallback)' if ad.get('fallback') else '')) if ad else 'NONE'))
                    for s in r.get('shaders') or []: print('%s: shader %s: %s' % (name, s['name'], '; '.join(s['messages'] + ([s['error']] if s['error'] else [])) or 'compiles with no messages'))
                    if r.get('shaderError') or r.get('adapterError'): print('%s: %s' % (name, r.get('shaderError') or r.get('adapterError')))
                    print('%s: renderer %s%s' % (name, 'started' if r.get('renderer') else 'NOT started', (' | page says: ' + r['notice']) if r.get('notice') else ''))
                    if not r.get('renderer'): failed += 1
                elif kind == 'case':
                    got['cases'].append(r); cv = r.get('canvas'); ok = not r['bad'] and not r['badPic'] and r.get('on') and cv and cv['diff'] == 0 and cv['pic'] == r['want'] and cv['shown'] and not r.get('errors') and not r.get('notice'); failed += not ok
                    print('%s: %s case %d: %d frames%s: frame store %s, picture %s; canvas %s' % (name, 'ok  ' if ok else 'FAIL', r['n'], r['frames'], ', core draws the first %d' % r['soft'] if r['soft'] else '',
                          'identical' if not r['bad'] else 'DIFFERS in frames %s' % r['bad'][:8], 'identical' if not r['badPic'] else 'DIFFERS in frames %s' % r['badPic'][:8],
                          'not checked (WebGPU off)' if not cv else '%dx%d %s%s%s' % (cv['w'], cv['h'], 'identical to the screen shader' if cv['diff'] == 0 else '%d pixels DIFFER from the screen shader' % cv['diff'],
                          '' if cv['pic'] == r['want'] else ', shader picture DIFFERS from the core', '' if cv['shown'] else ', canvas NOT shown')))
                    if r.get('errors') or r.get('notice'): print('%s:      page: %s %s' % (name, r.get('notice'), r.get('errors')))
                elif kind == 'note': print('%s: %s' % (name, r['text']), flush=True)
                elif kind == 'progress': print('%s: %s frame %d of %d' % (name, r['name'], r['frame'], r['of']), flush=True)
                elif kind == 'disc':
                    got['discs'].append(r)
                    if r.get('error'): print('%s: FAIL %s: %s' % (name, r['name'], r['error'])); failed += 1; continue
                    cv = r.get('canvas'); ok = not r['badStore'] and not r['badPic'] and cv and cv['diff'] == 0 and not r.get('errors') and not r.get('notice'); failed += not ok
                    print('%s: %s %s: %d frames, %d checkpoints: frame store %s, picture %s; canvas %s' % (name, 'ok  ' if ok else 'FAIL', r['name'], r['frames'], r['checked'],
                          'identical at all' if not r['badStore'] else 'DIFFERS at %s' % r['badStore'][:8], 'identical at all' if not r['badPic'] else 'DIFFERS at %s' % r['badPic'][:8],
                          'not checked' if not cv else 'identical to the screen shader' if cv['diff'] == 0 else '%d pixels DIFFER' % cv['diff']))
                    for t in r['timing']:
                        p = t['per']; print('%s:      %-11s %6.2f ms a frame (core %5.2f, list and commands %5.2f)%s' % (name, t['mode'], t['ms'], t['core'], t['list'],
                              '' if t['mode'] == 'core' else '; a frame: %.0f records, %.1f passes, %.1f copies-across (%.1f textured blend, %.1f blend, %.1f texture, %.1f mask, %.1f copy)' % (
                              p['records'], p['passes'], p['syncs'], p['forTexturedBlend'], p['forBlend'], p['forTexture'], p['forMask'], p['forCopy'])))
                    for l in r['loops']: print('%s:      play loop, %s drawing: %d frames in %.1f s (%.1f a second), %d screen refreshes, window %s%s' % (name, 'WebGPU' if l['mode'] == 'webgpu' else 'core', l['frames'], l['seconds'],
                              l['frames'] / l['seconds'], l['refreshes'], l['visible'], '' if l['focus'] else ', not in front'))
                    if r.get('errors') or r.get('notice'): print('%s:      page: %s %s' % (name, r.get('notice'), r.get('errors')))
                elif kind == 'done':
                    if r.get('failed'): print('%s: FAIL the driver stopped: %s | %s' % (name, r['failed'][:600], r.get('notice'))); failed += 1
                    if r.get('errors'): print('%s: page errors: %s' % (name, r['errors'][:5]))
                    ended = 'finished'
            if ended != 'finished': print('%s: FAIL %s' % (name, ended)); failed += 1
            got['ended'] = ended; print('%s: %s after %.0f s' % (name, ended, time.time() - t0), flush=True); stop(proc, marker); time.sleep(2)
        httpd.shutdown()
        if a.json: Path(a.json).write_text(json.dumps(results, indent=1))
    finally:
        for attempt in range(6):
            shutil.rmtree(tmp, ignore_errors=True)
            if not tmp.exists(): break
            time.sleep(2)
        if tmp.exists(): print('could not remove %s (a browser still holds files in it)' % tmp)
    print('browsers: %d, failures: %d' % (len(browsers), failed)); sys.exit(1 if failed else 0)
if __name__ == '__main__': main()
