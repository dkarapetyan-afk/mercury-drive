"""Assemble three original 68000 cartridges, including Sega headers and checksums."""
import math, os, struct, subprocess, sys
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
GAMES={'apex':('APEX CIRCUIT',[52,59,64,67,66,59,64,71,50,57,62,66,48,55,60,64]),'relay':('EMBER RELAY',[45,52,55,57,60,55,52,62,47,54,57,59,48,55,58,60]),'prism':('PRISM VAULT',[60,64,67,71,69,67,64,62,57,60,64,67,55,59,62,65])}
def note(midi):
 hz=440*2**((midi-69)/12);block=3
 fn=round(hz*288*2**20/(7670454*2**block))
 while fn>1450:fn=round(fn/2);block+=1
 while fn<550 and block>0:fn*=2;block-=1
 return [(block<<3)|(fn>>8),fn&255]
def main():
 subprocess.run([sys.executable,ROOT/'games'/'art.py'],check=True)
 for index,(game,(name,melody)) in enumerate(GAMES.items(),1):
  b=ROOT/'build'/'art'/game
  notes=[]
  for j,midi in enumerate(melody):
   p=round(3579545/(32*440*2**((midi+12-69)/12)))
   h=round(3579545/(32*440*2**((midi+7-69)/12)))
   notes.extend([*note(midi),*note(melody[(j//4)*4]-12),0xa0|(p&15),p>>4,0xc0|(h&15),h>>4])
  (b/'notes.bin').write_bytes(bytes(notes))
  sources=[(b/'tiles.inc').read_text(),(ROOT/'games'/'kernel.s').read_text(),(ROOT/'games'/(game+'.s')).read_text()]
  for lbl,filename in [('tile_data','tiles'),('palette_data','palette'),('plane_a','a'),('plane_b','b'),('window_map','hud'),('notes','notes')]+([('curves','scroll')] if game=='apex' else []):
   sources.append(f'.balign 2\n{lbl}: .incbin "{filename}.bin"\n'+('tile_end:\n' if lbl=='tile_data' else ''))
  if game=='apex':sources.append('wave: .byte '+','.join(str(round(52*math.sin(i*math.tau/128))&255) for i in range(128)))
  (b/'cart.s').write_text('\n'.join(sources)+'\n')
  pref=os.environ.get('M68K_PREFIX','m68k-linux-gnu-')
  def tool(t,*args):subprocess.run([pref+t,*args],cwd=b,check=True)
  tool('as','-m68000','-o','cart.o','cart.s');tool('ld','-Ttext=0','-e','0','-o','cart.elf','cart.o')
  tool('objcopy','-O','binary','cart.elf','cart.raw')
  rom=bytearray((b/'cart.raw').read_bytes())
  while len(rom)%512:rom.append(0xff)
  def field(i,n,t):rom[i:i+n]=t.encode('ascii').ljust(n,b' ')
  field(0x100,16,'SEGA MEGA DRIVE');field(0x110,16,'(C)ORIG 2026.NOV')
  field(0x120,48,name);field(0x150,48,name);field(0x180,14,'GM MD-000%d-00'%index);field(0x190,16,'J')
  struct.pack_into('>IIII',rom,0x1a0,0,len(rom)-1,0xff0000,0xffffff)
  field(0x1f0,16,'JUE');chk=sum(x[0] for x in struct.iter_unpack('>H',rom[0x200:]))&65535
  struct.pack_into('>H',rom,0x18e,chk)
  (ROOT/'roms'/(game+'.bin')).write_bytes(rom)
  print(f'{name}: {len(rom):,} bytes, checksum {chk:04x}')
if __name__=='__main__':main()
