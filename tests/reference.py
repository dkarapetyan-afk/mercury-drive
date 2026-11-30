"""Small libretro test host. Supply an independent Genesis Plus GX shared object."""
import ctypes as C,os
from pathlib import Path
import numpy as np
F=C.CFUNCTYPE
P=C.c_void_p
U=C.c_uint
Z=C.c_size_t
class Game(C.Structure):_fields_=[('path',C.c_char_p),('data',P),('size',Z),('meta',C.c_char_p)]
class Variable(C.Structure):_fields_=[('key',C.c_char_p),('value',C.c_char_p)]
class MemDesc(C.Structure):_fields_=[('flags',C.c_uint64),('ptr',P),('offset',Z),('start',Z),('select',Z),('disconnect',Z),('len',Z),('addrspace',C.c_char_p)]
class MemMap(C.Structure):_fields_=[('descriptors',C.POINTER(MemDesc)),('num',U)]
class Reference:
 def __init__(self,lib,rom):
  self.lib=lib=C.CDLL(str(Path(lib).resolve()));self.pad=0;self.format=0;self.pic=None;self.sound=None
  self.maps=[];self.callbacks=[];self.dirs=str(Path(os.environ.get('TMPDIR') or Path(__file__).resolve().parents[1]/'.local'/'tmp')).encode();self.vars={}     # only handed to the core as its system and save folder
  def install(name,typ,fn):
   callback=typ(fn);self.callbacks.append(callback);reg=getattr(lib,'retro_set_'+name);reg.argtypes=[typ];reg(callback)
  def env(cmd,ptr):
   base=cmd&0xffff
   if base in (9,31):C.cast(ptr,C.POINTER(C.c_char_p))[0]=self.dirs;return True
   if base==10:self.format=C.cast(ptr,C.POINTER(C.c_int))[0];return True
   if base==16:
    a=C.cast(ptr,C.POINTER(Variable));i=0
    while a[i].key:
     val=a[i].value or b'';self.vars[a[i].key]=val.partition(b';')[2].strip().split(b'|')[0];i+=1
    return True
   if base==15:
    v=C.cast(ptr,C.POINTER(Variable)).contents
    if v.key in self.vars:v.value=self.vars[v.key];return True
   if base==17:C.cast(ptr,C.POINTER(C.c_bool))[0]=False;return True
   if base==3:C.cast(ptr,C.POINTER(C.c_bool))[0]=True;return True
   if base==47:C.cast(ptr,C.POINTER(C.c_int))[0]=3;return True
   if base==36:      # the core's own memory regions, kept as (start address, length, pointer)
    mm=C.cast(ptr,C.POINTER(MemMap)).contents;self.maps=[(mm.descriptors[i].start,mm.descriptors[i].len,(mm.descriptors[i].ptr or 0)+mm.descriptors[i].offset) for i in range(mm.num) if mm.descriptors[i].ptr];return True
   return False
  def video(ptr,w,h,pitch):
   if not ptr:return
   typ=np.uint32 if self.format==1 else np.uint16
   arr=np.frombuffer(C.string_at(ptr,h*pitch),dtype=typ).reshape(h,-1)[:,:w].astype(np.uint32)
   if self.format==1:rgb=[(arr>>k)&255 for k in (16,8,0)]
   elif self.format==2:rgb=[((arr>>11)&31)*255//31,((arr>>5)&63)*255//63,(arr&31)*255//31]
   else:rgb=[((arr>>k)&31)*255//31 for k in (10,5,0)]
   self.pic=np.stack(rgb,axis=2).astype(np.uint8)
  def batch(ptr,n):
   self.sound=np.ctypeslib.as_array(ptr,shape=(n*2,)).reshape(n,2).copy();return n
  def state(port,device,index,key):
   bits={4:0,5:1,6:2,7:3,0:4,8:5,1:6,3:7}
   return int(port==0 and key in bits and (self.pad>>bits[key])&1)
  install('environment',F(C.c_bool,U,P),env);install('video_refresh',F(None,P,U,U,Z),video)
  install('audio_sample',F(None,C.c_int16,C.c_int16),lambda l,r:None)
  install('audio_sample_batch',F(Z,C.POINTER(C.c_int16),Z),batch)
  install('input_poll',F(None),lambda:None);install('input_state',F(C.c_int16,U,U,U,U),state)
  lib.retro_init();lib.retro_set_controller_port_device(0,1)
  path=Path(rom).resolve();data=path.read_bytes();self.buf=C.create_string_buffer(data);self.filename=str(path).encode()
  self.game=Game(self.filename,C.cast(self.buf,P),len(data),None)
  lib.retro_load_game.argtypes=[C.POINTER(Game)];lib.retro_load_game.restype=C.c_bool
  if not lib.retro_load_game(C.byref(self.game)):raise ValueError('reference could not load cartridge')
  lib.retro_get_memory_data.argtypes=[U];lib.retro_get_memory_data.restype=P
  self.memory=lib.retro_get_memory_data(2)
 def word(self,off):return C.c_uint16.from_address(self.memory+off).value
 def step(self,pad=0):self.pad=pad;self.lib.retro_run()
 def close(self):self.lib.retro_unload_game();self.lib.retro_deinit()
