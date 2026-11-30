"""Assemble the bundled titles: Genesis cartridges, Sega CD, Saturn, PlayStation and Neo Geo CD discs, Sega 32X,
Game Gear, Game Boy Advance and Super NES cartridges. With title names as arguments only those are built."""
import math, os, shutil, struct, subprocess, sys
from pathlib import Path

ROOT=Path(__file__).resolve().parents[1]
GAMES={'apex':('APEX CIRCUIT',[52,59,64,67,66,59,64,71,50,57,62,66,48,55,60,64]),'relay':('EMBER RELAY',[45,52,55,57,60,55,52,62,47,54,57,59,48,55,58,60]),'prism':('PRISM VAULT',[60,64,67,71,69,67,64,62,57,60,64,67,55,59,62,65])}
CD_GAMES={'solaris':('SOLARIS TRENCH',[48,55,60,63,67,63,60,55,46,53,58,62,44,51,55,58]),'chrono':('CHRONO RIFT',[50,57,62,65,69,65,62,57,48,55,60,64,45,52,57,60])}
X32_GAMES={'spire':('VIRTUA SPIRE',[45,57,60,64,69,64,60,57,43,55,59,62,48,60,64,67]),'helios':('HELIOS 32K',[52,59,64,68,71,68,64,59,50,57,62,66,48,55,60,64])}
SAT_GAMES={'radiant':'RADIANT WING','panzer':'PANZER ORBIT','knockout':'KNOCKOUT CIRCUIT','rivet':'RIVET STORM'}
GBA_GAMES={'gyro':'GYRO ATOLL'}
SNES_GAMES={'mesa':'MESA GLIDE'}
GG_GAMES={'kelp':'KELP DRIFT'}
PS1_GAMES={'halo':'VERTEX HALO'}
NGCD_GAMES={'lantern':'LANTERN TIDE'}

def note(midi):
 hz=440*2**((midi-69)/12);block=3
 fn=round(hz*288*2**20/(7670454*2**block))
 while fn>1450:fn=round(fn/2);block+=1
 while fn<550 and block>0:fn*=2;block-=1
 return [(block<<3)|(fn>>8),fn&255]

def write_notes(b,melody):
 notes=[]
 for j,midi in enumerate(melody):
  p=round(3579545/(32*440*2**((midi+12-69)/12)))
  h=round(3579545/(32*440*2**((midi+7-69)/12)))
  notes.extend([*note(midi),*note(melody[(j//4)*4]-12),0xa0|(p&15),p>>4,0xc0|(h&15),h>>4])
 (b/'notes.bin').write_bytes(bytes(notes))

def m68k_assemble(b,src_name,out_name):
 pref=os.environ.get('M68K_PREFIX','m68k-linux-gnu-')
 def tool(t,*args):subprocess.run([pref+t,*args],cwd=b,check=True)
 tool('as','-m68000','-o',out_name+'.o',src_name)
 tool('ld','-Ttext=0','-e','0','-o',out_name+'.elf',out_name+'.o')
 tool('objcopy','-O','binary',out_name+'.elf',out_name+'.raw')
 return (b/(out_name+'.raw')).read_bytes()

def sh2_assemble(b,src_name,out_name,text_base='0x06000000',entry='0x06000200'):
 pref=os.environ.get('SH_PREFIX','sh4-linux-gnu-')
 def tool(t,*args):subprocess.run([pref+t,*args],cwd=b,check=True)
 tool('as','--isa=sh2','-big','-o',out_name+'.o',src_name)
 tool('ld','-EB','-Ttext='+text_base,'-e',entry,'-o',out_name+'.elf',out_name+'.o')
 tool('objcopy','-O','binary',out_name+'.elf',out_name+'.bin')
 data=bytearray((b/(out_name+'.bin')).read_bytes())
 while len(data)%4:data.append(0)
 (b/(out_name+'.bin')).write_bytes(data)
 return bytes(data)

def arm_assemble(b,src_name,out_name):
 pref=os.environ.get('ARM_PREFIX','arm-none-eabi-')
 def tool(t,*args):subprocess.run([pref+t,*args],cwd=b,check=True)
 tool('as','-mcpu=arm7tdmi','-o',out_name+'.o',src_name)
 tool('ld','-Ttext=0x08000000','-e','_start','-o',out_name+'.elf',out_name+'.o')
 tool('objcopy','-O','binary',out_name+'.elf',out_name+'.raw')
 return (b/(out_name+'.raw')).read_bytes()

def build_gba_rom(game,name):
 b=ROOT/'build'/'art'/game
 shutil.copy(ROOT/'games'/(game+'_arm.s'),b/(game+'_arm.s'))
 rom=bytearray(arm_assemble(b,game+'_arm.s','cart'))
 assert rom[0xa0:0xa0+len(name)]==name.encode('ascii'),name
 rom[0xbd]=(-(sum(rom[0xa0:0xbd])+0x19))&0xff                    # the header's checksum
 while len(rom)%1024:rom.append(0xff)
 (ROOT/'roms'/(game+'.gba')).write_bytes(rom)
 print(f'{name} (Game Boy Advance): {len(rom):,} bytes')

def z80_assemble(b,src_name,out_name):
 pref=os.environ.get('Z80_PREFIX','z80-unknown-coff-')
 def tool(t,*args):subprocess.run([pref+t,*args],cwd=b,check=True)
 tool('as','-o',out_name+'.o',src_name)
 tool('ld','-Ttext=0','-o',out_name+'.out',out_name+'.o')
 tool('objcopy','-O','binary',out_name+'.out',out_name+'.raw')
 return (b/(out_name+'.raw')).read_bytes()

def build_gg_rom(game,name):
 """A 32 KB Game Gear cartridge: the program, then the header at $7FF0 that names the machine."""
 b=ROOT/'build'/'art'/game
 shutil.copy(ROOT/'games'/(game+'_z80.s'),b/(game+'_z80.s'))
 rom=bytearray(z80_assemble(b,game+'_z80.s','cart'));assert len(rom)<=0x7ff0,(game,len(rom))
 rom=rom.ljust(0x8000,b'\xff');rom[0x7ff0:0x7ffa]=b'TMR SEGA  ';rom[0x7ffc:0x8000]=bytes([0x01,0x00,0x00,0x7c])     # Game Gear, international, 32 KB
 struct.pack_into('<H',rom,0x7ffa,sum(rom[:0x7ff0])&0xffff)
 (ROOT/'roms'/(game+'.gg')).write_bytes(rom)
 print(f'{name} (Game Gear): {len(rom):,} bytes')

LOROM_CFG="""MEMORY { ROM0: start=$8000, size=$8000, fill=yes, fillval=$ff; ROM1: start=$18000, size=$8000, fill=yes, fillval=$ff; }
SEGMENTS { CODE: load=ROM0, start=$8000; HEADER: load=ROM0, start=$FFC0; VECTORS: load=ROM0, start=$FFE0; BANK1: load=ROM1, start=$18000; }
"""
def build_snes_rom(game,name):
 """A 64 KB LoROM cartridge: ca65 and ld65 (the cc65 package), then the header's checksum and its complement."""
 b=ROOT/'build'/'art'/game
 shutil.copy(ROOT/'games'/(game+'_65816.s'),b/(game+'_65816.s'));(b/'lorom.cfg').write_text(LOROM_CFG)
 subprocess.run([os.environ.get('CA65','ca65'),'--cpu','65816','-o','cart.o',game+'_65816.s'],cwd=b,check=True)
 subprocess.run([os.environ.get('LD65','ld65'),'-C','lorom.cfg','-o','cart.sfc','cart.o'],cwd=b,check=True)
 rom=bytearray((b/'cart.sfc').read_bytes());assert len(rom)==0x10000 and rom[0x7fc0:0x7fc0+len(name)]==name.encode('ascii'),(len(rom),name)
 rom[0x7fdc:0x7fe0]=b'\xff\xff\0\0';chk=sum(rom)&0xffff;struct.pack_into('<HH',rom,0x7fdc,chk^0xffff,chk)
 (ROOT/'roms'/(game+'.sfc')).write_bytes(rom)
 print(f'{name} (Super NES): {len(rom):,} bytes, checksum {chk:04x}')

def both_endian16(v):return struct.pack('<H',v)+struct.pack('>H',v)
def both_endian32(v):return struct.pack('<I',v)+struct.pack('>I',v)

def iso_dir_entry(name,lba,size,flags=0):
 nb=name.encode('ascii')
 rec=bytearray(33+len(nb)+(1 if len(nb)%2==0 else 0))
 rec[0]=len(rec)
 rec[2:10]=both_endian32(lba)
 rec[10:18]=both_endian32(size)
 rec[18:25]=bytes([126,11,27,19,0,0,0])
 rec[25]=flags
 rec[28:32]=both_endian16(1)
 rec[32]=len(nb)
 rec[33:33+len(nb)]=nb
 return bytes(rec)

def build_cd_iso(index,game,name,melody):
 b=ROOT/'build'/'art'/game
 write_notes(b,melody)
 sources=[(b/'tiles.inc').read_text(),(ROOT/'games'/'cd_main.s').read_text(),(ROOT/'games'/(game+'.s')).read_text()]
 for lbl,fn in [('tile_data','tiles'),('palette_data','palette'),('plane_b','b'),('window_map','hud'),('notes','notes')]:
  sources.append(f'.balign 2\n{lbl}: .incbin "{fn}.bin"\n'+('tile_end:\n' if lbl=='tile_data' else ''))
 (b/'main.s').write_text('\n'.join(sources)+'\n')
 main_bin=m68k_assemble(b,'main.s','main')
 assert len(main_bin)<=15*2048,(game,len(main_bin))

 shutil.copy(ROOT/'games'/'cd_sub.s',b/'cd_sub.s')
 sp_bin=m68k_assemble(b,'cd_sub.s','sp')

 stamps_bin=(b/'stamps.bin').read_bytes()
 pcm_bin=(b/'pcm.bin').read_bytes()

 sp_lba=20
 sp_sectors=(len(sp_bin)+2047)//2048
 stamps_lba=sp_lba+sp_sectors
 stamps_sectors=(len(stamps_bin)+2047)//2048
 pcm_lba=stamps_lba+stamps_sectors
 pcm_sectors=(len(pcm_bin)+2047)//2048
 total_sectors=pcm_lba+pcm_sectors

 iso=bytearray(total_sectors*2048)
 # Sector 0: SEGADISCSYSTEM + Main/Sub boot offsets + SEGA MEGA-CD header
 iso[0:16]=b'SEGADISCSYSTEM  '
 iso[0x10:0x20]=name.encode('ascii').ljust(16,b' ')[:16]
 struct.pack_into('>II',iso,0x30,0x0800,len(main_bin))
 struct.pack_into('>II',iso,0x40,sp_lba*2048,len(sp_bin))
 def field(i,n,t):iso[i:i+n]=t.encode('ascii').ljust(n,b' ')
 field(0x100,16,'SEGA MEGA-CD');field(0x110,16,'(C)ORIG 2026.NOV')
 field(0x120,48,name);field(0x150,48,name);field(0x180,14,'GM CD-000%d-00'%index);field(0x190,16,'CD')
 field(0x1f0,16,'JUE')
 iso[0x800:0x800+len(main_bin)]=main_bin

 # Sector 18: ISO9660 Root Directory
 root_dir=bytearray()
 root_dir.extend(iso_dir_entry('\x00',18,2048,2))
 root_dir.extend(iso_dir_entry('\x01',18,2048,2))
 root_dir.extend(iso_dir_entry('SP.BIN;1',sp_lba,len(sp_bin)))
 root_dir.extend(iso_dir_entry('STAMPS.BIN;1',stamps_lba,len(stamps_bin)))
 root_dir.extend(iso_dir_entry('PCM.BIN;1',pcm_lba,len(pcm_bin)))
 iso[18*2048:18*2048+len(root_dir)]=root_dir

 # Sector 16: ISO9660 Primary Volume Descriptor
 pvd=bytearray(2048)
 pvd[0:7]=b'\x01CD001\x01'
 pvd[8:40]=b'SEGACD'.ljust(32,b' ')
 pvd[40:72]=name.encode('ascii').ljust(32,b' ')[:32]
 pvd[80:88]=both_endian32(total_sectors)
 pvd[120:124]=both_endian16(1)
 pvd[124:128]=both_endian16(1)
 pvd[128:132]=both_endian16(2048)
 pvd[132:140]=both_endian32(10)
 pvd[156:190]=iso_dir_entry('\x00',18,2048,2)
 iso[16*2048:17*2048]=pvd
 # Sector 17: Volume Descriptor Set Terminator
 iso[17*2048:17*2048+7]=b'\xffCD001\x01'

 iso[sp_lba*2048:sp_lba*2048+len(sp_bin)]=sp_bin
 iso[stamps_lba*2048:stamps_lba*2048+len(stamps_bin)]=stamps_bin
 iso[pcm_lba*2048:pcm_lba*2048+len(pcm_bin)]=pcm_bin
 (ROOT/'roms'/(game+'.iso')).write_bytes(iso)
 print(f'{name} (CD): {len(iso):,} bytes ({total_sectors} sectors)')

def build_32x_rom(index,game,name,melody):
 b=ROOT/'build'/'art'/game
 write_notes(b,melody)
 shutil.copy(ROOT/'games'/(game+'_sh2.s'),b/(game+'_sh2.s'))
 sh2_assemble(b,game+'_sh2.s','sh2')

 sources=[(b/'tiles.inc').read_text(),(ROOT/'games'/'x32_68k.s').read_text()]
 for lbl,fn in [('tile_data','tiles'),('palette_data','palette'),('plane_b','b'),('window_map','hud'),('notes','notes')]:
  sources.append(f'.balign 2\n{lbl}: .incbin "{fn}.bin"\n'+('tile_end:\n' if lbl=='tile_data' else ''))
 sources.append('.balign 4\nsh2_payload_rom: .incbin "sh2.bin"\n.balign 4\nsh2_payload_end:\n')
 (b/'cart32x.s').write_text('\n'.join(sources)+'\n')
 rom=bytearray(m68k_assemble(b,'cart32x.s','cart32x'))
 while len(rom)%512:rom.append(0xff)
 def field(i,n,t):rom[i:i+n]=t.encode('ascii').ljust(n,b' ')
 field(0x100,16,'SEGA 32X');field(0x110,16,'(C)ORIG 2026.NOV')
 field(0x120,48,name);field(0x150,48,name);field(0x180,14,'GM 32-000%d-00'%index);field(0x190,16,'J')
 struct.pack_into('>IIII',rom,0x1a0,0,len(rom)-1,0xff0000,0xffffff)
 field(0x1f0,16,'JUE');chk=sum(x[0] for x in struct.iter_unpack('>H',rom[0x200:]))&65535
 struct.pack_into('>H',rom,0x18e,chk)
 (ROOT/'roms'/(game+'.32x')).write_bytes(rom)
 print(f'{name} (32X): {len(rom):,} bytes, checksum {chk:04x}')

def build_saturn_iso(index,game,name):
 b=ROOT/'build'/'art'/game
 (b/(game+'_sh2.s')).write_text((b/'tiles.inc').read_text()+'\n'+(ROOT/'games'/(game+'_sh2.s')).read_text())
 # A title may bring its own sound driver; the others share the common one.
 snd_src=ROOT/'games'/(game+'_snd68k.s')
 shutil.copy(snd_src if snd_src.exists() else ROOT/'games'/'sat_snd68k.s',b/'sat_snd68k.s')
 main_bin=sh2_assemble(b,game+'_sh2.s','main','0x06004000','0x06004000')
 snd_bin=m68k_assemble(b,'sat_snd68k.s','snd68k')
 pcm_bin=(b/'pcm16.bin').read_bytes()
 assets_bin=(b/'assets.bin').read_bytes()

 main_lba=20
 main_sectors=(len(main_bin)+2047)//2048
 snd_lba=main_lba+main_sectors
 snd_sectors=(len(snd_bin)+2047)//2048
 pcm_lba=snd_lba+snd_sectors
 pcm_sectors=(len(pcm_bin)+2047)//2048
 assets_lba=pcm_lba+pcm_sectors
 assets_sectors=(len(assets_bin)+2047)//2048
 total_sectors=assets_lba+assets_sectors

 iso=bytearray(total_sectors*2048)
 def field(i,n,t):iso[i:i+n]=t.encode('ascii').ljust(n,b' ')[:n]
 field(0x00,16,'SEGA SEGASATURN')
 field(0x10,16,'(C)ORIG 2026.NOV')
 field(0x20,16,'GM ST-000%d-00'%index)
 field(0x30,16,'V1.00020261128CD')
 field(0x40,16,'JUE')
 field(0x50,16,'JUE')
 field(0x60,112,name)
 struct.pack_into('>II',iso,0xe0,0,len(main_bin))
 struct.pack_into('>I',iso,0xf0,0x06004000)

 root_dir=bytearray()
 root_dir.extend(iso_dir_entry('\x00',18,2048,2))
 root_dir.extend(iso_dir_entry('\x01',18,2048,2))
 root_dir.extend(iso_dir_entry('0MAIN.BIN;1',main_lba,len(main_bin)))
 root_dir.extend(iso_dir_entry('SND68K.BIN;1',snd_lba,len(snd_bin)))
 root_dir.extend(iso_dir_entry('PCM16.BIN;1',pcm_lba,len(pcm_bin)))
 root_dir.extend(iso_dir_entry('ASSETS.BIN;1',assets_lba,len(assets_bin)))
 iso[18*2048:18*2048+len(root_dir)]=root_dir

 pvd=bytearray(2048)
 pvd[0:7]=b'\x01CD001\x01'
 pvd[8:40]=b'SEGA SEGASATURN'.ljust(32,b' ')
 pvd[40:72]=name.encode('ascii').ljust(32,b' ')[:32]
 pvd[80:88]=both_endian32(total_sectors)
 pvd[120:124]=both_endian16(1)
 pvd[124:128]=both_endian16(1)
 pvd[128:132]=both_endian16(2048)
 pvd[132:140]=both_endian32(10)
 pvd[156:190]=iso_dir_entry('\x00',18,2048,2)
 iso[16*2048:17*2048]=pvd
 iso[17*2048:17*2048+7]=b'\xffCD001\x01'

 iso[main_lba*2048:main_lba*2048+len(main_bin)]=main_bin
 iso[snd_lba*2048:snd_lba*2048+len(snd_bin)]=snd_bin
 iso[pcm_lba*2048:pcm_lba*2048+len(pcm_bin)]=pcm_bin
 iso[assets_lba*2048:assets_lba*2048+len(assets_bin)]=assets_bin
 (ROOT/'roms'/(game+'.iso')).write_bytes(iso)
 print(f'{name} (Saturn): {len(iso):,} bytes ({total_sectors} sectors)')

def mips_assemble(b,src_name,out_name,base):
 pref=os.environ.get('MIPS_PREFIX','mipsel-linux-gnu-')
 def tool(t,*args):subprocess.run([pref+t,*args],cwd=b,check=True)
 tool('as','-EL','-march=r3000','-mabi=32','-non_shared','-o',out_name+'.o',src_name)
 tool('ld','-EL','-Ttext=0x%x'%base,'-e','_start','-o',out_name+'.elf',out_name+'.o')
 tool('objcopy','-O','binary','-j','.text',out_name+'.elf',out_name+'.raw')
 return (b/(out_name+'.raw')).read_bytes()

def plain_iso(volume,system,files):
 """A small ISO9660 image of 2048-byte sectors: descriptors at 16 and 17, the root directory at 18, the files from 20."""
 root=bytearray(iso_dir_entry('\x00',18,2048,2)+iso_dir_entry('\x01',18,2048,2));lba=20;body=bytearray()
 for fname,data in files:
  root+=iso_dir_entry(fname+';1',lba,len(data));n=(len(data)+2047)//2048;body+=data.ljust(n*2048,b'\0');lba+=n
 assert len(root)<=2048
 pvd=bytearray(2048);pvd[0:7]=b'\x01CD001\x01';pvd[8:40]=system.encode('ascii').ljust(32,b' ');pvd[40:72]=volume.encode('ascii').ljust(32,b' ')[:32]
 pvd[80:88]=both_endian32(lba);pvd[120:124]=both_endian16(1);pvd[124:128]=both_endian16(1);pvd[128:132]=both_endian16(2048)
 pvd[132:140]=both_endian32(10);pvd[156:190]=iso_dir_entry('\x00',18,2048,2)
 return bytes(16*2048)+bytes(pvd)+b'\xffCD001\x01'.ljust(2048,b'\0')+bytes(root).ljust(2048,b'\0')+bytes(2048)+bytes(body)

def build_ps1_iso(game,name):
 """A PlayStation disc: SYSTEM.CNF names the program, which is a PS-X EXE loaded at $80010000."""
 b=ROOT/'build'/'art'/game;base=0x80010000
 shutil.copy(ROOT/'games'/(game+'_mips.s'),b/(game+'_mips.s'))
 code=mips_assemble(b,game+'_mips.s','main',base);size=(len(code)+2047)&~2047
 exe=bytearray(2048);exe[0:8]=b'PS-X EXE';struct.pack_into('<I',exe,0x10,base);struct.pack_into('<I',exe,0x18,base);struct.pack_into('<I',exe,0x1c,size);struct.pack_into('<I',exe,0x30,0x801ffff0)
 boot=game.upper()+'.EXE'
 cnf=('BOOT = cdrom:\\%s;1\r\nTCB = 4\r\nEVENT = 10\r\nSTACK = 801ffff0\r\n'%boot).encode('ascii')
 iso=plain_iso(name,'PLAYSTATION',[('SYSTEM.CNF',cnf),(boot,bytes(exe)+code.ljust(size,b'\0'))])
 (ROOT/'roms'/(game+'.iso')).write_bytes(iso)
 print(f'{name} (PlayStation): {len(iso):,} bytes, program {len(code):,}')

def build_ngcd_iso(game,name):
 """A Neo Geo CD disc: IPL.TXT lists the files and where they go (text tiles, sprite tiles, the 68000
 program, the Z80 program); the machine's start-up loads them and calls the program."""
 b=ROOT/'build'/'art'/game
 (b/'main.s').write_text((b/'tiles.inc').read_text()+(ROOT/'games'/(game+'.s')).read_text())
 prg=m68k_assemble(b,'main.s','main')
 shutil.copy(ROOT/'games'/(game+'_z80.s'),b/(game+'_z80.s'));z80=z80_assemble(b,game+'_z80.s','snd')
 stem=game.upper()[:8]
 ipl=''.join('%s.%s,0,0\r\n'%(stem,ext) for ext in ('FIX','SPR','PRG','Z80')).encode('ascii')+b'\x1a'
 iso=plain_iso(name,'',[('IPL.TXT',ipl),(stem+'.FIX',(b/'fix.bin').read_bytes()),(stem+'.SPR',(b/'spr.bin').read_bytes()),(stem+'.PRG',prg+bytes(len(prg)&1)),(stem+'.Z80',z80)])
 (ROOT/'roms'/(game+'.iso')).write_bytes(iso)
 print(f'{name} (Neo Geo CD): {len(iso):,} bytes, program {len(prg):,}, Z80 {len(z80):,}')

def main():
 only=set(sys.argv[1:]);want=lambda g:not only or g in only
 later=set(GBA_GAMES)|set(SNES_GAMES)|set(GG_GAMES)|set(PS1_GAMES)|set(NGCD_GAMES)
 unknown=only-later-set(GAMES)-set(CD_GAMES)-set(X32_GAMES)-set(SAT_GAMES)
 if unknown:sys.exit('no such title: '+', '.join(sorted(unknown)))
 if not only or only-later:subprocess.run([sys.executable,ROOT/'games'/'art.py'],check=True)     # the Sega titles' art, all of it
 if not only or only&later:subprocess.run([sys.executable,ROOT/'games'/'art_more.py',*sorted(only&later)],check=True)
 for game,name in GBA_GAMES.items():
  if want(game):build_gba_rom(game,name)
 for game,name in SNES_GAMES.items():
  if want(game):build_snes_rom(game,name)
 for game,name in GG_GAMES.items():
  if want(game):build_gg_rom(game,name)
 for game,name in PS1_GAMES.items():
  if want(game):build_ps1_iso(game,name)
 for game,name in NGCD_GAMES.items():
  if want(game):build_ngcd_iso(game,name)
 for index,(game,(name,melody)) in enumerate(GAMES.items(),1):
  if not want(game):continue
  b=ROOT/'build'/'art'/game
  write_notes(b,melody)
  sources=[(b/'tiles.inc').read_text(),(ROOT/'games'/'kernel.s').read_text(),(ROOT/'games'/(game+'.s')).read_text()]
  for lbl,filename in [('tile_data','tiles'),('palette_data','palette'),('plane_a','a'),('plane_b','b'),('window_map','hud'),('notes','notes')]+([('curves','scroll')] if game=='apex' else []):
   sources.append(f'.balign 2\n{lbl}: .incbin "{filename}.bin"\n'+('tile_end:\n' if lbl=='tile_data' else ''))
  if game=='apex':sources.append('wave: .byte '+','.join(str(round(52*math.sin(i*math.tau/128))&255) for i in range(128)))
  (b/'cart.s').write_text('\n'.join(sources)+'\n')
  rom=bytearray(m68k_assemble(b,'cart.s','cart'))
  while len(rom)%512:rom.append(0xff)
  def field(i,n,t):rom[i:i+n]=t.encode('ascii').ljust(n,b' ')
  field(0x100,16,'SEGA MEGA DRIVE');field(0x110,16,'(C)ORIG 2026.NOV')
  field(0x120,48,name);field(0x150,48,name);field(0x180,14,'GM MD-000%d-00'%index);field(0x190,16,'J')
  struct.pack_into('>IIII',rom,0x1a0,0,len(rom)-1,0xff0000,0xffffff)
  field(0x1f0,16,'JUE');chk=sum(x[0] for x in struct.iter_unpack('>H',rom[0x200:]))&65535
  struct.pack_into('>H',rom,0x18e,chk)
  (ROOT/'roms'/(game+'.bin')).write_bytes(rom)
  print(f'{name}: {len(rom):,} bytes, checksum {chk:04x}')
 for index,(game,(name,melody)) in enumerate(CD_GAMES.items(),1):
  if want(game):build_cd_iso(index,game,name,melody)
 for index,(game,(name,melody)) in enumerate(X32_GAMES.items(),1):
  if want(game):build_32x_rom(index,game,name,melody)
 for index,(game,name) in enumerate(SAT_GAMES.items(),1):
  if want(game):build_saturn_iso(index,game,name)

if __name__=='__main__':main()
