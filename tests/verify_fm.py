"""Differential test of the Genesis sound chips (YM2612 FM, its sample register, the PSG) against Genesis Plus GX.

Each case is a small generated cartridge that programs the sound chip and then idles (or holds a note
and releases it), run on both emulators. The two resample differently (48 kHz here, 44.1 kHz there),
so waveforms are not compared sample by sample. Instead:

  tones      steady notes from random patches (algorithm, feedback, levels, multiples): the level of
             every strong partial below 2.5 kHz must agree.
  envelopes  one operator with random attack, decay, sustain and release settings and key scaling,
             held and released: the loudness curve in 20 ms steps must agree.
  ssg        the same for each of the eight SSG envelope shapes.
  pitch      detune, the per-operator pitches of channel 3, and the order of the two frequency
             registers: the measured frequencies must agree.
  lfo        tremolo and vibrato at every depth: the sidebands they add must agree.
  stream     sampled sound fed to the sample register by a Z80 program, up to 1.5 samples a line: pitch and
             partials must agree.
  levels     FM, the sample register and the PSG against each other.

Not covered: timer-driven key-on (CSM), which the core does not implement, and patches whose feedback
makes the output chaotic (they are detected and skipped, with a count in the summary).
Usage: python3 tests/verify_fm.py --reference /path/to/genesis_plus_gx_libretro.so [--patches 40] [--only tones]
"""
import argparse, math, random, struct, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from reference import Reference
OFFSET = [0, 8, 4, 12]                    # register offset of operators 1..4
def cart(path, prog):
    """A cartridge that performs prog once: ('ym', half, register, value), ('psg', value), ('wait', loops),
    ('frames', n) which waits for the start of the n-th vertical blanking from now (so both emulators go on at
    the same point of the same frame, however long their instructions take), ('z80', program) which loads a
    program into the Z80's memory and starts it, ('dac', half_period_loops, high, low) which never returns."""
    data = bytearray((ROOT / 'roms' / 'apex.bin').read_bytes()[:512]); struct.pack_into('>II', data, 0, 0xffffe0, 0x200)
    def put(code, *v): data.extend(struct.pack('>' + code, *v))
    def poke(a, v, size=1): put('HHI', 0x13fc if size == 1 else 0x33fc, v, a)        # move.b/w #v,a
    def wait(n): put('HI', 0x203c, n); put('HH', 0x5380, 0x66fc)                    # move.l #n,d0 ; subq.l #1,d0 ; bne
    put('HH', 0x46fc, 0x2700); poke(0xa11100, 0x100, 2); poke(0xa11200, 0x100, 2)
    poke(0xc00004, 0x8004, 2); poke(0xc00004, 0x8144, 2)                             # display on: the blanking flag follows the frame
    for c in [0x9f, 0xbf, 0xdf, 0xff]: poke(0xc00011, c)
    for op in prog:
        if op[0] == 'ym':
            poke(0xa04000 + 2 * op[1], op[2]); poke(0xa04001 + 2 * op[1], op[3])
            for _ in range(16): put('H', 0x4e71)
        elif op[0] == 'psg': poke(0xc00011, op[1])
        elif op[0] == 'wait': wait(op[1])
        elif op[0] == 'frames':
            for _ in range(op[1]):                                                   # btst #3,status ; bne / beq
                put('HHIH', 0x0839, 3, 0xc00005, 0x66f6); put('HHIH', 0x0839, 3, 0xc00005, 0x67f6)
        elif op[0] == 'z80':                                                         # load a Z80 program and let it run
            for i, v in enumerate(op[1]): poke(0xa00000 + i, v)
            poke(0xa11200, 0, 2)
            for _ in range(32): put('H', 0x4e71)
            poke(0xa11200, 0x100, 2); poke(0xa11100, 0, 2)
        elif op[0] == 'dac':
            poke(0xa04000, 0x2a); loop = len(data)
            poke(0xa04001, op[2]); wait(op[1]); poke(0xa04001, op[3]); wait(op[1]); put('HI', 0x4ef9, loop)
    put('H', 0x60fe)
    while len(data) % 512: data.append(0xff)
    struct.pack_into('>I', data, 0x1a4, len(data) - 1)
    struct.pack_into('>H', data, 0x18e, sum(v[0] for v in struct.iter_unpack('>H', data[512:])) & 65535)
    Path(path).write_bytes(data)
class Bench:
    def __init__(self, reference, tmp): self.reference = reference; self.path = Path(tmp) / 'case.bin'
    def run(self, prog, frames, skip=8, quiet_ok=False):
        """Left and right channels of both emulators as floats: (ours at 48000 Hz, reference at its own rate)."""
        cart(self.path, prog); m = Machine(self.path); r = Reference(self.reference, self.path); a = []; b = []
        try:
            for t in range(frames):
                m.step(0); r.step(0)
                if t >= skip: a.append(m.audio.copy()); b.append(r.sound.copy())
        finally: r.close()
        a = np.concatenate(a).astype(float); b = np.concatenate(b).astype(float)
        self.silent = np.abs(b - np.median(b, axis=0)).max() < 400
        assert quiet_ok or not self.silent, 'the reference stayed silent: the case tests nothing'
        return a, b
def z80_stream(wait, cycles=8, swing=100):
    """A Z80 program that feeds a 256-entry sine table to the sample register, one entry every 30+13*wait clocks
    (wait 9 is about 24 kHz, more than one sample a line)."""
    code = bytes([0xf3, 0x21, 0x00, 0x40, 0x36, 0x2b, 0x23, 0x36, 0x80, 0x2b, 0x36, 0x2a, 0x23, 0x11, 0x00, 0x01,       # di; DAC on; select it
                  0x1a, 0x77, 0x1c, 0x06, wait, 0x10, 0xfe, 0xc3, 0x10, 0x00])                                         # ld a,(de); ld (hl),a; inc e; djnz; jp
    table = bytes(int(round(128 + swing * math.sin(2 * math.pi * cycles * i / 256))) for i in range(256))
    return code + bytes(0x100 - len(code)) + table
def fnum(hz, block): return round(hz * 144 * (1 << 21) / (7670454 * (1 << block)))
def voice(ch, hz, block=4, alg=7, fb=0, tl=(127, 127, 127, 0), mul=(1, 1, 1, 1), dt=(0, 0, 0, 0), ar=(31,) * 4, dr=(0,) * 4, sr=(0,) * 4,
          sl=(0,) * 4, rr=(15,) * 4, ks=(0,) * 4, am=(0,) * 4, ssg=(0,) * 4, pan=0xc0, ams=0, pms=0, key=0xf0, on=True):
    half, c = ch // 3, ch % 3; ops = []
    for i in range(4):
        o = OFFSET[i] + c
        for reg, v in [(0x30, dt[i] << 4 | mul[i]), (0x40, tl[i]), (0x50, ks[i] << 6 | ar[i]), (0x60, am[i] << 7 | dr[i]), (0x70, sr[i]),
                       (0x80, sl[i] << 4 | rr[i]), (0x90, ssg[i])]: ops.append(('ym', half, reg + o, v))
    f = fnum(hz, block)
    for reg, v in [(0xb0, fb << 3 | alg), (0xb4, pan | ams << 4 | pms), (0xa4, block << 3 | f >> 8), (0xa0, f & 255)]: ops.append(('ym', half, reg + c, v))
    if on: ops.append(('ym', 0, 0x28, key | c | (4 if half else 0)))
    return ops
def spectrum(x, rate):
    x = x - x.mean(); w = np.hanning(len(x)); n = 8 * len(x)
    return np.abs(np.fft.rfft(x * w, n)) / (w.sum() / 2), rate / n
def level_at(sp, step, hz, span=8.0):
    lo, hi = int((hz - span) / step), int((hz + span) / step) + 1
    return float(sp[max(lo, 0):hi].max())
def partials(sp, step, top, floor, apart=20.0):
    """Frequencies of the spectral peaks below top Hz that are stronger than floor, at least apart Hz from each other."""
    out = []; n = int(top / step)
    idx = np.nonzero((sp[1:n - 1] > sp[:n - 2]) & (sp[1:n - 1] >= sp[2:n]) & (sp[1:n - 1] > floor))[0] + 1
    for i in idx:
        if not out or (i - out[-1]) * step > apart: out.append(i)
        elif sp[i] > sp[out[-1]]: out[-1] = i
    return [i * step for i in out]
def pitch(x, rate, lo=40.0, hi=4000.0):
    sp, step = spectrum(x, rate); a, b = int(lo / step), int(hi / step); i = int(np.argmax(sp[a:b])) + a
    y0, y1, y2 = np.log(np.maximum(sp[i - 1:i + 2], 1e-12)); return (i + .5 * (y0 - y2) / (y0 - 2 * y1 + y2)) * step
def loudness(x, rate, ms=20):
    """Level in dB of consecutive windows, starting at the first sample that is clearly not silence."""
    x = x - np.median(x); on = np.nonzero(np.abs(x) > 24)[0]
    if not len(on): return np.zeros(0)
    x = x[on[0]:]; n = int(rate * ms / 1000); k = len(x) // n
    return 10 * np.log10(np.maximum((x[:k * n].reshape(k, n) ** 2).mean(axis=1), 1e-3))
def compare_tone(a, b, rate, top=2500.0, steady=True, apart=20.0, span=8.0, bottom=40.0):
    """Largest relative difference over the reference's strong partials, or None when the tone is not steady.
    With steady=False (a tone the low-frequency oscillator keeps moving) the partials are its sidebands."""
    spa, sta = spectrum(a, 48000); spb, stb = spectrum(b, rate); peak = spb.max()
    half = len(b) // 2; s1, t1 = spectrum(b[:half], rate); s2, t2 = spectrum(b[half:], rate)
    worst = 0.0; n = 0
    for hz in partials(spb, stb, top, peak * 0.03, apart):
        if hz < bottom: continue                       # below the notes: what the output coupling leaves of slow level changes
        if steady and abs(level_at(s1, t1, hz) - level_at(s2, t2, hz)) > 0.04 * peak: return None    # the reference itself is not steady
        ref = level_at(spb, stb, hz, span); worst = max(worst, abs(level_at(spa, sta, hz, span) - ref) / max(ref, peak * 0.1)); n += 1
    return (worst, n) if n else None
def compare_curve(a, b, rate, floor_db=-46.0, tol_db=2.0):
    """Number of 20 ms steps where the reference's level lies outside what we produce in that step or its neighbours.
    Steps where both are below one step of the chip's 9-bit converter (30 dB here) are not compared."""
    la = loudness(a, 48000); lb = loudness(b, rate); n = min(len(la), len(lb)) - 1; top = lb.max(); bad = 0; worst = 0.0
    floor = max(top + floor_db, 30.0)
    for k in range(1, n):
        if lb[k] < floor and la[k] < floor: continue
        lo, hi = la[k - 1:k + 2].min() - tol_db, la[k - 1:k + 2].max() + tol_db
        if not lo <= lb[k] <= hi: bad += 1; worst = max(worst, min(abs(lb[k] - lo), abs(lb[k] - hi)) + tol_db)
    return bad, worst, n
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--reference', required=True); ap.add_argument('--patches', type=int, default=40)
    ap.add_argument('--seed', type=int, default=2612); ap.add_argument('--only', default=''); ap.add_argument('--verbose', action='store_true'); a = ap.parse_args()
    rng = random.Random(a.seed); fails = []; counts = {}
    def want(name): return not a.only or a.only == name
    def note(group, ok, text):
        counts.setdefault(group, [0, 0]); counts[group][0] += 1
        if not ok: counts[group][1] += 1; fails.append(group + ': ' + text)
        if a.verbose or not ok: print(('ok   ' if ok else 'FAIL ') + group + ': ' + text, flush=True)
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as tmp:
        bench = Bench(a.reference, tmp)
        probe = Reference(a.reference, ROOT / 'roms' / 'apex.bin'); probe.step(0)
        import ctypes as C
        class AV(C.Structure): _fields_ = [('geo', C.c_uint * 4), ('ratio', C.c_float), ('fps', C.c_double), ('rate', C.c_double)]
        info = AV(); probe.lib.retro_get_system_av_info(C.byref(info)); rate = info.rate; probe.close()
        if want('tones'):
            skipped = 0
            for n in range(a.patches):
                alg = rng.randrange(8); fb = rng.choice([0, 0, 1, 2, 3, 4, 5, 6, 7]); carriers = {0: [3], 1: [3], 2: [3], 3: [3], 4: [1, 3], 5: [1, 2, 3], 6: [1, 2, 3], 7: [0, 1, 2, 3]}[alg]
                tl = tuple(rng.randrange(0, 24) if i in carriers else rng.randrange(14, 56) for i in range(4))
                mul = tuple(rng.choice([0, 1, 1, 1, 2, 2, 3, 4, 5, 7]) for _ in range(4)); d = rng.randrange(8); hz = rng.choice([110, 164.8, 220, 261.6, 330, 440])
                text = 'patch %d alg %d fb %d tl %s mul %s dt %d at %.1f Hz' % (n, alg, fb, tl, mul, d, hz)
                x, y = bench.run(voice(rng.randrange(6), hz, alg=alg, fb=fb, tl=tl, mul=mul, dt=(d,) * 4), 70, skip=22)
                res = compare_tone(x[:, 0], y[:, 0], rate)
                if res is None: skipped += 1; continue
                note('tones', res[0] <= 0.06, text + ': %d partials, largest difference %.1f%%' % (res[1], 100 * res[0]))
            counts['tones skipped (not steady in the reference)'] = [skipped, 0]
            assert counts.get('tones', [0])[0] >= a.patches // 2, 'too many patches were skipped'
        if want('envelopes'):
            quiet = 0
            for n in range(a.patches):
                ar, dr, sr, sl, rr, ks = rng.randrange(6, 32), rng.randrange(0, 32), rng.randrange(0, 28), rng.randrange(16), rng.randrange(16), rng.randrange(4)
                block = rng.randrange(2, 7); hz = rng.choice([350, 500, 700]) * 2 ** (block - 4); hold = rng.choice([6, 11, 17])
                text = 'case %d ar %d dr %d sr %d sl %d rr %d ks %d block %d held %d frames' % (n, ar, dr, sr, sl, rr, ks, block, hold)
                prog = [('frames', 12)] + voice(0, hz, block=block, ar=(ar,) * 4, dr=(dr,) * 4, sr=(sr,) * 4, sl=(sl,) * 4, rr=(rr,) * 4, ks=(ks,) * 4) + [('frames', hold), ('ym', 0, 0x28, 0)]
                x, y = bench.run(prog, 90, quiet_ok=True)
                if bench.silent: quiet += 1; continue              # an attack too slow to be heard within the hold
                bad, worst, steps = compare_curve(x[:, 0], y[:, 0], rate)
                note('envelopes', bad == 0, text + ': %d of %d steps differ, by up to %.1f dB' % (bad, steps, worst))
            counts['envelopes skipped (silent in the reference)'] = [quiet, 0]
            assert counts.get('envelopes', [0])[0] >= a.patches // 2, 'too many envelope cases were skipped'
        if want('ssg'):
            # 33 frames: the release then starts well inside a cycle of each of these shapes, not at a turn
            for shape in range(8, 16):
                for dr, sl in [(14, 6), (16, 15), (11, 2)]:
                    prog = [('frames', 12)] + voice(1, 600, ar=(31,) * 4, dr=(dr,) * 4, sr=(dr - 2,) * 4, sl=(sl,) * 4, rr=(8,) * 4, ssg=(shape,) * 4) + [('frames', 33), ('ym', 0, 0x28, 1)]
                    x, y = bench.run(prog, 90)
                    bad, worst, steps = compare_curve(x[:, 0], y[:, 0], rate)
                    note('ssg', bad == 0, 'shape %d dr %d sl %d: %d of %d steps differ, by up to %.1f dB' % (shape, dr, sl, bad, steps, worst))
        if want('pitch'):
            for d in range(8):
                for block, hz in [(1, 70.0), (3, 262.0), (6, 2100.0)]:
                    x, y = bench.run(voice(2, hz, block=block, dt=(d,) * 4), 80, skip=20)
                    fa, fb_ = pitch(x[:, 0], 48000), pitch(y[:, 0], rate)
                    note('pitch', abs(fa - fb_) < 0.25 + fb_ * 2e-4, 'detune %d at block %d: %.3f Hz here, %.3f Hz in the reference' % (d, block, fa, fb_))
            for mode in (0x00, 0x40):
                # Channel 3 with its own pitch for operators 1 to 3 (registers A8-AA / AC-AE) when the mode bit is set.
                prog = voice(2, 300, alg=7, tl=(0, 0, 0, 0), on=False) + [('ym', 0, 0x27, mode)]
                for slot, hz in [(0, 450), (1, 610), (2, 790)]: f = fnum(hz, 4); prog += [('ym', 0, 0xac + slot, 4 << 3 | f >> 8), ('ym', 0, 0xa8 + slot, f & 255)]
                x, y = bench.run(prog + [('ym', 0, 0x28, 0xf2)], 80, skip=20)
                spa, sta = spectrum(x[:, 0], 48000); spb, stb = spectrum(y[:, 0], rate)
                pa = [round(v) for v in partials(spa, sta, 1200, spa.max() * 0.2)]; pb = [round(v) for v in partials(spb, stb, 1200, spb.max() * 0.2)]
                note('pitch', len(pa) == len(pb) and all(abs(u - v) <= 1 for u, v in zip(pa, pb)), 'channel 3 mode %02x: partials at %s Hz here, %s Hz in the reference' % (mode, pa, pb))
            # The high frequency byte only takes effect when the low byte is written after it.
            f1, f2 = fnum(330, 4), fnum(520, 3)
            prog = voice(0, 330) + [('ym', 0, 0xa0, f2 & 255), ('ym', 0, 0xa4, 3 << 3 | f2 >> 8)]
            x, y = bench.run(prog, 80, skip=20); fa, fb_ = pitch(x[:, 0], 48000), pitch(y[:, 0], rate)
            note('pitch', abs(fa - fb_) < 0.4, 'low byte then high byte: %.2f Hz here, %.2f Hz in the reference' % (fa, fb_))
        if want('lfo'):
            # The oscillator turns the note into a carrier with sidebands; with a long window their levels do not depend on where it started.
            for speed in (0, 3, 6, 7):
                for kind, depths in (('tremolo', (1, 2, 3)), ('vibrato', (1, 3, 5, 7))):
                    for depth in depths:
                        note_ = voice(0, 800, am=(1,) * 4, ams=depth) if kind == 'tremolo' else voice(3, 800, pms=depth)
                        x, y = bench.run([('ym', 0, 0x22, 8 | speed)] + note_, 200, skip=20)
                        res = compare_tone(x[:, 0], y[:, 0], rate, top=1100.0, steady=False, apart=1.5, span=0.8, bottom=300.0)
                        note('lfo', res[0] <= 0.06, '%s speed %d depth %d: %d partials, largest difference %.1f%%' % (kind, speed, depth, res[1], 100 * res[0]))
        if want('stream'):
            # Sampled sound written by the Z80: the pitch follows its instruction timing, and with more than one
            # write a line every write has to take effect at its own moment. The core runs 262 lines in a sixtieth
            # of a second where the console takes 1/59.92 s, so everything the processors time is 0.13% sharp here;
            # the unwanted partials (sample rate against chip rate) move with that, so their sum is compared.
            for wait, cycles in [(9, 8), (9, 20), (14, 8), (30, 4), (5, 16)]:
                x, y = bench.run([('ym', 1, 0xb6, 0xc0), ('z80', z80_stream(wait, cycles))], 80, skip=20)
                want_hz = 3579545 / (30 + 13 * wait) * cycles / 256; fa, fb_ = pitch(x[:, 0], 48000), pitch(y[:, 0], rate)
                text = 'a sample every %d Z80 clocks' % (30 + 13 * wait)
                note('stream', abs(fb_ - want_hz) < 0.3 and abs(fa / fb_ - 1.00129) < 4e-4, text + ': tone at %.2f Hz here, %.2f Hz in the reference (%.2f Hz by the instruction times)' % (fa, fb_, want_hz))
                out = []
                for w, r, f0 in ((x[:, 0], 48000, fa), (y[:, 0], rate, fb_)):
                    sp, st = spectrum(w, r); main = level_at(sp, st, f0)
                    out.append((main, float(np.sqrt(sum(level_at(sp, st, hz) ** 2 for hz in partials(sp, st, 6000.0, main * 0.01) if abs(hz - f0) > 20)))))
                (ma, sa), (mb, sb) = out
                note('stream', abs(ma - mb) <= 0.03 * mb and abs(sa - sb) <= 0.02 * mb, text + ': tone level %.0f here, %.0f in the reference; other partials below 6 kHz sum to %.0f here, %.0f there' % (ma, mb, sa, sb))
        if want('levels'):
            def rms(v): v = v - v.mean(axis=0); return float(np.sqrt((v ** 2).mean()))
            cases = [('one FM carrier at full level', voice(0, 440)), ('six FM channels', sum([voice(c, 220 * (c + 2)) for c in range(6)], [])),
                     ('four carriers into the channel limit', voice(0, 440, tl=(0, 0, 0, 0))), ('one side only', voice(4, 440, pan=0x80)),
                     ('PSG tone', [('psg', 0x8e), ('psg', 0x0f), ('psg', 0x90)]), ('PSG three tones', [('psg', v) for v in (0x8e, 0x0f, 0x90, 0xa0, 0x08, 0xb0, 0xc0, 0x05, 0xd0)]),
                     ('sample register square wave', [('ym', 0, 0x2b, 0x80), ('ym', 1, 0xb6, 0xc0), ('dac', 600, 0xff, 0x00)]),
                     ('sample register at half swing', [('ym', 0, 0x2b, 0x80), ('ym', 1, 0xb6, 0xc0), ('dac', 600, 0xc0, 0x40)])]
            for name, prog in cases:
                x, y = bench.run(prog, 80, skip=20)
                for side in (0, 1):
                    ra, rb = rms(x[:, side]), rms(y[:, side])
                    note('levels', abs(ra - rb) <= 0.04 * max(rb, 1) + 12, '%s, %s: rms %.0f here, %.0f in the reference' % (name, 'left' if side == 0 else 'right', ra, rb))
    print('; '.join('%s %d (failed %d)' % (k, v[0], v[1]) for k, v in counts.items()))
    print('%d mismatches' % len(fails)); sys.exit(1 if fails else 0)
if __name__ == '__main__': main()
