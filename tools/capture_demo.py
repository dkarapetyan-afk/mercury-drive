"""Record gameplay across Genesis, Sega CD, Sega 32X, and Sega Saturn from the Mercury framebuffer and stereo sample buffer."""
from pathlib import Path
import argparse,math,subprocess,tempfile,wave
import numpy as np
from machine import Machine,ROOT
GAMES=[('apex','.bin'),('relay','.bin'),('prism','.bin'),
       ('solaris','.iso'),('chrono','.iso'),
       ('spire','.32x'),('helios','.32x'),
       ('radiant','.iso'),('panzer','.iso'),('knockout','.iso'),('rivet','.iso')]
def steer(pos,target):return 8 if pos<target-2 else 4 if pos>target+2 else 0
def input_for(g,m,t):
 if g=='apex':
  target=139+50*math.sin(t/38)+39*math.sin(t/71)
  return steer(m.word(16),target)|(16 if t%150<104 else 0)
 if g=='relay':
  target=64+32*math.sin(t/77)
  return steer(m.word(16),target)|(32 if t%110<40 else 16 if t%48<35 else 0)|(64 if t%115==60 else 0)
 if g=='prism':
  offset=[2,19,27,7,17][(t//87)%5]
  return steer(m.word(16),m.word(176)-offset)|(16 if t%40==0 else 0)
 if g=='solaris':
  target=max(24,min(272,m.word(0x40)))
  return steer(m.word(16),target)|(1 if math.sin(t/29)>0.4 else 2 if math.sin(t/29)<-0.4 else 0)|(16 if t%12<8 else 0)
 if g=='chrono':
  target=148+82*math.sin(t/26)
  return steer(m.word(16),target)|(1 if math.cos(t/31)>0.3 else 2 if math.cos(t/31)<-0.3 else 0)|(16 if t%14<9 else 0)
 if g=='spire':
  gate_sx,mono_sx=m.word(0x40),m.word(0x48)
  target=max(24,min(268,gate_sx-12))
  if abs(mono_sx-target)<26:target=24 if mono_sx>160 else 260
  return steer(m.word(16),target)|(1 if math.sin(t/24)>0.5 else 2 if math.sin(t/24)<-0.5 else 0)|(16 if t%16<10 else 0)
 if g=='helios':
  enemy_x,orb_x=m.word(0x40),m.word(0x48)
  target=max(20,min(272,enemy_x))
  if abs(orb_x-target)<22:target=36 if orb_x>160 else 256
  return steer(m.word(16),target)|(16 if t%12<8 else 0)
 if g=='knockout':
  ox,op=m.word(0x40),m.word(0x48)
  tgt=(88 if ox>136 else 184) if op in (1,2) else ox
  return steer(m.word(16),tgt)|([16,64,32][(t//4)%3] if t%4<2 else 0)
 if g=='rivet':
  sx=(m.word(16)-m.word(0x4e))&0xffff
  ex,ey=m.word(0x40),m.word(0x42)
  if ex:return steer(sx,max(36,min(250,ex-64)))|16|(1 if ey and ey<150 else 0)
  return steer(sx,200)|16
 enemy_x,orb_x=m.word(0x40),m.word(0x48)
 target=max(20,min(268,enemy_x))
 if abs(orb_x-target)<24:target=28 if orb_x>150 else 260
 return steer(m.word(16),target)|(1 if math.sin(t/25)>0.4 else 2 if math.sin(t/25)<-0.4 else 0)|(16 if t%12<8 else 0)
def main():
 p=argparse.ArgumentParser();p.add_argument('output',type=Path);p.add_argument('--seconds',type=int,default=3);a=p.parse_args();output=a.output.resolve()
 with tempfile.TemporaryDirectory() as tmp:
  tmp=Path(tmp);raw=tmp/'picture.rgb';wav=tmp/'stereo.wav'
  with raw.open('wb') as v,wave.open(str(wav),'wb') as w:
   w.setparams((2,2,48000,0,'NONE','not compressed'))
   for g,ext in GAMES:
    m=Machine(ROOT/'roms'/(g+ext))
    while m.word(0)<1 or m.word(16)==0:m.step(0)
    for t in range(a.seconds*60):
     m.step(input_for(g,m,t))
     v.write(m.video[:,:,:3].tobytes())
     gain=min(1.0,(t+1)/5,(a.seconds*60-t)/5)*2.0
     w.writeframesraw(np.clip(m.audio*gain,-32768,32767).astype('<i2').tobytes())
  subprocess.run(['ffmpeg','-y','-v','error','-f','rawvideo','-pixel_format','rgb24','-video_size','320x224','-framerate','60','-i',str(raw),'-i',str(wav),'-vf','scale=960:672:flags=neighbor','-c:v','libx264','-preset','fast','-crf','16','-pix_fmt','yuv420p','-c:a','aac','-b:a','160k','-movflags','+faststart','-shortest',str(output)],check=True)
if __name__=='__main__':main()
