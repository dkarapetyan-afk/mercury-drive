"""Run archives in the page in real browsers and compare what the page shows with the native core.

tests/browser.py drives the page in headless Chromium. This tool does it in the browsers a person
actually uses (from WSL, the Windows Chrome and Firefox), for any archive the page can open: each
browser is started with a throwaway profile on a copy of the packed page that carries a small driver
script, opened from disk as the page normally is; the driver fetches each archive from a server this
tool runs on localhost, hands it to the page exactly as a picked file, runs it frame by frame under
a pad schedule and reports back. For each archive it is checked that

  the page loads it and names the right machine;
  the picture at each sampled frame is the same as the native core's under the same schedule
    (the page is asked to let the core draw, so a PlayStation title is compared too; its WebGPU
    drawing has its own test in tests/webgpu_live.py);
  sound comes out;
and it is measured how long a frame takes over the last stretch of the run, and how many frames the
page's own play loop gets through in a few seconds of real time.

An archive is given as 'path=ZIP;pad=A:B:MASK,...;frames=N;marks=F1,F2,...': pad holds the host's
pad bits MASK from frame A to B (the last range given wins where two overlap; Up 1, Down 2, Left 4, Right 8, B 0x10, C 0x20, A 0x40, Start 0x80,
X 0x100, Y 0x200, Z 0x400, L 0x800, R 0x1000, Mode 0x2000).

Usage: python3 tests/page_live.py --run SPEC [--run SPEC ...] [--browser NAME=PATH ...] [--json FILE]
The archives never leave the machine: the server listens on 127.0.0.1 only.
"""
import argparse, json, os, queue, sys, time, urllib.parse
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from webgpu_live import Session, serve, find_browsers, launch, stop, file_url, WSL
import subprocess
DRIVER = r"""
(async () => {
  const q = new URLSearchParams(location.search), base = q.get('live'), who = q.get('name'); if (!base) return;
  const post = o => fetch(base + '/report', { method: 'POST', body: JSON.stringify(Object.assign({ who }, o)) }).catch(() => {});
  const sleep = ms => new Promise(r => setTimeout(r, ms));
  try {
    while (typeof core === 'undefined' || !core) await sleep(100);
    await post({ kind: 'env', agent: navigator.userAgent });
    const jobs = await (await fetch(base + '/discs')).json();
    const digest = () => { const w = debug[23] || 320, h = debug[63] || 224, st = debug[61] || 320; let d = 0x811c9dc5; const v = new Uint32Array(core.memory.buffer, core.md_picture_ptr(), st * h);
      for (let y = 0; y < h; y++) for (let x = 0; x < w; x++) { d ^= v[y * st + x] & 0xffffff; d = Math.imul(d, 0x01000193) >>> 0 } return d.toString(16) };
    for (let j = 0; j < jobs.length; j++) {
      const job = jobs[j]; await post({ kind: 'progress', index: j, stage: 'fetching the copy' });
      const blob = await (await fetch(base + '/disc/' + j)).blob(); await post({ kind: 'progress', index: j, stage: 'opening it in the page' });
      await openPickedFile(new File([blob], job.name)); await post({ kind: 'progress', index: j, stage: 'opened: ' + document.getElementById('status').textContent + ' ' + document.getElementById('notice').textContent });
      for (let w = 0; w < 600 && document.getElementById('status').textContent !== 'Ready' && !document.getElementById('notice').textContent; w++) await sleep(200);
      if (document.getElementById('status').textContent !== 'Ready') { await post({ kind: 'job', index: j, failed: document.getElementById('notice').textContent || 'never became ready' }); continue }
      const digests = {}, timed = Math.min(600, job.frames - 1); let peak = 0, t = 0, worst = 0, over = 0, stopped = '';
      for (let f = 1; f < job.frames; f++) {
        let p = 0; for (const [a, b, v] of job.pad) if (f >= a && f < b) p = v;
        const t0 = performance.now(); if (!step(p)) { stopped = document.getElementById('notice').textContent; break } const dt = performance.now() - t0;
        if (f >= job.frames - timed) { t += dt; worst = Math.max(worst, dt); if (dt > 16.6) over++ }
        for (let i = 0; i < 1600; i++) { const v = Math.abs(pcm[i]); if (v > peak) peak = v }
        if (job.marks.includes(f)) digests[f] = digest();
        if (f % 60 === 0) { paint(); await sleep(0) }
        if (f % 600 === 0) await post({ kind: 'progress', index: j, frame: f });
        if (typeof cdda !== 'undefined' && cdda && cdda.job && f % 20 === 0) await sleep(15);
      }
      paint();
      let ran = -1;
      if (!stopped) { const f0 = debug[22]; await play(); await sleep(5000); ran = debug[22] - f0; if (playing) pause() }
      await post({ kind: 'job', index: j, mode: debug[55], label: document.getElementById('hw').textContent, notice: document.getElementById('notice').textContent, size: [debug[23] || 320, debug[63] || 224],
                   digests, peak, ms: Math.round(t / timed * 100) / 100, worst: Math.round(worst * 10) / 10, over, ran, stopped });
    }
    await post({ kind: 'done' });
  } catch (e) { await post({ kind: 'error', text: String(e && e.stack || e).slice(0, 600) }) }
})();
"""
def fnv(m):
    w = int(m.debug[23]) or 320; h = int(m.debug[63]) or 224; d = 0x811c9dc5
    for v in (np.ascontiguousarray(m.picture).view(np.uint32).reshape(h, -1)[:, :w].reshape(-1) & 0xffffff).tolist(): d = ((d ^ v) * 0x01000193) & 0xffffffff
    return '%x' % d
def job(spec):
    f = dict(kv.split('=', 1) for kv in spec.split(';')); path = Path(f['path']); frames = int(f.get('frames', 1200))
    pad = [[int(v, 0) for v in t.split(':')] for t in f['pad'].split(',')] if f.get('pad') else []
    marks = [int(v) for v in f['marks'].split(',')] if f.get('marks') else [frames // 3, 2 * frames // 3, frames - 1]
    print('working out %s on the native core (%d frames)...' % (path.name, frames), flush=True)
    m = Machine(path); want = {}; peak = 0
    for n in range(frames):
        m.step(next((v for a, b, v in reversed(pad) if a <= n < b), 0)); peak = max(peak, int(np.abs(np.asarray(m.audio, dtype=np.int64)).max()))
        if n in marks: want[str(n)] = fnv(m)
    return {'path': path, 'name': path.name, 'frames': frames, 'pad': pad, 'marks': marks, 'want': want, 'native_mode': int(m.debug[55]), 'native_peak': peak}
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--run', action='append', default=[], required=True); ap.add_argument('--browser', action='append', default=[])
    ap.add_argument('--port', type=int, default=8766); ap.add_argument('--timeout', type=int, default=1800); ap.add_argument('--quiet-for', type=int, default=300); ap.add_argument('--json'); a = ap.parse_args()
    browsers = dict(b.split('=', 1) for b in a.browser) or find_browsers()
    if not browsers: print('no browser found; give one with --browser NAME=PATH'); sys.exit(2)
    tmp = ROOT / '.local' / 'tmp' / ('page-live-%d' % os.getpid()); tmp.mkdir(parents=True); session = Session(); failed = 0; results = {}
    try:
        page = (ROOT / 'web' / 'mercury-drive.html').read_text(encoding='utf-8'); assert page.count('</body></html>') == 1
        (tmp / 'live.html').write_text(page.replace('</body></html>', '<script>' + DRIVER + '</script></body></html>'), encoding='utf-8')
        keep = [job(s) for s in a.run]             # what the native core does with each archive; the page is told only the name, the length and the schedule
        session.discs = [{k: d[k] for k in ('name', 'frames', 'pad', 'marks', 'path')} for d in keep]
        httpd = serve(session, a.port); base = 'http://localhost:%d' % a.port
        if WSL:
            r = subprocess.run(['powershell.exe', '-NoProfile', '-Command', "(Invoke-WebRequest -UseBasicParsing %s/ping).Content" % base], capture_output=True, text=True, timeout=90)
            if 'pong' not in r.stdout: print('Windows cannot reach the server in WSL at %s: %s' % (base, (r.stderr or r.stdout).strip()[:300])); sys.exit(2)
        for name, exe in browsers.items():
            profile = tmp / ('profile-' + name); profile.mkdir(); got = results[name] = {'jobs': {}}
            url = file_url(tmp / 'live.html') + '?gpu=0&live=' + urllib.parse.quote(base, safe='') + '&name=' + name
            print('%s: starting %s' % (name, Path(exe).name), flush=True); proc = launch(name, exe, profile, url); t0 = time.time(); last = t0; ended = None; where = 'nothing yet'
            while ended is None:
                try: r = session.reports.get(timeout=5)
                except queue.Empty:
                    if time.time() - t0 > a.timeout: ended = 'gave up after %d s' % a.timeout
                    elif time.time() - last > a.quiet_for: ended = 'nothing heard for %d s; last heard: %s' % (a.quiet_for, where)
                    continue
                if r.get('who') != name: continue
                last = time.time(); kind = r.get('kind')
                if kind == 'progress': where = 'archive %d, %s' % (r.get('index', -1), r.get('stage') or 'frame %d' % r.get('frame', 0))
                if kind == 'env': got['agent'] = r.get('agent'); print('%s: %s' % (name, r.get('agent')), flush=True)
                elif kind == 'job': got['jobs'][r['index']] = r
                elif kind == 'error': ended = 'the page reported: ' + r.get('text', '')
                elif kind == 'done': ended = 'done'
            stop(proc, tmp.name)
            if ended != 'done': failed += 1; print('%s: FAIL %s' % (name, ended))
            for n, d in enumerate(keep):
                r = got['jobs'].get(n)
                if r is None: failed += 1; print('%s: FAIL %s: no report' % (name, d['name'])); continue
                if r.get('failed'): failed += 1; print('%s: FAIL %s: %s' % (name, d['name'], r['failed'])); continue
                same = r.get('digests') == d['want']; ok = same and r.get('mode') == d['native_mode'] and not r.get('stopped') and (r.get('peak', 0) > 0) == (d['native_peak'] > 0)
                failed += 0 if ok else 1
                print('%s: %s %s | %s | %dx%d | pictures at frames %s %s | sound peak %d (native %d) | %.2f ms a frame over the last frames, worst %.1f, %d over 16.6 ms | its own play loop ran %d frames in 5 s%s' % (
                    name, 'ok  ' if ok else 'FAIL', d['name'][:40], r.get('label'), r['size'][0], r['size'][1], ','.join(str(x) for x in d['marks']), 'same as native' if same else 'DIFFER (page %s, native %s)' % (r.get('digests'), d['want']),
                    r.get('peak', 0), d['native_peak'], r.get('ms', 0), r.get('worst', 0), r.get('over', 0), r.get('ran', -1), (' | stopped: ' + r['stopped']) if r.get('stopped') else ''), flush=True)
        httpd.shutdown()
        if a.json: Path(a.json).write_text(json.dumps(results, indent=2))
    finally:
        import shutil
        for k in range(20):
            try: shutil.rmtree(tmp); break
            except OSError: time.sleep(1)
    print('failures: %d' % failed); sys.exit(1 if failed else 0)
if __name__ == '__main__': main()
