"""Test of the PlayStation sound chip's sample playback against a model written from the specification.

A generated program loads one looping block of ADPCM into sound RAM, sets voice 0 playing it at a
chosen pitch and idles. The model below decodes the same block, steps the pitch counter and applies
the chip's four-point interpolation (the weights are read from tools/build_core.py; the formula is
the one in the psx-spx specification, written out again here), giving the voice's output at 44.1 kHz.
The core's 48 kHz output is compared with it harmonic by harmonic, after allowing for the straight-line
resampling from 44.1 kHz. Two waveforms (a pulse with every harmonic, a ramp) at nine pitches, from
a quarter of the recorded rate to three times.

What this does not cover: reverb (not implemented), noise, pitch modulation, envelopes other than
full level, and stereo volume sweeps.
Usage: python3 tests/verify_ps1_spu.py [--verbose]
"""
import argparse, struct, sys, tempfile
from pathlib import Path
import numpy as np
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools')); sys.path.insert(0, str(ROOT / 'tests'))
from machine import Machine
from build_core import SPU_GAUSS as G
from verify_ps1_cpu import image, I, BASE
SPU = 0x1f801c00
def poke(addr, value): return [I(0x0f, 0, 8, addr >> 16), I(0x0d, 0, 9, value & 0xffff), I(0x29, 8, 9, addr & 0xffff)]     # lui / ori / sh
def block(nibbles, shift):
    """One 16-byte ADPCM block (filter 0: a sample is its nibble shifted up) that loops on itself."""
    assert len(nibbles) == 28; b = bytearray([shift, 0x07])
    for k in range(0, 28, 2): b.append((nibbles[k] & 15) | ((nibbles[k + 1] & 15) << 4))
    return bytes(b)
def program(data, pitch):
    w = []
    for a, v in [(0x1aa, 0x8000), (0x180, 0x3fff), (0x182, 0x3fff), (0x1a6, 0x0200)]: w += poke(SPU + a, v)
    for k in range(0, len(data), 2): w += poke(SPU + 0x1a8, data[k] | (data[k + 1] << 8))
    for a, v in [(0x000, 0x3fff), (0x002, 0x3fff), (0x004, pitch), (0x006, 0x0200), (0x008, 0x00ff), (0x00a, 0x0000), (0x1aa, 0xc000), (0x18a, 0), (0x188, 1)]: w += poke(SPU + a, v)
    here = BASE + 4 * len(w); w += [0x08000000 | ((here >> 2) & 0x3ffffff), 0]                                       # j here ; nop
    return b''.join(struct.pack('<I', x) for x in w)
def model(nibbles, shift, pitch, n):
    """The voice's output at 44.1 kHz for n samples, at full envelope and unit volume."""
    samples = [(v - 16 if v > 7 else v) << (12 - shift) for v in nibbles]; hist = [0, 0, 0, 0]; pos = 0; cnt = 0; out = []
    for _ in range(n):
        cnt += min(pitch, 0x3fff)
        while cnt >= 0x1000: cnt -= 0x1000; hist = [samples[pos]] + hist[:3]; pos = (pos + 1) % 28
        i = (cnt >> 4) & 0xff; new, old, older, oldest = hist
        out.append(((G[0xff - i] * oldest) >> 15) + ((G[0x1ff - i] * older) >> 15) + ((G[0x100 + i] * old) >> 15) + ((G[i] * new) >> 15))
    return np.array(out, dtype=float)
def harmonic(x, rate, hz):
    """Amplitude of the component at hz (a least-squares fit of a sine and a cosine over whole periods)."""
    n = int(int(len(x) * hz / rate) * rate / hz); t = np.arange(n) / rate; x = x[:n] - x[:n].mean()
    return 2 * abs(np.dot(x, np.exp(-2j * np.pi * hz * t))) / n
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('--verbose', action='store_true'); a = ap.parse_args(); bad = 0; cases = 0; checked = 0
    waves = {'pulse': ([7] + [0] * 27, 0), 'ramp': ([(k % 14) - 7 for k in range(28)], 2)}
    with tempfile.TemporaryDirectory(dir=str(ROOT / 'build') if (ROOT / 'build').is_dir() else None) as tmp:
        path = Path(tmp) / 'spu.iso'
        for name, (nib, shift) in waves.items():
            for pitch in (0x0400, 0x0800, 0x0aab, 0x0c00, 0x1000, 0x1555, 0x1800, 0x2000, 0x3000):
                path.write_bytes(image(program(block(nib, shift), pitch))); m = Machine(path); assert int(m.debug[55]) == 4; got = []
                for f in range(46):
                    m.step(0)
                    if f >= 16: got.append(m.audio[:, 0].astype(float).copy())
                assert int(m.debug[19]) == 0, 'the program stopped the machine'
                got = np.concatenate(got); want = model(nib, shift, pitch, 44100 // 2)[4410:]
                assert np.abs(got).max() > 500, 'the core stayed silent: the case tests nothing'
                period = (28 if name == 'pulse' else 14) * 4096 / pitch; f0 = 44100 / period; top = max(harmonic(want, 44100, f0 * k) for k in range(1, 8) if f0 * k < 20000)
                worst = 0.0; n = 0
                for k in range(1, 200):
                    hz = f0 * k
                    if hz > 12000: break
                    ref = harmonic(want, 44100, hz) * np.sinc(hz / 44100) ** 2     # the core's straight-line step from 44.1 to 48 kHz
                    if ref < top * 0.02: continue
                    worst = max(worst, abs(harmonic(got, 48000, hz) - ref) / max(ref, top * 0.1)); n += 1
                cases += 1; checked += n; ok = n >= 1 and worst <= 0.04; bad += not ok
                if a.verbose or not ok: print('%s %s at pitch %04x (fundamental %.1f Hz): %d harmonics below 12 kHz, largest difference %.1f%%' % ('ok  ' if ok else 'FAIL', name, pitch, f0, n, 100 * worst))
    print('cases: %d, harmonics compared: %d, mismatching cases: %d' % (cases, checked, bad)); sys.exit(1 if bad else 0)
if __name__ == '__main__': main()
