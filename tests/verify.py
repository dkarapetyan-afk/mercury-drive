"""End-to-end cartridge, disc, 32X, Saturn, independent reference, audio calibration and WASM tests."""
import argparse, collections, ctypes as C, hashlib, json, os, struct, subprocess, sys, tempfile
from pathlib import Path
import numpy as np
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
from machine import Machine
from reference import Reference
GAMES=['apex','relay','prism']
ALL_GAMES=[('apex','.bin'),('relay','.bin'),('prism','.bin'),
           ('solaris','.iso'),('chrono','.iso'),
           ('spire','.32x'),('helios','.32x'),
           ('radiant','.iso'),('panzer','.iso'),('knockout','.iso'),('rivet','.iso')]
EXT=dict(ALL_GAMES)
def wait_for_game(m):
 for n in range(120):
  if m.word(0)>=1 and m.word(16)!=0:return n
  m.step(0)
 raise AssertionError('cartridge startup did not reach the first game tick')
def rgb9(a,peak):return np.rint(a.astype(np.float32)*(7/peak)).astype(np.uint8)
def pad_for(g,t):
 if g=='apex':return 16|(8 if 14<=t%125<37 else 4 if 65<=t%125<88 else 0)
 if g=='relay':return (32 if t%93<29 else 16)|(8 if t%168<25 else 4 if 70<t%168<88 else 0)|(64 if t%94==35 else 0)
 if g=='prism':return (16 if t%61==0 else 0)|(8 if 27<=t%130<60 else 4 if 83<=t%130<115 else 0)
 if g=='solaris':return (16 if t%10<7 else 32)|(8 if 12<=t%120<42 else 4 if 62<=t%120<92 else 0)|(1 if t%140<30 else 2 if 70<=t%140<100 else 0)
 if g=='chrono':return 16|(8 if 10<=t%110<45 else 4 if 55<=t%110<90 else 0)|(1 if t%120<25 else 2 if 60<=t%120<85 else 0)
 if g=='spire':return 16|(8 if 15<=t%100<40 else 4 if 55<=t%100<80 else 0)|(1 if t%120<20 else 2 if 60<=t%120<80 else 0)
 return 16|(8 if 14<=t%120<44 else 4 if 64<=t%120<94 else 0)|(1 if t%130<24 else 2 if 65<=t%130<89 else 0)
def state_game(g,m):
 offs={'apex':[0,2,6,8,16,20,24,26,28,30,64,66],'relay':[0,2,6,8,16,18,22,24,26,28,32,34,36,64,72,80,128,130],'prism':[0,2,6,8,16,20,22,26,30,176,178]}[g]
 return [m.word(i) for i in offs]
def crosscheck(g,lib,n):
 rom=ROOT/'roms'/(g+'.bin');m=Machine(rom);r=Reference(lib,rom)
 try:
  boot=[wait_for_game(v) for v in [m,r]]
  mism=0;worst=0;state_mismatch=0;unique=set();acc=[[],[]];scores=[]
  for k in range(n):
   pad=pad_for(g,k);m.step(pad);r.step(pad)
   pic=rgb9(m.video[:,:,:3],255);ref=rgb9(r.pic,238)
   diff=int(np.count_nonzero(np.any(pic!=ref,axis=2)));mism+=diff;worst=max(worst,diff)
   if state_game(g,m)!=state_game(g,r):state_mismatch+=1
   unique.add(hashlib.sha256(pic.tobytes()).hexdigest());scores.append(m.word(6))
   if k>20:
    acc[0].append(m.audio.copy());acc[1].append(r.sound.copy())
  aud={}
  for key,frames in zip(('mercury','genesis_plus_gx'),acc):
   a=np.concatenate(frames).astype(float)
   aud[key]={'rms_LR':np.round(np.sqrt((a*a).mean(axis=0)),2).tolist(),'stereo_difference_rms':round(float(np.sqrt(np.mean((a[:,0]-a[:,1])**2))),2),'peak':int(np.max(abs(a)))}
   assert min(aud[key]['rms_LR'])>100 and aud[key]['stereo_difference_rms']>30
  assert state_mismatch==0,(g,'RAM',state_mismatch)
  assert mism==0,(g,'different pixels',mism,'worst',worst)
  assert len(unique)>20 and max(scores)>0
  consumed=int(m.debug[0x21000+0x1ff4]);assert consumed>0
  return {'startup_frames_mercury_reference':boot,'compared_frames':n,'compared_pixels':n*320*224,'mismatched_pixels':mism,'mismatched_state_snapshots':state_mismatch,'unique_images':len(unique),'highest_score':max(scores),'z80_mailbox_notes_mod256':consumed,'audio':aud}
 finally:r.close()
def check_expansion(g,n):
 rom=ROOT/'roms'/(g+EXT[g]);m=Machine(rom)
 boot=wait_for_game(m);unique=set();colors=0;acc=[]
 for k in range(n):
  m.step(pad_for(g,k))
  pic=m.video[:,:,:3]
  unique.add(hashlib.sha256(pic.tobytes()).hexdigest())
  if k in (10,60):colors=max(colors,len(np.unique(pic.reshape(-1,3),axis=0)))
  if k>20:acc.append(m.audio.copy())
 a=np.concatenate(acc).astype(float)
 aud={'rms_LR':np.round(np.sqrt((a*a).mean(axis=0)),2).tolist(),'stereo_difference_rms':round(float(np.sqrt(np.mean((a[:,0]-a[:,1])**2))),2),'peak':int(np.max(abs(a)))}
 assert len(unique)>20,(g,len(unique))
 assert min(aud['rms_LR'])>100 and aud['stereo_difference_rms']>30,(g,aud)
 return {'hardware':{1:'sega_cd',2:'sega_32x',3:'sega_saturn'}[int(m.debug[55])],'startup_frames':boot,'frames':n,'unique_images':len(unique),'peak_colors':colors,'audio':aud}
def digest_native(g):
 m=Machine(ROOT/'roms'/(g+EXT.get(g,'.bin')));v=hashlib.sha256();s=hashlib.sha256()
 for t in range(180):
  m.step(pad_for(g,t));v.update(m.video.tobytes());s.update(m.audio.astype('<i4').tobytes())
 return {'video':v.hexdigest(),'pcm':s.hexdigest()}
def audio_rom(path,mode):
 # Fixed 68000 encodings for MOVE.B/W immediate to absolute-long and BRA.S.
 data=bytearray((ROOT/'roms'/'apex.bin').read_bytes()[:512]);struct.pack_into('>II',data,0,0xffffe0,0x200)
 def put(code,*v):data.extend(struct.pack('>'+code,*v))
 def poke(a,v,size=1):put('HHI',0x13fc if size==1 else 0x33fc,v,a)
 def ym(reg,v):
  poke(0xa04000,reg);poke(0xa04001,v)
  for _ in range(16):put('H',0x4e71)
 put('HH',0x46fc,0x2700);poke(0xa11100,0x100,2);poke(0xa11200,0x100,2)
 for c in [0x9f,0xbf,0xdf,0xff]:poke(0xc00011,c)
 if mode=='psg':
  for c in [0x8e,0x0f,0x90]:poke(0xc00011,c)
 else:
  for ch,hz,pan in [(0,440,128),(1,523.251,64)]:
   for off in [0,4,8,12]:
    for reg,value in [(0x30,1),(0x40,0 if off==12 else 127),(0x50,31),(0x60,0),(0x70,0),(0x80,15)]:ym(reg+off+ch,value)
   fnum=round(hz*288*(2**20)/(7670454*(2**4)))
   for reg,value in [(0xb0,7),(0xb4,pan),(0xa4,4*8+(fnum>>8)),(0xa0,fnum&255)]:ym(reg+ch,value)
   ym(0x28,128+ch)
 put('H',0x60fe)
 while len(data)%512:data.append(0xff)
 struct.pack_into('>I',data,0x1a4,len(data)-1)
 struct.pack_into('>H',data,0x18e,sum(v[0] for v in struct.iter_unpack('>H',data[512:]))&65535)
 path.write_bytes(data)
class Geometry(C.Structure):_fields_=[('bw',C.c_uint),('bh',C.c_uint),('mw',C.c_uint),('mh',C.c_uint),('ratio',C.c_float)]
class Timing(C.Structure):_fields_=[('fps',C.c_double),('rate',C.c_double)]
class AV(C.Structure):_fields_=[('geo',Geometry),('timing',Timing)]
def frequency(x,rate):
 x=x.astype(float);x-=x.mean();win=np.hanning(len(x));sp=np.abs(np.fft.rfft(x*win));i=int(np.argmax(sp[1:])+1)
 a,b,c=np.log(np.maximum(sp[i-1:i+2],1e-12));frac=.5*(a-c)/(a-2*b+c)
 return round(float((i+frac)*rate/len(x)),3)
def calibration(lib,tmp):
 res={}
 for mode,expected in [('psg',[3579545/32/254]*2),('fm',[440,523.251])]:
  path=tmp/(mode+'.bin');audio_rom(path,mode);machines=[Machine(path),Reference(lib,path)]
  try:
   info=AV();machines[1].lib.retro_get_system_av_info(C.byref(info));res[mode]={}
   for name,m,rate in zip(('mercury','genesis_plus_gx'),machines,[48000,info.timing.rate]):
    out=[]
    for t in range(100):
     m.step(0)
     if t>=18:out.append((m.audio if name=='mercury' else m.sound).copy())
    wave=np.concatenate(out);measured=[frequency(wave[:,c],rate) for c in range(2)]
    assert max(abs(x-y) for x,y in zip(expected,measured))<2.0,(mode,name,measured,expected)
    res[mode][name]={'sample_rate':rate,'Hz_LR':measured}
  finally:machines[1].close()
 return res
def wasm_digest(g):
 inputs=json.dumps([pad_for(g,t) for t in range(180)])
 p=subprocess.run(['node',ROOT/'tests'/'wasm_hash.cjs',ROOT/'web'/'drive.wasm',ROOT/'roms'/(g+EXT.get(g,'.bin')),inputs],capture_output=True,text=True,check=True)
 return json.loads(p.stdout)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--reference',required=True);ap.add_argument('--frames',type=int,default=240);ap.add_argument('--output',default=str(ROOT/'tests'/'results.json'));a=ap.parse_args()
 res={'reference_sha256':hashlib.sha256(Path(a.reference).read_bytes()).hexdigest(),'geometry':[320,224],'comparison':'Every pixel compared in Genesis 3-bit RGB, every game tick after startup; 180-frame native/WASM parity checked across all 11 titles.','games':{},'expansions':{}}
 for g in GAMES:
  sub=crosscheck(g,a.reference,a.frames);v=digest_native(g);assert v==wasm_digest(g),(g,'wasm output')
  sub['native_wasm_exact_hashes_180_frames']=v;res['games'][g]=sub
 for g,ext in ALL_GAMES:
  if g in GAMES:continue
  sub=check_expansion(g,a.frames);v=digest_native(g);assert v==wasm_digest(g),(g,'wasm output')
  sub['native_wasm_exact_hashes_180_frames']=v;res['expansions'][g]=sub
 with tempfile.TemporaryDirectory() as tmp:res['audio_calibration']=calibration(a.reference,Path(tmp))
 Path(a.output).write_text(json.dumps(res,indent=2)+'\n');print(json.dumps(res,indent=2))
if __name__=='__main__':main()
