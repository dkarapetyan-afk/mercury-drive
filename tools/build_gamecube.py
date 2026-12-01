"""Make a page that plays a GameCube game from your own disc.

    python3 tools/build_gamecube.py DISC.rvz          (.iso, .gcm and .ciso work too)

The disc's program is translated to C (tools/gc_translate.py), compiled together with the GameCube devices
(src/gamecube.m by way of src/generated/gamecube.c, src/gc_host.c) to one WebAssembly module, and packed with
the player into web/local/<game>.html: open that page in a browser with WebGPU and pick the same disc image.
Everything made here contains the game's own code. It is for the owner of the disc, stays on this machine in
folders git ignores (build, web/local), and must not be published.

Which games: those whose whole program is the one the disc starts. TESTED below says which have been played.

Needs Python 3, the zstd library for RVZ images, and zig (ZIG names it; version 0.11 or later). About ten
minutes and 3 GB of disk the first time; afterwards only what has changed is made again.

    --native     also build libgame.so for the native harness (CC names the compiler)
    --refresh    make src/generated/gamecube.c anew from src/gamecube.m (needs mmc, see tools/build_core.py)
    --no-page    stop after the module
    --refresh-only   make src/generated/gamecube.c and nothing else (no disc is needed)
"""
import argparse, base64, concurrent.futures, gzip, hashlib, html, json, os, re, shutil, subprocess, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[1]; sys.path.insert(0, str(ROOT / 'tools'))
from gc_disc import GameCubeDisc
OUT = ROOT / 'build' / 'gamecube'; SRC = ROOT / 'src'
# game and revision: the page's name (the folder under build/gamecube is the first two)
TESTED = {('GALE01', 2): 'melee', ('G2VE08', 0): 'viewtiful-joe-2', ('GVCE08', 0): 'viewtiful-joe-red-hot-rumble'}
COMMON = ['-fno-strict-aliasing', '-fwrapv', '-ffp-contract=off', '-O2', '-I' + str(SRC)]
WASM = ['-target', 'wasm32-freestanding', '-mcpu=generic+bulk_memory+sign_ext+nontrapping_fptoint+mutable_globals', '-nostdlib', '-g0']
EXPORTS = ['gc_boot', 'gc_frame', 'gc_mem_ptr', 'gc_cells_ptr', 'gc_cpu_ptr', 'gc_stop_info', 'gc_io_read']
def refresh():
    d = OUT / 'mmc'; d.mkdir(parents=True, exist_ok=True); shutil.copy(SRC / 'gamecube.m', d / 'gamecube.m')
    flags = ['--mercury-standard-library-directory', os.environ['MERCURY_STDLIB_DIR']] if 'MERCURY_STDLIB_DIR' in os.environ else []
    subprocess.run(['mmc', '--grade', 'hlc.gc', *flags, '-O', '3', '--compile-to-c', 'gamecube.m'], cwd=d, check=True)
    code = re.sub(r'^#include "[^"]+\.mi?h"\s*$', '', (d / 'gamecube.c').read_text(), flags=re.M); h = (d / 'gamecube.mih').read_text()
    proto = h[h.index('void MR_CALL'):h.index('#ifdef __cplusplus', h.index('void MR_CALL'))]
    (SRC / 'generated' / 'gamecube.c').write_text('#include "gc_runtime.h"\n' + proto + '\n' + code)
def compile_all(compiler, flags, files, where, jobs):
    """Compile what has changed since it was last compiled (by the contents of the file and the headers, and the flags)."""
    where.mkdir(parents=True, exist_ok=True); heads = b''.join(p.read_bytes() for p in (SRC / 'gc_cpu.h', SRC / 'gc_host.h', SRC / 'gc_runtime.h')) + ' '.join(flags).encode(); objs = []; todo = []
    for f in files:
        o = where / (f.stem + '.o'); m = where / (f.stem + '.sum'); extra = (f.parent / 'gc_funcs.h').read_bytes() if f.name.startswith('part_') else b''
        s = hashlib.sha256(heads + extra + f.read_bytes()).hexdigest(); objs.append(o)
        if not (o.exists() and m.exists() and m.read_text() == s): todo.append((f, o, m, s))
    done = 0
    def one(t):
        f, o, m, s = t; subprocess.run([*compiler, *flags, *(['-fno-builtin'] if f.name == 'gc_host.c' else []), '-c', str(f), '-o', str(o)], check=True); m.write_text(s)
    with concurrent.futures.ThreadPoolExecutor(jobs) as ex:
        for _ in ex.map(one, todo): done += 1; print('\r  compiled %d of %d' % (done, len(todo)), end='', flush=True)
    if todo: print()
    return objs
def page(module, disc, title, name):
    js = '\n'.join((ROOT / 'web' / 'gc' / n).read_text() for n in ('gpu.js', 'disc.js', 'pad.js', 'page.js'))
    game = json.dumps({'id': disc.id, 'revision': disc.revision, 'title': title, 'name': name}); esc = html.escape(title)
    t = (ROOT / 'web' / 'gamecube.template.html').read_text().replace('__TITLE__', esc).replace('__SCRIPTS__', 'const GAME = %s;\n' % game.replace('<', '\\u003c') + js).replace('__MODULE__', base64.b64encode(gzip.compress(module, 9)).decode('ascii'))
    d = ROOT / 'web' / 'local'; d.mkdir(exist_ok=True); (d / (name + '.html')).write_text(t); return d / (name + '.html')
def main():
    ap = argparse.ArgumentParser(); ap.add_argument('disc', nargs='?'); ap.add_argument('--refresh-only', action='store_true'); ap.add_argument('--native', action='store_true'); ap.add_argument('--refresh', action='store_true'); ap.add_argument('--no-page', action='store_true'); ap.add_argument('--jobs', type=int, default=os.cpu_count() or 4); a = ap.parse_args()
    if a.refresh_only: OUT.mkdir(parents=True, exist_ok=True); refresh(); return
    if not a.disc: ap.error('which disc image?')
    disc = GameCubeDisc(a.disc); key = (disc.id, disc.revision); out = OUT / ('%s-%d' % key); title = disc.read(0x20, 0x3e0).split(b'\0')[0].decode('latin-1').strip()
    name = TESTED.get(key) or re.sub('[^a-z0-9]+', '-', title.lower()).strip('-') or disc.id.lower()
    print('%s (%s, revision %d)%s' % (title, disc.id, disc.revision, '' if key in TESTED else ': not one of the discs this was tested with'))
    out.mkdir(parents=True, exist_ok=True); dol = disc.program(); (out / 'main.dol').write_bytes(dol)
    if a.refresh: refresh()
    stamp = out / 'c' / 'stamp'; want = hashlib.sha256(dol + (ROOT / 'tools' / 'gc_translate.py').read_bytes()).hexdigest()
    if not (stamp.exists() and stamp.read_text() == want):
        print('translating the program'); subprocess.run([sys.executable, str(ROOT / 'tools' / 'gc_translate.py'), str(out / 'main.dol'), str(out / 'c')], check=True); stamp.write_text(want)
    files = sorted((out / 'c').glob('*.c')) + [SRC / 'generated' / 'gamecube.c', SRC / 'gc_host.c']
    zig = os.environ.get('ZIG', 'zig')
    print('compiling for WebAssembly'); objs = compile_all([zig, 'cc'], WASM + COMMON, files, out / 'wasm', a.jobs); module = out / 'game.wasm'
    subprocess.run([zig, 'cc', *WASM[:2], '-nostdlib', '-g0', '-Wl,--strip-all', '-Wl,--no-entry', '-Wl,--export-memory', '-Wl,-z,stack-size=4194304', *['-Wl,--export=' + e for e in EXPORTS], *map(str, objs), '-o', str(module)], check=True)
    print('module: %.1f MB' % (module.stat().st_size / 1048576))
    if a.native:
        print('compiling natively'); cc = os.environ.get('CC', 'cc'); objs = compile_all([cc], ['-fPIC', *COMMON], files, out / 'native', a.jobs); subprocess.run([cc, '-shared', *map(str, objs), '-lm', '-o', str(out / 'libgame.so')], check=True)
    if not a.no_page: print('page:', page(module.read_bytes(), disc, title, name).relative_to(ROOT), '(open it in a browser with WebGPU and pick the same disc image; do not pass it on)')
if __name__ == '__main__': main()
