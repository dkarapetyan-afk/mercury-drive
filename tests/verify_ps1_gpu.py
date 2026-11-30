"""The PlayStation picture as the page draws it with WebGPU, against the picture the core draws itself.

A generated program sends the GPU a long random list of commands: image uploads (whole-store noise
first, so every later read meets data), fills, copies (overlapping and wrapping ones included),
triangles and quads in every combination of shading, texture, raw texture and blending, rectangles,
lines and line chains, uploads the program abandons part-way with a reset of the GPU, under random drawing areas, offsets, texture pages, colour depths, colour
tables, texture windows, dither and mask-bit settings. The core runs it once natively, drawing for
itself; the page runs it in headless Chromium with the core's drawing switched off and the WebGPU
renderer carrying out the display list. After every frame the page's 1024x512 frame store is read
back from the graphics processor and compared with the core's, all 16 bits of every word, and the
picture made by the screen shader is compared with the core's (15- and 24-bit modes; the core takes
its picture at scan-out, part-way through a frame, so this also checks the page shows that moment).
Half of the cases start with the core drawing and hand over to WebGPU part-way, often in the middle
of an upload, which tests the hand-over.

No difference is tolerated: the renderer does the core's integer arithmetic.

What the generator keeps away from, because the two are different by design there: a primitive whose
texture or colour table lies in the area it is drawing into (the core reads its own fresh pixels,
the page reads the store as it was before the primitive), a drawing area reaching below line 511,
and a copy that both wraps round the store's edge and overlaps itself.

Not covered: the last step, handing the finished picture to the page's canvas. Headless Chromium
cannot do it, so the test draws the screen shader into a texture and compares that.

Needs Chromium with WebGPU (a software adapter will do); without an adapter it says so and fails.
Usage: python3 tests/verify_ps1_gpu.py [--browser PATH] [--page FILE] [--cases N] [--seed N] [--verbose]
"""
import argparse, base64, random, struct, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from verify_ps1_cpu import image, I, BASE
VRAM = 0x410000; GP0 = 0x1810; GP1 = 0x1814
def xy(x, y): return ((y & 0x7ff) << 16) | (x & 0x7ff)
def upload(rng, x, y, w, h, zeros=0.08):
    pix = [0 if rng.random() < zeros else rng.getrandbits(16) for _ in range(w * h)]
    if len(pix) & 1: pix.append(rng.getrandbits(16))
    return [0xa0000000, (y << 16) | x, ((h & 0x1ff) << 16) | (w & 0x3ff)] + [pix[k] | (pix[k + 1] << 16) for k in range(0, len(pix), 2)]
def stream(rng, scenes, per_scene, gp1):
    """The command stream: the store filled with noise, then scenes of random primitives. It comes in
    segments, each a list of GP1 words (display set-up, resets) and the GP0 words that follow them."""
    segments = [(gp1, [])]; g = segments[0][1]
    for qx, qy in ((0, 0), (512, 0), (0, 256), (512, 256)): g += upload(rng, qx, qy, 512, 256)
    counts = {}
    def note(k): counts[k] = counts.get(k, 0) + 1
    for scene in range(scenes):
        left = rng.random() < 0.5; hx = 0 if left else 512                       # the half drawn into; textures come from the other
        x1 = hx + rng.randrange(0, 400); x2 = x1 + rng.randrange(8, hx + 512 - x1); y1 = rng.randrange(0, 400); y2 = y1 + rng.randrange(8, 512 - y1)
        aw = x2 - x1; ah = y2 - y1; ox = x1 + rng.randrange(-8, 9); oy = y1 + rng.randrange(-8, 9)
        def page(): return (rng.randrange(8, 13) if left else rng.randrange(0, 5)) | (rng.randrange(2) << 4) | (rng.randrange(4) << 5) | (rng.randrange(4) << 7)
        def clut(): return ((rng.randrange(32, 49) if left else rng.randrange(0, 17))) | (rng.randrange(512) << 6)
        def vert():
            if rng.random() < 0.03: return xy(rng.randrange(-700, 700), rng.randrange(-400, 400))
            return xy(rng.randrange(-40, aw + 40), rng.randrange(-40, ah + 40))
        def colour(): return rng.getrandbits(24) if rng.random() < 0.8 else rng.choice((0x808080, 0xffffff, 0, 0x8080ff))
        def uv(): return rng.getrandbits(16)
        g += [0xe3000000 | x1 | (y1 << 10), 0xe4000000 | x2 | (y2 << 10), 0xe5000000 | (ox & 0x7ff) | ((oy & 0x7ff) << 11),
              0xe1000000 | page() | (rng.randrange(2) << 9) | (rng.randrange(2) << 10),
              0xe2000000 | (rng.getrandbits(20) if rng.random() < 0.15 else 0),
              0xe6000000 | (rng.random() < 0.2) | ((rng.random() < 0.2) << 1)]
        for _ in range(per_scene):
            r = rng.random()
            if r < 0.45:                                                           # triangles and quads
                cmd = 0x20 | rng.getrandbits(5); n = 4 if cmd & 8 else 3; tex = cmd & 4; gou = cmd & 0x10; w = []
                for k in range(n):
                    if k == 0: w.append((cmd << 24) | colour())
                    elif gou: w.append(colour())
                    w.append(vert())
                    if tex: w.append((uv() & 0xffff) | ((clut() if k == 0 else page() if k == 1 else 0) << 16))
                g += w; note('polygon %02x' % cmd)
            elif r < 0.65:                                                         # rectangles
                cmd = 0x60 | (rng.randrange(4) << 3) | rng.getrandbits(3); w = [(cmd << 24) | colour(), vert()]
                if cmd & 4: w.append((uv() & 0xffff) | (clut() << 16))
                if not cmd & 0x18: w.append((rng.randrange(0, 90) << 16) | rng.randrange(0, 140) if rng.random() < 0.9 else rng.getrandbits(25) & 0x1ff03ff)
                g += w; note('rectangle %02x' % cmd)
            elif r < 0.80:                                                         # lines and chains of lines
                cmd = 0x40 | (rng.randrange(2) << 4) | (rng.randrange(2) << 3) | (rng.randrange(2) << 1); n = rng.randrange(3, 7) if cmd & 8 else 2; w = []
                for k in range(n):
                    if k == 0: w.append((cmd << 24) | colour())
                    elif cmd & 0x10: w.append(colour())
                    w.append(vert() if rng.random() < 0.9 else w[-1] if k and not cmd & 0x10 else vert())
                if cmd & 8: w.append(0x55555555 if rng.random() < 0.5 else 0x50005000)
                g += w; note('line %02x' % cmd)
            elif r < 0.86:                                                         # fill, anywhere
                g += [0x02000000 | colour(), (rng.randrange(512) << 16) | rng.randrange(1024), (rng.randrange(0, 200) << 16) | rng.randrange(0, 300)]; note('fill')
            elif r < 0.94:                                                         # copy, anywhere
                while True:
                    sx, sy, dx, dy = rng.randrange(1024), rng.randrange(512), rng.randrange(1024), rng.randrange(512)
                    if rng.random() < 0.4: dx = (sx + rng.randrange(-30, 31)) & 1023; dy = (sy + rng.randrange(-30, 31)) & 511      # onto itself
                    w = rng.randrange(1, 160); h = rng.randrange(1, 120)
                    wraps = sx + w > 1024 or dx + w > 1024 or sy + h > 512 or dy + h > 512
                    apart = ((sx - dx) & 1023) >= w and ((dx - sx) & 1023) >= w or ((sy - dy) & 511) >= h and ((dy - sy) & 511) >= h
                    if not wraps or apart: break
                g += [0x80000000, (sy << 16) | sx, (dy << 16) | dx, (h << 16) | w]; note('copy' + (' onto itself' if not apart else ' wrapping' if wraps else ''))
            else:                                                                  # a small upload, anywhere, under the scene's mask setting
                g += upload(rng, rng.randrange(1024), rng.randrange(512), rng.randrange(1, 70), rng.randrange(1, 50), 0.2); note('upload')
        if rng.random() < 0.2 or scene == scenes // 2:
            # an upload the program abandons part-way, resetting the GPU (the command buffer only, or everything)
            w, h = (512, 256) if rng.random() < 0.4 else (rng.randrange(20, 200), rng.randrange(20, 150))
            full = upload(rng, rng.randrange(1024), rng.randrange(512), w, h, 0.1); g += full[:3 + rng.randrange(1, len(full) - 3)]; note('upload cut short')
            segments.append(([0x00000000] + gp1 if rng.random() < 0.5 else [0x01000000], [])); g = segments[-1][1]
    return segments, counts
def program(segments):
    code = 1 + sum(3 * len(g1) + (8 if g0 else 0) for g1, g0 in segments) + 2; table = BASE + 4 * code
    w = [I(0x0f, 0, 12, 0x1f80)]                                                   # lui t4,0x1f80
    for g1, g0 in segments:
        for v in g1: w += [I(0x0f, 0, 13, v >> 16), I(0x0d, 13, 13, v & 0xffff), I(0x2b, 12, 13, GP1)]
        if g0:
            end = table + 4 * len(g0)
            w += [I(0x0f, 0, 8, table >> 16), I(0x0d, 8, 8, table & 0xffff), I(0x0f, 0, 9, end >> 16), I(0x0d, 9, 9, end & 0xffff),
                  I(0x23, 8, 11, 0), I(0x09, 8, 8, 4), I(0x05, 8, 9, -3), I(0x2b, 12, 11, GP0)]  # lw t3,(t0); addiu t0,4; bne t0,t1,loop; sw t3,GP0(t4)
            table = end
    here = BASE + 4 * len(w); w += [0x08000000 | ((here >> 2) & 0x3ffffff), 0]                  # j here ; nop
    assert len(w) == code
    return b''.join(struct.pack('<I', x) for x in w + [x for _, g0 in segments for x in g0])
def make_case(seed, case, scenes=24, per_scene=50):
    """One generated disc image: random display mode and start, the command stream, how many frames it
    needs, and (odd cases) how many of them the core draws before WebGPU takes over."""
    rng = random.Random(seed * 1000 + case)
    mode = rng.choice((0x01, 0x00, 0x02, 0x03, 0x11, 0x09, 0x21, 0x25)); sx = rng.randrange(0, 700); sy = rng.randrange(0, 300)       # width, 24-bit, PAL, interlace
    gp1 = [0x08000000 | mode, 0x05000000 | sx | (sy << 10), 0x06000000 | 0x260 | (0xc60 << 12), 0x07000000 | 0x10 | (0x100 << 10), 0x03000000]
    segments, counts = stream(rng, scenes, per_scene, gp1); words = sum(len(g0) for _, g0 in segments)
    return {'iso': image(program(segments)), 'words': words, 'frames': (words * 5) // 250000 + 3, 'mode': mode, 'counts': counts,
            'soft': rng.randrange(1, 5) if case & 1 else 0}       # the noise uploads take the first four or five frames, the scenes the rest
PAGE = """async ([frames, soft]) => {
  const b64 = a => { let s = ''; const u = new Uint8Array(a.buffer, a.byteOffset, a.byteLength); for (let i = 0; i < u.length; i += 32768) s += String.fromCharCode.apply(null, u.subarray(i, i + 32768)); return btoa(s) };
  const store = async () => gpuOn ? await gpu.read() : Uint16Array.from(cells.subarray(0x410000, 0x410000 + 524288));
  const shot = async () => gpuOn ? [debug[23], debug[63], b64(await gpu.shot(debug[23], debug[63]))] : null;
  const out = [b64(await store())], shots = [await shot()], before = Object.assign({}, window.__gpu.stats);
  for (let f = 2; f <= frames; f++) {
    if (f - 1 === soft) { gpu = window.__gpu; hostDraw(); if (!gpuOn) throw new Error('WebGPU drawing did not start') }
    if (!step(0)) throw new Error('the core stopped'); out.push(b64(await store())); shots.push(await shot());
  }
  const stats = {}; for (const k in before) stats[k] = window.__gpu.stats[k] - before[k];
  return { store: out, shots, stats, on: gpuOn, notice: document.getElementById('notice').textContent };
}"""
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--browser'); ap.add_argument('--page', default=str(ROOT / 'web' / 'mercury-drive.html')); ap.add_argument('--cases', type=int, default=8); ap.add_argument('--seed', type=int, default=1)
    ap.add_argument('--scenes', type=int, default=24); ap.add_argument('--per-scene', type=int, default=50); ap.add_argument('--verbose', action='store_true'); a = ap.parse_args()
    from playwright.sync_api import sync_playwright
    bad = 0; total = {}; frames_checked = 0; words = 0; pictures_compared = 0
    with sync_playwright() as p, tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as tmp:
        browser = p.chromium.launch(executable_path=a.browser, headless=True, args=['--no-sandbox', '--disable-dev-shm-usage', '--enable-unsafe-webgpu'])
        page = browser.new_context(viewport={'width': 1280, 'height': 900}, offline=True).new_page(); errors = []
        page.on('pageerror', lambda e: errors.append(str(e))); page.on('console', lambda m: errors.append(m.text) if m.type in ('error', 'warning') else None)
        page.goto(Path(a.page).resolve().as_uri()); page.wait_for_selector('#play:enabled', timeout=30000)
        try: page.wait_for_function('gpu !== null', timeout=30000)
        except Exception: print('FAIL no WebGPU adapter in this browser: nothing was compared'); sys.exit(1)
        # The headless shell has no compositor for a WebGPU canvas (asking for the canvas texture loses the
        # device), so the step that puts the picture on the page's canvas is left out; the screen shader is
        # checked by drawing it into a texture instead.
        page.evaluate('gpu.present = () => {}; window.__gpu = gpu')
        for case in range(a.cases):
            c = make_case(a.seed, case, a.scenes, a.per_scene); frames = c['frames']; soft = c['soft']; mode = c['mode']
            for k, v in c['counts'].items(): total[k] = total.get(k, 0) + v
            path = Path(tmp) / ('gpu%d.iso' % case); path.write_bytes(c['iso'])
            m = Machine(path); assert int(m.debug[55]) == 4; want = []; pictures = []
            for f in range(frames): m.step(0); want.append((np.array(m.debug[VRAM:VRAM + 524288]) & 0xffff).astype(np.uint16)); pictures.append(m.picture[:, :, :3].copy())
            assert int(m.debug[19]) == 0, 'the program stopped the machine'
            assert len(set(x.tobytes() for x in want[:frames - 1])) > 1 and want[-1].tobytes() == want[-2].tobytes(), 'the list was not finished in the frames allowed'
            page.evaluate('gpu = %s' % ('null' if soft else 'window.__gpu'))
            page.locator('#file').set_input_files(str(path)); page.wait_for_function("document.querySelector('h1').textContent==='%s' && debug[55]===4" % path.name)
            got = page.evaluate(PAGE, [frames, soft]); worst = 0; first = None
            for f in range(frames):
                have = np.frombuffer(base64.b64decode(got['store'][f]), dtype='<u2'); diff = np.flatnonzero(have != want[f]); frames_checked += 1; words += have.size
                if diff.size and first is None: first = (f + 1, int(diff[0]) % 1024, int(diff[0]) // 1024, int(have[diff[0]]), int(want[f][diff[0]]))
                worst = max(worst, int(diff.size))
            # the picture after every frame WebGPU drew: it is taken at scan-out, not at the end of the frame, which shows while drawing is going on
            shown = wrong = 0; size = ''
            for f in range(frames):
                if got['shots'][f]:
                    w, h, data = got['shots'][f]; shot = np.frombuffer(base64.b64decode(data), dtype=np.uint8).reshape(h, w, 4)[:, :, :3]; shown += 1; size = '%dx%d' % (w, h)
                    wrong += not (shot.shape == pictures[f].shape and bool((shot == pictures[f]).all()))
            pictures_compared += shown; same_picture = shown > 0 and wrong == 0; ok = worst == 0 and same_picture and got['on'] and not got['notice'] and not errors
            bad += not ok
            if a.verbose or not ok:
                print('%s case %d: %d command words, %d frames%s, mode %02x, pictures %s %s; %s' % ('ok  ' if ok else 'FAIL', case, c['words'], frames,
                      ', core draws the first %d' % soft if soft else '', mode, size, 'all %d the same' % shown if same_picture else '%d of %d DIFFERENT' % (wrong, shown), got['stats']))
                if first: print('     frame store: up to %d words differ in a frame; first at frame %d, x %d y %d: page %04x, core %04x' % ((worst,) + first))
                if got['notice'] or errors: print('     page:', got['notice'], errors[:3])
            errors.clear()
        browser.close()
    kinds = len([k for k in total if k.startswith(('polygon', 'rectangle', 'line'))])
    print('cases: %d, frames compared: %d (%d words), pictures compared: %d, commands: %d of %d kinds (%s), mismatching cases: %d' % (a.cases, frames_checked, words, pictures_compared, sum(total.values()), kinds,
          ', '.join('%d %s' % (sum(v for k, v in total.items() if k.startswith(n) and (n != 'upload' or k == n)), n) for n in ('polygon', 'rectangle', 'line', 'fill', 'copy', 'upload cut short', 'upload')), bad))
    sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
