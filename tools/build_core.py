"""Compile Mercury to high-level C, then compile that same output for each host."""
import argparse, math, os, re, shutil, subprocess
from pathlib import Path
root=Path(__file__).resolve().parents[1]
src=root/'src'
build=root/'build'
def run(args): subprocess.run(list(map(str,args)),cwd=build,check=True)
def main():
    p=argparse.ArgumentParser();p.add_argument('--wasm',action='store_true');p.add_argument('--native',action='store_true');p.add_argument('--refresh',action='store_true'); a=p.parse_args()
    build.mkdir(exist_ok=True); (root/'native').mkdir(exist_ok=True); (root/'web').mkdir(exist_ok=True)
    (build/'sine.inc').write_text(','.join(str(round(4095*math.sin(i*2*math.pi/1024))) for i in range(1024)))
    if a.refresh:
        shutil.copy(src/'mercury_drive.m',build/'mercury_drive.m')
        flags=['--mercury-standard-library-directory',os.environ['MERCURY_STDLIB_DIR']] if 'MERCURY_STDLIB_DIR' in os.environ else []
        run(['mmc','--grade','hlc.gc',*flags,'-O','3','--compile-to-c','mercury_drive.m'])
        code=(build/'mercury_drive.c').read_text()
        interface=(build/'mercury_drive.mih').read_text()
        # The compiler includes the transitive interfaces of io and int. This
        # closed module uses only six integer routines and the scalar ABI.
        # Retain every generated procedure body verbatim.
        code=re.sub(r'^#include "[^"]+\.mi?h"\s*$','',code,flags=re.M)
        proto=interface[interface.index('void MR_CALL'):interface.index('#ifdef __cplusplus',interface.index('void MR_CALL'))]
        out=src/'generated';out.mkdir(exist_ok=True)
        (out/'mercury_drive.c').write_text('#include "scalar_runtime.h"\n'+proto+'\n'+code)
    unit=src/'generated'/'mercury_drive.c'
    shared=['-O3','-fno-strict-aliasing','-I'+str(src),'-I'+str(build),unit,src/'appliance.c']
    if a.native: run([os.environ.get('CC','cc'),'-fPIC','-shared',*shared,'-o',root/'native'/'libmercurydrive.so'])
    if a.wasm:
        z=os.environ.get('ZIG','zig')
        exports=['md_cart_ptr','md_video_ptr','md_audio_ptr','md_debug_ptr','md_load','md_step']
        run([z,'cc','-target','wasm32-freestanding','-nostdlib','-g0','-Wl,--strip-all','-Wl,--no-entry','-Wl,--export-memory','-Wl,-z,stack-size=524288',*[f'-Wl,--export={name}' for name in exports],*shared,'-o',root/'web'/'drive.wasm'])
if __name__=='__main__':main()
