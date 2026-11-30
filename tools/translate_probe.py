"""Measure what translating emulated processor code to WebAssembly at run time would gain over interpreting it.

Writes a generated PlayStation program (one loop of ten instructions: a load, arithmetic, shifts, a
store and a branch with its delay slot) and an idle program as disc images, then runs
tools/translate_probe.js under Node on web/drive.wasm. That script times the core's interpreter on the
loop, generates WebAssembly for the same loop two ways, checks both against a model and times them.
Then tools/translate_probe_native.c does the same for the native library: the loop is turned into
x86-64 machine code at run time and timed against the natively compiled interpreter.
Needs Node; the native part needs an x86-64 host and a C compiler. Usage: python3 tools/translate_probe.py
"""
import json, os, shutil, struct, subprocess, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tests')); sys.path.insert(0, str(ROOT / 'tools'))
from verify_ps1_cpu import image, I, R, BASE
def words(w): return b''.join(struct.pack('<I', x & 0xffffffff) for x in w)
def main():
    tmp = ROOT / '.local' / 'tmp' / ('translate-probe-%d' % os.getpid()); tmp.mkdir(parents=True)
    try:
        # v0=2 v1=3 t0=8 t1=9 t2=10 t3=11 s0=16 s1=17
        init = [I(0x0f, 0, 17, 0x8010), I(0x0d, 17, 17, 0x4000), I(0x0d, 0, 3, 0x1234), R(0x21, 0, 0, 2)]       # s1 = end of the data, v1 = seed, v0 = 0
        outer = [I(0x0f, 0, 16, 0x8010)]                                                                         # s0 = start of the data
        loop = [I(0x23, 16, 8, 0), I(0x09, 16, 16, 4), R(0x21, 2, 8, 2), R(0x26, 3, 2, 3), R(0x00, 0, 2, 9, 3), R(0x02, 0, 2, 10, 29),
                R(0x25, 9, 10, 2), I(0x2b, 16, 3, -4), I(0x05, 16, 17, -9), I(0x09, 11, 11, 1)]                  # lw / addiu / addu / xor / sll / srl / or / sw / bne / addiu
        back = BASE + 4 * len(init); prog = init + outer + loop + [0x08000000 | ((back >> 2) & 0x3ffffff), 0]
        (tmp / 'bench.iso').write_bytes(image(words(prog))); (tmp / 'halt.iso').write_bytes(image(words([0x08000000 | ((BASE >> 2) & 0x3ffffff), 0])))
        (tmp / 'bench.json').write_text(json.dumps({'loop': [x & 0xffffffff for x in loop]}))
        code = subprocess.run(['node', str(ROOT / 'tools' / 'translate_probe.js'), str(tmp)], cwd=str(ROOT)).returncode
        # the native library's side: the same loop turned into x86-64 machine code (needs a C compiler; skipped elsewhere)
        import platform
        if platform.machine() in ('x86_64', 'AMD64') and shutil.which('cc') and (ROOT / 'src' / 'generated' / 'mercury_drive.c').is_file():
            exe = tmp / 'probe_native'
            built = subprocess.run(['cc', '-O3', '-fno-strict-aliasing', '-I' + str(ROOT / 'src'), '-I' + str(ROOT / 'build'), str(ROOT / 'src' / 'generated' / 'mercury_drive.c'),
                                    str(ROOT / 'src' / 'appliance.c'), str(ROOT / 'tools' / 'translate_probe_native.c'), '-o', str(exe)], capture_output=True, text=True)
            if built.returncode: print('native part not built:', built.stderr.strip().splitlines()[-1] if built.stderr.strip() else 'compiler failed'); code = code or 1
            else: code = subprocess.run([str(exe), str(tmp)]).returncode or code
        else: print('native part skipped (needs an x86-64 host, a C compiler and the generated core source)')
        sys.exit(code)
    finally: shutil.rmtree(tmp, ignore_errors=True)
if __name__ == '__main__': main()
