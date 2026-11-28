"""Record gameplay from the Mercury framebuffer and stereo sample buffer."""
from pathlib import Path
import argparse,math,subprocess,tempfile,wave
from PIL import Image
import numpy as np
from machine import Machine,ROOT
def steer(pos,target):return 8 if pos<target-2 else 4 if pos>target+2 else 0
def main():
 p=argparse.ArgumentParser();p.add_argument('output',type=Path);p.add_argument('--seconds',type=int,default=8);a=p.parse_args();output=a.output.resolve()
 with tempfile.TemporaryDirectory() as tmp:
  tmp=Path(tmp);raw=tmp/'picture.rgb';wav=tmp/'stereo.wav'
  with raw.open('wb') as v,wave.open(str(wav),'wb') as w:
   w.setparams((2,2,48000,0,'NONE','not compressed'))
   for g in ('apex','relay','prism'):
    m=Machine(ROOT/'roms'/(g+'.bin'))
    while m.word(0)<1:m.step(0)
    for t in range(a.seconds*60):
     if g=='apex':
      target=139+50*math.sin(t/38)+39*math.sin(t/71)
      pad=steer(m.word(16),target)|(16 if t%150<104 else 0)
     elif g=='relay':
      target=64+32*math.sin(t/77);pad=steer(m.word(16),target)|(32 if t%110<40 else 16 if t%48<35 else 0)|(64 if t%115==60 else 0)
     else:
      offset=[2,19,27,7,17][(t//87)%5];pad=steer(m.word(16),m.word(176)-offset)|(16 if t%40==0 else 0)
     m.step(pad)
     v.write(m.video[:,:,:3].tobytes())
     gain=min(1.0,(t+1)/5,(a.seconds*60-t)/5)*2.0
     w.writeframesraw(np.clip(m.audio*gain,-32768,32767).astype('<i2').tobytes())
  subprocess.run(['ffmpeg','-y','-v','error','-f','rawvideo','-pixel_format','rgb24','-video_size','320x224','-framerate','60','-i',str(raw),'-i',str(wav),'-vf','scale=960:672:flags=neighbor','-c:v','libx264','-preset','fast','-crf','16','-pix_fmt','yuv420p','-c:a','aac','-b:a','160k','-movflags','+faststart','-shortest',str(output)],check=True)
if __name__=='__main__':main()
