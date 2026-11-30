"""SDL2 desktop host. Supports .bin/.iso/.32x/.gg/.smd/.cue/.zip. Usage: python tools/play.py zips/game.zip."""
import argparse,ctypes as C,ctypes.util,time
import numpy as np
from machine import Machine
class AudioSpec(C.Structure):
 _fields_=[('freq',C.c_int),('format',C.c_uint16),('channels',C.c_uint8),('silence',C.c_uint8),('samples',C.c_uint16),('padding',C.c_uint16),('size',C.c_uint32),('callback',C.c_void_p),('userdata',C.c_void_p)]
def main():
 p=argparse.ArgumentParser();p.add_argument('rom');p.add_argument('--frames',type=int,default=0);p.add_argument('--mute',action='store_true');a=p.parse_args()
 m=Machine(a.rom);s=C.CDLL(ctypes.util.find_library('SDL2') or 'libSDL2-2.0.so.0')
 def f(name,res,params):
  fn=getattr(s,'SDL_'+name);fn.restype=res;fn.argtypes=params;return fn
 ptr=C.c_void_p;i=C.c_int;u=C.c_uint
 f('GetError',C.c_char_p,[])
 if f('Init',i,[u])(0x20|(0 if a.mute else 0x10)):raise RuntimeError(s.SDL_GetError().decode())
 win=f('CreateWindow',ptr,[C.c_char_p,i,i,i,i,u])(b'Mercury Drive',0x2fff0000,0x2fff0000,960,672,0x20)
 renderer=f('CreateRenderer',ptr,[ptr,i,u])(win,-1,0)
 texture=f('CreateTexture',ptr,[ptr,u,i,i,i])(renderer,0x16762004,1,320,224)
 if not win or not renderer or not texture:raise RuntimeError(s.SDL_GetError().decode())
 f('RenderSetLogicalSize',i,[ptr,i,i])(renderer,320,224)
 update=f('UpdateTexture',i,[ptr,ptr,ptr,i]);copy=f('RenderCopy',i,[ptr,ptr,ptr,ptr]);present=f('RenderPresent',None,[ptr])
 poll=f('PollEvent',i,[ptr]);getkeys=f('GetKeyboardState',C.POINTER(C.c_uint8),[ptr]);buf=C.create_string_buffer(64)
 device=0
 if not a.mute:
  want=AudioSpec(48000,0x8010,2,0,512,0,0,None,None)
  device=f('OpenAudioDevice',u,[C.c_char_p,i,C.POINTER(AudioSpec),ptr,i])(None,0,C.byref(want),None,0)
  if not device:raise RuntimeError(s.SDL_GetError().decode())
  f('PauseAudioDevice',None,[u,i])(device,0)
 queue=f('QueueAudio',i,[u,ptr,u]);n=0;run=True;start=time.monotonic();rect=(C.c_int*4)(0,0,160,144);size=(320,224)
 try:
  while run and (not a.frames or n<a.frames):
   while poll(buf):
    if C.c_uint.from_buffer(buf).value==0x100:run=False
   k=getkeys(None)
   if k[41]:break
   pad=sum((int(bool(k[sc]))<<b) for b,sc in enumerate([82,81,80,79,27,6,29,40,22,4,7,20,8,229]))   # arrows X C Z Enter, then S A D Q E right-Shift
   m.step(pad);update(texture,None,m.video.ctypes.data,320*4)
   small=int(m.debug[23])==160   # the Game Gear's 160x144 picture sits at the top left of the frame
   if size!=((160,144) if small else (320,224)):size=(160,144) if small else (320,224);s.SDL_RenderSetLogicalSize(renderer,*size)
   copy(renderer,texture,C.addressof(rect) if small else None,None);present(renderer)
   if device:
    pcm=m.audio.astype('<i2');queue(device,pcm.ctypes.data,pcm.nbytes)
   n+=1;time.sleep(max(0,start+n/60-time.monotonic()))
 finally:s.SDL_Quit()
if __name__=='__main__':main()
