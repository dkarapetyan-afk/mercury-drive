"""Native host for Mercury Drive. emu state and samples always come from the core."""
import ctypes as C
from pathlib import Path
import numpy as np
ROOT=Path(__file__).resolve().parents[1]
class Machine:
 def __init__(self,path,library=None):
  self.lib=C.CDLL(str(library or ROOT/'native'/'libmercurydrive.so'))
  lib=self.lib
  for fname,type_ in [('md_cart_ptr',C.c_uint8),('md_debug_ptr',C.c_uint32),('md_video_ptr',C.c_uint32),('md_audio_ptr',C.c_int32)]:
   getattr(lib,fname).restype=C.POINTER(type_)
  lib.md_step.argtypes=[C.c_int];lib.md_load.argtypes=[C.c_uint];lib.md_load.restype=C.c_int
  rom=Path(path).read_bytes()
  if not 512<=len(rom)<=4*1024*1024:raise ValueError('ROM length is outside cartridge bounds')
  C.memmove(lib.md_cart_ptr(),rom,len(rom))
  if not lib.md_load(len(rom)):raise ValueError('invalid ROM')
  self.debug=np.ctypeslib.as_array(lib.md_debug_ptr(),shape=(0x230000,))
  self.video=np.ctypeslib.as_array(lib.md_video_ptr(),shape=(224,320)).view(np.uint8).reshape(224,320,4)
  self.audio=np.ctypeslib.as_array(lib.md_audio_ptr(),shape=(800,2))
 def step(self,pad=0):
  self.lib.md_step(int(pad))
  if self.debug[19]:
   op=int(self.debug[19])-1;tag=op>>16
   cpus=('68000','Z80','Sub/Sound-68000','SH-2 Master','SH-2 Slave')
   cpu=cpus[tag] if tag<len(cpus) else f'CPU{tag}'
   addr=int(self.debug[20]);fmt=f'{addr:08x}' if tag>=3 else f'{addr:06x}'
   raise RuntimeError(f'Unsupported {cpu} instruction {op&65535:04x} at {fmt}')
 def word(self,offset):return (int(self.debug[0x100+offset])<<8)|int(self.debug[0x101+offset])
