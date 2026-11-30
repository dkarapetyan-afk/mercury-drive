"""The bundled demonstration programs of the machines that came after the Sega ones.

Five original programs, one a machine, are built from source by tools/build_roms.py and sit in the
page's Library beside the Sega titles: Vertex Halo (PlayStation), Kelp Drift (Game Gear), Lantern
Tide (Neo Geo CD), Mesa Glide (Super NES) and Gyro Atoll (Game Boy Advance). For each, this checks:

  the machine: the image is taken for the right machine, the picture has that machine's size, and
    nothing stops the processor;
  the pad: holding Right moves what the player steers, and leaving the pad alone does not;
  the whole game: a scripted player that reads only the program's own memory gathers all twelve,
    the program says so, and Start begins it again (so every title can be finished, and its count,
    its end and its restart work);
  the sound: not silent, and on both sides;
  the reference: where another emulator runs the machine (Genesis Plus GX for the Game Gear, snes9x
    for the Super NES, mGBA for the Game Boy Advance) the picture is the same at sampled frames
    under one pad schedule. A program written against this core could lean on a fault of it; run
    on the reference it cannot. The two may take a different number of frames to start (a start-up
    copy loop is timed by bus details this core does not model), so the reference is given a lead
    of 0 to 3 frames and one lead must make every sampled frame identical. No emulator here runs
    the PlayStation or the Neo Geo CD, so those two have no such check;
  native and WebAssembly builds: the same picture and sound for 180 frames (needs node).

What the scripted players know of each program (addresses in its own memory):
  halo     variables at $80100000: +12/+16 the flyer, +24 count, +28 finished, +40 nearest ring,
           +64 six rings of x, y, z, turn
  kelp     $C007/$C008 the submarine, $C009 count, $C00A finished, $C010 six pearls of x, y
  lantern  $100003 finished, $100004 count, $100006/$100008 the spark, $100020 six lanterns of
           x, y, size, state
  mesa     $12 camera x, $16 count, $1C finished, $0208 the discs' sprites
  gyro     $03000000: +12 heading, +20 count, +32 finished, +$100 the sprite table

Usage: python3 tests/verify_demos.py [--gpgx LIB] [--snes9x LIB] [--mgba LIB] [--no-wasm] [-v]
A reference that is not given is reported and counts as a failure unless --allow-missing is passed.
"""
import argparse, hashlib, json, shutil, subprocess, sys
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
UP, DOWN, LEFT, RIGHT, B, C, A, START = 1, 2, 4, 8, 0x10, 0x20, 0x40, 0x80
DEMOS = {'halo': ('.iso', 4, (320, 240), None), 'kelp': ('.gg', 5, (160, 144), 'gpgx'), 'lantern': ('.iso', 6, (320, 224), None),
         'mesa': ('.sfc', 7, (256, 224), 'snes9x'), 'gyro': ('.gba', 8, (240, 160), 'mgba')}
def s16(v): return v - 0x10000 if v & 0x8000 else v
def s32(v): return v - (1 << 32) if v & (1 << 31) else v
def look(name, d):
    """(count, finished, the steered thing's position, the pad a simple player would hold)."""
    pad = 0
    if name == 'halo':
        r = 0x390000 + 0x40000; rd = lambda o: s32(int(d[r + o // 4])); k = rd(40)
        if rd(64 + k * 16 + 8) < 320: k = (k + 1) % 6                       # the nearest ring is already behind the flyer
        tx = rd(64 + k * 16); ty = max(-84, min(84, rd(64 + k * 16 + 4))); x = rd(12); y = rd(16)
        pad = (RIGHT if x < tx - 3 else LEFT if x > tx + 3 else 0) | (DOWN if y < ty - 3 else UP if y > ty + 3 else 0)
        return rd(24), rd(28), x, pad
    if name == 'kelp':
        z = 0x21000; px = int(d[z + 7]); py = int(d[z + 8]); best = None
        for i in range(6):
            x = int(d[z + 0x10 + i * 2]); y = int(d[z + 0x11 + i * 2])
            if y and x > px - 8 and (best is None or x < best[0]): best = (x, y)
        if best: pad = (RIGHT if px < best[0] - 5 else LEFT if px > best[0] - 3 else 0) | (DOWN if py < best[1] - 5 else UP if py > best[1] - 3 else 0)
        return int(d[z + 9]), int(d[z + 10]), px, pad
    if name == 'lantern':
        n = 0x230000 + 0x100000; rw = lambda o: (int(d[n + o]) << 8) | int(d[n + o + 1]); cx = rw(6); cy = rw(8); best = None
        for i in range(6):
            o = 32 + i * 16
            if rw(o + 6) == 0:
                x, y = s16(rw(o)), s16(rw(o + 2))
                if best is None or abs(x - cx) + abs(y - cy) < best[0]: best = (abs(x - cx) + abs(y - cy), x, y)
        if best:
            _, x, y = best; pad = (RIGHT if cx < x - 2 else LEFT if cx > x + 2 else 0) | (DOWN if cy < y - 2 else UP if cy > y + 2 else 0)
            if abs(cx - x) <= 6 and abs(cy - y) <= 6 and not int(d[n + 10]) & 0x10: pad |= A      # press when the button is up: a new press each time
        return rw(4), int(d[n + 3]), cx, pad
    if name == 'mesa':
        w = 0x230000; best = None
        for i in range(12):
            x = int(d[w + 0x208 + i * 4]); y = int(d[w + 0x209 + i * 4])
            if y < 224 and (best is None or y > best[1]): best = (x, y)
        if best: pad = RIGHT if best[0] + 8 > 134 else LEFT if best[0] + 8 < 122 else 0
        return int(d[w + 0x16]), int(d[w + 0x1c]), int(d[w + 0x12]) | (int(d[w + 0x13]) << 8), pad | B
    iw = 0x240000; pad = UP; best = None                                       # gyro: climb for a wide view, then make for the nearest beacon in sight
    for i in range(1, 13):
        w0 = int(d[iw + 0x40 + i * 2]); a0 = w0 & 0xffff; a1 = w0 >> 16
        if (a0 & 0x300) == 0x200: continue
        y = a0 & 255; y = y - 256 if y >= 160 else y; x = a1 & 511; x = x - 512 if x >= 256 else x
        dx = x + 16 - 120; dy = y + 16 - 96
        if best is None or dx * dx + dy * dy < best[0]: best = (dx * dx + dy * dy, dx, dy)
    if best is None: pad |= RIGHT
    elif best[2] < 0 and abs(best[1]) <= max(4, -best[2] // 3): pad |= B       # dead ahead: hurry
    else: pad |= (RIGHT if best[1] > 0 else LEFT) | A                          # turn towards it, slowly, so as not to circle it
    return int(d[iw + 5]), int(d[iw + 8]), int(d[iw + 3]), pad
def picture(m): return np.ascontiguousarray(m.picture[:, :, :3])
def schedule(f): return RIGHT if 60 <= f < 200 else DOWN | B if 200 <= f < 400 else RIGHT | B if 400 <= f < 600 else LEFT | A if 600 <= f < 800 else 0
def ref_pad(name, p):
    # The test host gives the reference this core's pad bits as libretro buttons B, A and Y. On a Game Boy Advance this
    # core's two buttons are A and B the other way round; on a Game Gear this core takes its third bit for button 1 as
    # well, which the reference has on B alone.
    if name == 'gyro': return (p & 0x8f) | (0x20 if p & 0x10 else 0) | (0x10 if p & 0x40 else 0)
    return (p & ~0x40) | (0x10 if p & 0x40 else 0) if name == 'kelp' else p
def against(name, rom, lib, frames=900, every=75):
    """Sampled pictures against the reference for leads of 0-3 frames: (the lead that fits or None, frames compared, fewest differing)."""
    best = None
    for lead in range(4):
        m = Machine(rom); r = Reference(lib, rom); bad = seen = 0
        try:
            for k in range(lead): r.step(0)
            for f in range(frames):
                p = schedule(f); m.step(p); r.step(ref_pad(name, p))
                if f % every == every - 1:
                    mine = picture(m); ref = r.pic; seen += 1
                    if ref is None or ref.shape != mine.shape or not ref.any() or np.any((mine >> 3) != (ref >> 3)): bad += 1
        finally: r.close()
        if best is None or bad < best[2]: best = (lead, seen, bad)
        if bad == 0: return lead, seen, 0
    return None, best[1], best[2]
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--gpgx'); ap.add_argument('--snes9x'); ap.add_argument('--mgba'); ap.add_argument('--no-wasm', action='store_true')
    ap.add_argument('--allow-missing', action='store_true'); ap.add_argument('-v', action='store_true'); ap.add_argument('--only'); a = ap.parse_args()
    bad = []
    def check(what, ok, detail=''):
        if not ok: bad.append(what); print('FAIL %s %s' % (what, detail))
        elif a.v: print('ok   %s %s' % (what, detail))
    modes = set()
    for name, (ext, mode, size, ref) in DEMOS.items():
        if a.only and name != a.only: continue
        rom = ROOT / 'roms' / (name + ext)
        m = Machine(rom); d = m.debug
        for f in range(40): m.step(0)
        got = (int(d[23]) or 320, int(d[63]) or 224); modes.add(int(d[55]))
        check(name + ': machine', int(d[55]) == mode and got == size and int(d[19]) == 0, 'mode %d, picture %dx%d, stop %x' % (int(d[55]), got[0], got[1], int(d[19])))
        start = look(name, d)[2]
        for f in range(30): m.step(0)
        idle = look(name, d)[2]
        for f in range(30): m.step(RIGHT)
        held = look(name, d)[2]
        check(name + ': the pad moves the player', idle == start and held > start, 'at rest %d -> %d, Right held -> %d' % (start, idle, held))
        # the whole game
        m = Machine(rom); d = m.debug; won = None; peak = [0, 0]; seen = set(); f = 0; most = 0
        while f < 4000:
            count, done, _, pad = look(name, d)
            if f < 40: pad = 0; done = 0                                     # memory is not the program's yet
            else: most = max(most, count)
            if done and won is None: won = f
            if won is not None and f >= won + 60: break
            m.step(pad if won is None else 0); f += 1
            au = np.abs(np.asarray(m.audio)).max(axis=0); peak = [max(peak[0], int(au[0])), max(peak[1], int(au[1]))]
            if f % 10 == 0: seen.add(hashlib.sha256(picture(m).tobytes()).hexdigest())
        check(name + ': all twelve gathered', won is not None and most == 12 and int(d[19]) == 0, 'finished at frame %s, count reached %d' % (won, most))
        check(name + ': sound on both sides', min(peak) > 1000, 'peaks %d and %d' % tuple(peak))
        check(name + ': the picture moves', len(seen) > 20, '%d different pictures' % len(seen))
        for k in range(40): m.step(START if k < 6 else 0)
        count, done, _, _ = look(name, d)
        check(name + ': Start begins again', count == 0 and done == 0, 'count %d, finished %d' % (count, done))
        if ref:
            lib = getattr(a, ref)
            if not lib: check(name + ': against ' + ref, a.allow_missing, 'no reference given (--%s)' % ref)
            else:
                lead, n, worst = against(name, rom, lib)
                check(name + ': picture identical to ' + ref, lead is not None and n >= 10, '%d sampled frames, reference lead %s%s' % (n, lead, '' if lead is not None else ', at best %d differ' % worst))
        if not a.no_wasm:
            if not shutil.which('node'): check(name + ': native and WebAssembly alike', False, 'node not found')
            else:
                pads = [schedule(t * 4) for t in range(180)]; m = Machine(rom); v = hashlib.sha256(); s = hashlib.sha256()
                for p in pads: m.step(p); v.update(m.video.tobytes()); s.update(m.audio.astype('<i4').tobytes())
                out = subprocess.run(['node', str(ROOT / 'tests' / 'wasm_hash.cjs'), str(ROOT / 'web' / 'drive.wasm'), str(rom), json.dumps(pads)], capture_output=True, text=True)
                w = json.loads(out.stdout) if out.returncode == 0 else {}
                check(name + ': native and WebAssembly alike', w == {'video': v.hexdigest(), 'pcm': s.hexdigest()}, out.stderr.strip()[:200])
    if not a.only: check('one title for each of the five machines', modes == {4, 5, 6, 7, 8}, str(sorted(modes)))
    print('demonstration titles: %s' % ('all checks passed' if not bad else '%d FAILED: %s' % (len(bad), ', '.join(bad))))
    sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
