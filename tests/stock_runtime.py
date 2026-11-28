"""Cross-check the portable scalar ABI across Genesis, Sega CD, 32X, and Saturn against the unmodified installed Mercury runtime."""
import argparse,hashlib,json,os,subprocess,tempfile
from pathlib import Path
from verify import ROOT,ALL_GAMES,pad_for,digest_native
import numpy as np
def main():
 a=argparse.ArgumentParser()
 a.add_argument('--stdlib',type=Path,default=Path(os.environ.get('MERCURY_STDLIB_DIR','/usr/lib/mercury')))
 std=a.parse_args().stdlib.resolve()
 # --refresh generates the original .c, .mh and .mih files in build.
 with tempfile.TemporaryDirectory() as d:
  exe=Path(d)/'official';hg=std/'lib'/'hlc.gc'
  cmd=['cc','-O3','-no-pie','-DMR_HIGHLEVEL_CODE','-DMR_CONSERVATIVE_GC']
  cmd+=['-I'+str(x) for x in (std/'conf',std/'inc',std/'ints',hg/'inc',ROOT/'src',ROOT/'build')]
  cmd += [str(ROOT/'build'/'mercury_drive.c'),str(ROOT/'src'/'appliance.c'),str(ROOT/'tests'/'stock_host.c'),'-L'+str(hg),'-L'+str(std/'lib'),'-Wl,-Bstatic','-Wl,--start-group','-lmer_std','-lmer_rt','-lgc','-Wl,--end-group','-Wl,-Bdynamic','-Wl,-z,noexecstack','-lm','-ldl','-lpthread','-o',str(exe)]
  subprocess.run(cmd,check=True)
  results={}
  for g,ext in ALL_GAMES:
   raw=subprocess.run([str(exe),str(ROOT/'roms'/(g+ext))],input=bytes(pad_for(g,t) for t in range(180)),capture_output=True,check=True).stdout
   frames=np.frombuffer(raw,dtype=np.uint8).reshape(180,-1)
   digest={'video':hashlib.sha256(frames[:,:320*224*4].tobytes()).hexdigest(),'pcm':hashlib.sha256(frames[:,320*224*4:].tobytes()).hexdigest()}
   assert digest==digest_native(g),(g,'stock runtime diverged from native')
   results[g]=digest
  (ROOT/'tests'/'stock-runtime-results.json').write_text(json.dumps(results,indent=2)+'\n')
  print(f'Official HLC runtime matched 180 complete native/WASM frames and PCM blocks for all {len(ALL_GAMES)} games.')
if __name__=='__main__':main()
