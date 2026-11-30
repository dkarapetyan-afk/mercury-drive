"""Original pixel art, tables and sound data for the demonstration programs of the machines that came
after the Sega ones: Game Boy Advance, Super NES, Game Gear, PlayStation and Neo Geo. Everything is
drawn here from arithmetic; nothing is taken from another program. One folder a title under build/art."""
from pathlib import Path
import math, random, struct
import numpy as np
from PIL import Image, ImageDraw
from art import FONT
OUT=Path(__file__).resolve().parents[1]/'build'/'art'
BAYER=np.array([[0,8,2,10],[12,4,14,6],[3,11,1,9],[15,7,13,5]])/16.0

def glyph(ch):
 """An 8x8 picture of a character from the shared 5x7 font: 1 where the letter is."""
 g=np.zeros((8,8),np.uint8)
 for j,v in enumerate(bytes.fromhex(FONT.get(ch,'00000000000000'))):
  for i in range(5):
   if v&(16>>i):g[j,i+1]=1
 return g
CHARS=[chr(c) for c in range(32,96)]                     # the 64 characters a text layer can show: tile = code - 32
def font_tiles(ink=1,shadow=0):
 """64 tiles of 8x8 colour numbers; `shadow`, when not 0, is put under and right of every stroke."""
 out=[]
 for ch in CHARS:
  g=glyph(ch);t=np.zeros((8,8),np.uint8)
  if shadow:t[1:,1:][g[:-1,:-1]==1]=shadow
  t[g==1]=ink;out.append(t)
 return out

def terrain(height,cols,rows,bands,limit=256,levels=8):
 """A wrapping landscape as a tile map. `height(u,v)` gives 0..1 for u,v in 0..1 (it must wrap).
 The height is sampled at tile corners and rounded to one of `levels` steps; each tile is the smooth
 blend of its four corners, coloured by band with an ordered dither, so a tile is fixed by its four
 corner values and the number of different tiles stays small. Returns (tiles, map): tiles are 8x8
 arrays of band numbers 0..bands-1, the map is rows x cols tile numbers. Steps are taken away until
 no more than `limit` different tiles are needed."""
 u=np.arange(cols)/cols;v=np.arange(rows)/rows
 h=np.clip(np.array([[height(a,b) for a in u] for b in v]),0,1)
 while True:
  q=np.rint(h*(levels-1)).astype(int)
  keys={};tiles=[];tmap=np.zeros((rows,cols),int)
  for r in range(rows):
   for c in range(cols):
    k=(q[r,c],q[r,(c+1)%cols],q[(r+1)%rows,c],q[(r+1)%rows,(c+1)%cols])
    if k not in keys:
     keys[k]=len(tiles);t=np.zeros((8,8),np.uint8)
     for j in range(8):
      for i in range(8):
       fx=(i+.5)/8;fy=(j+.5)/8
       val=(k[0]*(1-fx)+k[1]*fx)*(1-fy)+(k[2]*(1-fx)+k[3]*fx)*fy
       t[j,i]=min(bands-1,int(val*(bands-1)/(levels-1)+BAYER[j&3,i&3]))
     tiles.append(t)
    tmap[r,c]=keys[k]
  if len(tiles)<=limit:return tiles,tmap
  levels-=1

def wrap_d(a,b):
 d=abs(a-b);return min(d,1-d)
def rgb15(r,g,b):return (b>>3)<<10|(g>>3)<<5|(r>>3)                         # red in the low bits: Game Boy Advance, Super NES
def ramp(stops,n):
 """n colours along a list of (position 0..1, (r,g,b)) stops."""
 out=[]
 for k in range(n):
  t=k/(n-1)
  for (p0,c0),(p1,c1) in zip(stops,stops[1:]):
   if p0<=t<=p1:
    f=(t-p0)/(p1-p0) if p1>p0 else 0;out.append(tuple(int(round(c0[i]+(c1[i]-c0[i])*f)) for i in range(3)));break
 return out
def sprite(w,h,draw):
 """A sprite as an h x w array of colour numbers, drawn by `draw(ImageDraw, image)`."""
 im=Image.new('P',(w,h),0);draw(ImageDraw.Draw(im),im);return np.array(im,dtype=np.uint8)
def cells(a,size=8):
 """Cut an array into size x size tiles, row by row."""
 return [a[y:y+size,x:x+size] for y in range(0,a.shape[0],size) for x in range(0,a.shape[1],size)]
def sine_table(n,amp):return [int(round(amp*math.sin(i*math.tau/n))) for i in range(n)]
def u16s(v,order='<'):return b''.join(struct.pack(order+'H',x&0xffff) for x in v)
def s16s(v,order='<'):return b''.join(struct.pack(order+'h',x) for x in v)

# ---------------------------------------------------------------------------------------------------
# Game Boy Advance: Gyro Atoll
def gba4(t):
 """An 8x8 tile of 16 colours as the Game Boy Advance stores it: the left pixel in the low half of each byte."""
 return bytes(int(t[j,i])|(int(t[j,i+1])<<4) for j in range(8) for i in range(0,8,2))
def gba8(t,base):return bytes((int(x)+base) for x in t.reshape(-1))
def gba_note(midi):return (2048-round(131072/(440*2**((midi-69)/12))))&0x7ff
def write_gyro(melody):
 b=OUT/'gyro';b.mkdir(parents=True,exist_ok=True);rng=random.Random(41)
 # the sea, 512 pixels square and wrapping: ring-shaped islands round shallow lagoons
 isles=[(rng.random(),rng.random(),0.07+0.05*rng.random()) for _ in range(6)]
 def height(u,v):
  h=0.16+0.04*math.sin(u*math.tau*3)*math.sin(v*math.tau*2)
  for x,y,r in isles:
   d=math.hypot(wrap_d(u,x),wrap_d(v,y))
   h=max(h,0.98*math.exp(-((d-r)/0.04)**2),0.42*math.exp(-(d/r)**4))
  return h
 BANDS=14
 tiles,tmap=terrain(height,64,64,BANDS)
 print('gyro: %d sea tiles'%len(tiles))
 sea=ramp([(0,(8,24,96)),(0.3,(16,72,168)),(0.48,(40,160,200)),(0.56,(232,216,152)),(0.66,(240,232,184)),(0.75,(96,184,72)),(1,(24,96,48))],BANDS)
 pal=[0]*256
 pal[1]=rgb15(255,255,255);pal[2]=rgb15(16,24,48)                                    # the text: white with a dark shadow
 for k,c in enumerate([(255,255,255),(232,240,255),(200,216,248)]):pal[17+k]=rgb15(*c)   # clouds
 for k,c in enumerate(sea):pal[32+k]=rgb15(*c)
 (b/'pal_bg.bin').write_bytes(u16s(pal))
 (b/'tiles8.bin').write_bytes(b''.join(gba8(t,32) for t in tiles).ljust(16384,b'\0'))
 (b/'map2.bin').write_bytes(bytes(int(x) for x in tmap.reshape(-1)))
 # clouds: a second, coarser landscape of which only the tops show
 puffs=[(rng.random(),rng.random(),0.05+0.06*rng.random()) for _ in range(7)]
 def cloud(u,v):return max(0.0,max(math.exp(-(math.hypot(wrap_d(u,x),wrap_d(v,y))/r)**2) for x,y,r in puffs)-0.25)/0.75
 ctiles,cmap=terrain(cloud,32,32,4,limit=120,levels=4)
 (b/'tiles4.bin').write_bytes(b''.join(gba4(t) for t in font_tiles(1,2))+b''.join(gba4(t) for t in ctiles))
 (b/'map1.bin').write_bytes(u16s([(64+int(x))|0x1000 for x in cmap.reshape(-1)]))
 # sprites: the flyer (two pictures, the second with its engine lit) and the beacon
 def flyer(lit):
  def d(g,im):
   g.polygon([(8,0),(14,13),(8,10),(1,13)],fill=3);g.polygon([(8,1),(12,12),(8,9)],fill=4);g.polygon([(8,3),(9,8),(7,8)],fill=6)
   g.line([(1,13),(8,10),(14,13)],fill=2)
   if lit:g.polygon([(6,11),(9,11),(8,15),(7,15)],fill=8);g.point([(7,12),(8,12)],fill=9)
  return sprite(16,16,d)
 def beacon(g,im):
  g.polygon([(8,1),(14,8),(8,14),(1,8)],fill=10);g.polygon([(8,3),(12,8),(8,12),(3,8)],fill=11);g.rectangle((6,6,9,9),fill=12);g.point([(7,7)],fill=13)
 obj=[flyer(0),flyer(1),sprite(16,16,beacon)]
 (b/'obj.bin').write_bytes(b''.join(gba4(t) for s in obj for t in cells(s)))
 opal=[0]*16
 for k,c in {2:(24,32,56),3:(200,208,224),4:(248,248,255),6:(48,176,232),8:(255,160,40),9:(255,240,160),10:(160,48,24),11:(255,112,48),12:(255,216,96),13:(255,255,255)}.items():opal[k]=rgb15(*c)
 (b/'pal_obj.bin').write_bytes(u16s(opal))
 (b/'sin.bin').write_bytes(s16s(sine_table(256,256)))
 # the tune: sixteen melody steps, then the bass note of each bar
 (b/'notes.bin').write_bytes(u16s([gba_note(m+12) for m in melody]+[gba_note(melody[k]-12) for k in (0,4,8,12)]))
 # the beacons' places in the sea (pixels), kept off the islands' rims
 spots=[]
 while len(spots)<12:
  x,y=rng.randrange(24,488),rng.randrange(24,488)
  if height(x/512,y/512)<0.3 and all(math.hypot(x-p,y-q)>70 for p,q in spots) and math.hypot(x-256,y-256)>50:spots.append((x,y))
 (b/'spots.bin').write_bytes(u16s([v for p in spots for v in p]))

# ---------------------------------------------------------------------------------------------------
# Super NES: Mesa Glide
def snes_planes(t,n):
 """An 8x8 tile as the Super NES stores it: bit planes in pairs, a byte a row each."""
 out=bytearray(8*n)
 for j in range(8):
  for p in range(n):
   v=0
   for i in range(8):v|=((int(t[j,i])>>p)&1)<<(7-i)
   out[(p>>1)*16+j*2+(p&1)]=v
 return bytes(out)
def dedupe(tiles):
 """Tiles with repeats removed (an all-zero tile first): the list and each tile's number in it."""
 keep=[np.zeros((8,8),np.uint8)];seen={keep[0].tobytes():0};nums=[]
 for t in tiles:
  k=t.tobytes()
  if k not in seen:seen[k]=len(keep);keep.append(t)
  nums.append(seen[k])
 return keep,nums
def brr(samples,shift=11):
 """A looping wave of 4-bit steps (-8..7, sixteen to a block) as the sound chip's packed samples."""
 out=bytearray();n=len(samples)//16
 for b in range(n):
  out.append((shift<<4)|(3 if b==n-1 else 0))
  for k in range(0,16,2):out.append(((samples[b*16+k]&15)<<4)|(samples[b*16+k+1]&15))
 return bytes(out)
MESA_VH=81;MESA_FIRST=85;MESA_HF=2304;MESA_H=32       # horizon line, lines above the floor, height x focal length, height
def write_mesa(melody):
 b=OUT/'mesa';b.mkdir(parents=True,exist_ok=True);rng=random.Random(7)
 # the desert floor, 1024 pixels square: dunes, and flat-topped mesas
 rocks=[(rng.random(),rng.random(),0.03+0.04*rng.random()) for _ in range(16)]
 def height(u,v):
  h=0.30+0.10*math.sin(u*math.tau*5+2*math.sin(v*math.tau*2))+0.06*math.sin(v*math.tau*7+u*math.tau*3)
  for x,y,r in rocks:
   d=math.hypot(wrap_d(u,x),wrap_d(v,y));h=max(h,min(0.95,1.6*math.exp(-(d/r)**2)))
  return h
 BANDS=16
 tiles,tmap=terrain(height,128,128,BANDS);print('mesa: %d floor tiles'%len(tiles))
 (b/'m7map.bin').write_bytes(bytes(int(x) for x in tmap.reshape(-1)))
 (b/'m7tiles.bin').write_bytes(b''.join(bytes(int(x)+64 for x in t.reshape(-1)) for t in tiles).ljust(16384,b'\0'))
 pal=[0]*256
 pal[1]=rgb15(255,255,255);pal[2]=rgb15(40,24,40)
 sky=[(0,0,0),(255,236,170),(255,200,120),(214,120,90),(172,84,84),(120,60,84),(92,48,80),(255,255,255),(255,226,196),(240,170,130),(70,40,70)]
 for k,c in enumerate(sky):pal[16+k]=rgb15(*c)
 for k,c in enumerate(ramp([(0,(60,24,40)),(0.25,(150,70,50)),(0.5,(214,140,80)),(0.7,(240,196,120)),(0.85,(150,84,60)),(1,(250,220,170))],BANDS)):pal[64+k]=rgb15(*c)
 obj={1:(30,20,30),2:(70,60,90),3:(200,60,50),4:(250,120,70),5:(250,236,220),6:(120,200,250),7:(40,30,50),8:(250,190,40),9:(255,240,150),10:(255,255,255),11:(180,110,20)}
 for k,c in obj.items():pal[128+k]=rgb15(*c)
 (b/'pal.bin').write_bytes(u16s(pal))
 # the far country along the horizon: a low sun, bands of cloud, two ranges of mesas
 sky_im=Image.new('P',(256,88),0);g=ImageDraw.Draw(sky_im)
 g.ellipse((150,34,198,82),fill=1);g.ellipse((156,40,192,76),fill=2)
 for _ in range(9):
  x=rng.randrange(256);y=rng.randrange(14,52);w=rng.randrange(28,70)
  for dx in (0,-256,256):g.ellipse((x+dx,y,x+dx+w,y+4),fill=8);g.ellipse((x+dx+6,y+2,x+dx+w-8,y+6),fill=9)
 def range_(base,top,col,edge,n):
  x=-20
  while x<276:
   w=rng.randrange(18,52);h=rng.randrange(top//2,top);s=rng.randrange(3,8)
   for dx in (0,-256,256):
    g.polygon([(x+dx,base),(x+dx+s,base-h),(x+dx+w-s,base-h),(x+dx+w,base)],fill=col);g.line([(x+dx+s,base-h),(x+dx+w-s,base-h)],fill=edge)
   x+=w+rng.randrange(-6,30)
 range_(88,30,4,3,0);g.rectangle((0,84,255,87),fill=4);range_(88,16,6,5,1);g.rectangle((0,86,255,87),fill=6)
 st,nums=dedupe(cells(np.array(sky_im,dtype=np.uint8)));print('mesa: %d sky tiles'%len(st))
 (b/'sky_tiles.bin').write_bytes(b''.join(snes_planes(t,4) for t in st))
 smap=[0]*1024
 for k,n in enumerate(nums):smap[k]=n|0x0400
 (b/'sky_map.bin').write_bytes(u16s(smap))
 (b/'font.bin').write_bytes(b''.join(snes_planes(t,2) for t in font_tiles(1,2)))
 # sprites, on a sheet 128 wide: the glider level and banked, the sun disc at three distances, the shadow
 sheet=np.zeros((64,128),np.uint8)
 def glider(bank):
  def d(g,im):
   l,r=(22,10) if bank else (16,16)
   g.polygon([(16,4),(31,l+4),(18,22),(16,26),(14,22),(0,r+4)],fill=3);g.polygon([(16,6),(28,l+3),(17,20)],fill=4)
   g.polygon([(16,2),(19,20),(16,28),(13,20)],fill=2);g.polygon([(16,4),(18,18),(16,22)],fill=5);g.ellipse((14,10,18,16),fill=6)
   g.line([(0,r+4),(14,22)],fill=1);g.line([(31,l+4),(18,22)],fill=1)
  return sprite(32,32,d)
 def disc(size):
  def d(g,im):
   c=size/2-0.5;r=size/2-1
   for k in range(8):
    a=k*math.tau/8;g.line([(c+math.cos(a)*r*0.55,c+math.sin(a)*r*0.55),(c+math.cos(a)*r,c+math.sin(a)*r)],fill=11)
   g.ellipse((c-r*0.6,c-r*0.6,c+r*0.6,c+r*0.6),fill=8);g.ellipse((c-r*0.35,c-r*0.35,c+r*0.35,c+r*0.35),fill=9)
   if size>8:g.point([(c-r*0.2,c-r*0.2)],fill=10)
  return sprite(size,size,d)
 sheet[0:32,0:32]=glider(0);sheet[0:32,32:64]=glider(1);sheet[0:32,64:96]=disc(32);sheet[0:16,96:112]=disc(16)
 sheet[4:12,116:124]=disc(8)
 sheet[16:32,96:112]=sprite(16,16,lambda g,im:g.ellipse((1,5,14,11),fill=7))
 (b/'obj.bin').write_bytes(b''.join(snes_planes(t,4) for t in cells(sheet)))
 # tables the video chip reads a line at a time: the floor's two scalings, the layers, the mode, the sky's colour
 lines=range(MESA_FIRST+1,225)
 def per_line(first,vals):
  out=bytearray([MESA_FIRST])+struct.pack('<H',first);vals=list(vals)
  while vals:
   n=min(127,len(vals));out.append(0x80|n);out+=u16s(vals[:n]);vals=vals[n:]
  return bytes(out+b'\0')
 (b/'h_m7a.bin').write_bytes(per_line(0x100,[round(256*MESA_H/(v-MESA_VH)) for v in lines]))
 (b/'h_m7d.bin').write_bytes(per_line(0x100,[round(256*MESA_HF/(v-MESA_VH)**2) for v in lines]))
 (b/'h_mode.bin').write_bytes(bytes([MESA_FIRST,0x09,1,0x07,0]))
 (b/'h_tm.bin').write_bytes(bytes([MESA_FIRST,0x16,1,0x11,0]))
 grad=ramp([(0,(40,40,120)),(0.45,(120,90,160)),(0.8,(240,150,120)),(1,(255,214,150))],17);out=bytearray()
 for c in grad:out+=bytes([5,0,0])+struct.pack('<H',rgb15(*c))
 (b/'h_sky.bin').write_bytes(bytes(out)+bytes([1,0,0])+struct.pack('<H',rgb15(250,220,170))+b'\0')
 # how far below the horizon a thing stands that is dz ahead (dz in steps of four); 0 when beyond sight
 rec=[]
 for i in range(256):
  y=round(MESA_HF/(4*i+2));rec.append(0 if y<MESA_FIRST+1-MESA_VH else min(143,y))
 (b/'recip.bin').write_bytes(bytes(rec))
 spots=[((512+rng.randrange(-190,190))&1023,(90+k*78+rng.randrange(-20,20))&1023) for k in range(12)]
 (b/'spots.bin').write_bytes(u16s([v for p in spots for v in p]))
 # sound: a small program for the sound processor that passes register writes on to the sound chip,
 # the table of samples and one wave; then the tune as the chip's pitch numbers
 driver=bytes.fromhex('e4f4c400'+'8fa5f5'+'e4f4'+'6400'+'f0fa'+'c400'+'faf5f2'+'faf6f3'+'c4f4'+'2fee')
 wave=[max(-8,min(7,round(6.5*math.sin(i*math.tau/32)+1.5*math.sin(i*math.tau/16)+0.8*math.sin(3*i*math.tau/32)))) for i in range(32)]
 image=driver.ljust(0x100,b'\0')+bytes([0x10,0x03,0x10,0x03]).ljust(0x10,b'\0')+brr(wave)
 assert (len(image)+1)&255                                # the value that starts the program must not be 0
 (b/'spc.bin').write_bytes(image)
 pitch=lambda m:round(440*2**((m-69)/12)*32*4096/32000)
 (b/'notes.bin').write_bytes(u16s([pitch(m+12) for m in melody]+[pitch(melody[k]-12) for k in (0,4,8,12)]))

# ---------------------------------------------------------------------------------------------------
# Game Gear: Kelp Drift
def gg_tile(t):
 """An 8x8 tile as the Game Gear's video chip stores it: four bit planes a row."""
 out=bytearray()
 for j in range(8):
  for p in range(4):
   v=0
   for i in range(8):v|=((int(t[j,i])>>p)&1)<<(7-i)
   out.append(v)
 return bytes(out)
def gg_colour(r,g,b):return struct.pack('<H',(b>>4)<<8|(g>>4)<<4|(r>>4))
def write_kelp(melody):
 b=OUT/'kelp';b.mkdir(parents=True,exist_ok=True);rng=random.Random(19)
 # The scene is three bands that move at different speeds (the program changes the scroll register
 # at two line interrupts), under a fixed strip for the count. Each band starts with eight lines of
 # one colour, so it does not matter on exactly which line a new scroll value takes hold.
 im=Image.new('P',(256,144),0);g=ImageDraw.Draw(im)
 def strip(y0,y1,c0,c1):
  for y in range(y0,y1):
   t=(y-y0)/(y1-y0)
   for x in range(256):im.putpixel((x,y),c1 if t+BAYER[y&3,x&3]-0.5>0.5 else c0)
 g.rectangle((0,16,255,23),fill=2);strip(24,56,2,3)
 for _ in range(7):                                      # shafts of light from the surface
  x=rng.randrange(256);w=rng.randrange(6,14)
  for dx in (0,-256,256):
   for y in range(24,52):
    for i in range(w):
     xx=x+dx+i-(y-24)//2
     if 0<=xx<256 and (xx+y)&1:im.putpixel((xx,y),7)
 def hills(base,top,col,step):
  x=-30
  while x<286:
   w=rng.randrange(30,70);h=rng.randrange(top//2,top)
   for dx in (0,-256,256):g.polygon([(x+dx,base),(x+dx+w//3,base-h),(x+dx+w//2,base-h+3),(x+dx+2*w//3,base-h*2//3),(x+dx+w,base)],fill=col)
   x+=w+rng.randrange(-10,step)
 hills(55,22,8,40)
 g.rectangle((0,56,255,63),fill=4);strip(64,96,4,5)
 hills(95,26,9,50)
 for _ in range(10):                                     # kelp in the middle distance
  x=rng.randrange(256);h=rng.randrange(10,24)
  for dx in (0,-256,256):
   for k in range(h):g.point([(x+dx+(1 if (k//3)&1 else 0),95-k)],fill=12)
 g.rectangle((0,96,255,103),fill=10);strip(104,144,10,11)
 for _ in range(14):                                     # the sea bed: stones, kelp, coral, shells
  x=rng.randrange(256);y=rng.randrange(112,142);kind=rng.randrange(4)
  for dx in (0,-256,256):
   X=x+dx
   if kind==0:g.ellipse((X,y-5,X+12,y),fill=14);g.line([(X+2,y-5),(X+9,y-5)],fill=9)
   elif kind==1:
    for k in range(rng.randrange(8,min(30,y-106))):g.point([(X+(1 if (k//3)&1 else -1),y-k),(X,y-k)],fill=13 if k&1 else 12)
   elif kind==2:g.line([(X,y),(X,y-6)],fill=15);g.line([(X-3,y-3),(X,y-4)],fill=15);g.line([(X+3,y-5),(X,y-3)],fill=15)
   else:g.ellipse((X,y-2,X+3,y),fill=1)
 px=np.array(im,dtype=np.uint8);tiles,nums=dedupe(cells(px));print('kelp: %d background tiles'%len(tiles));assert len(tiles)<=256
 (b/'bg.bin').write_bytes(b''.join(gg_tile(t) for t in tiles))
 table=[0]*(32*28)
 for k,n in enumerate(nums):table[(3+k//32)*32+k%32]=n
 for k,ch in enumerate('PEARLS 00/12'):table[3*32+7+k]=0x1100|(0x180+ord(ch)-32)
 (b/'map.bin').write_bytes(b''.join(struct.pack('<H',v) for v in table))
 (b/'font.bin').write_bytes(b''.join(gg_tile(t) for t in font_tiles(1,0)))
 pal=[(8,16,40),(255,255,255),(40,130,200),(30,105,180),(24,84,160),(16,60,130),(0,0,0),(110,190,235),(36,92,150),(12,44,104),(200,180,120),(160,136,90),(30,130,80),(60,170,90),(70,70,90),(240,120,140)]
 spal=[(8,16,40),(30,24,40),(250,200,40),(220,130,30),(120,220,250),(255,255,255),(130,130,150),(250,180,200),(255,240,250),(150,200,250),(200,60,60)]
 (b/'pal.bin').write_bytes((b''.join(gg_colour(*c) for c in pal)+b''.join(gg_colour(*c) for c in spal)).ljust(64,b'\0'))
 # sprites: the little submarine (two pictures: the screw turns), a pearl (two), bubbles (two)
 def sub(turn):
  def d(g,im):
   g.ellipse((2,4,14,13),fill=1);g.ellipse((3,5,13,12),fill=2);g.chord((3,7,13,12),0,180,fill=3)
   g.rectangle((7,2,10,4),fill=1);g.point([(8,3),(9,3)],fill=6);g.ellipse((9,6,12,9),fill=1);g.ellipse((10,7,11,8),fill=4)
   g.line([(1,7),(1,10)],fill=10)
   if turn:g.line([(0,5),(0,12)],fill=6)
   else:g.line([(0,8),(0,9)],fill=6);g.point([(1,6),(1,11)],fill=6)
  return sprite(16,16,d)
 def pearl(k):
  def d(g,im):g.ellipse((1,1,6,6),fill=7);g.point([(2,2),(3,2),(2,3)] if k==0 else [(4,2),(5,3)],fill=8)
  return sprite(8,8,d)
 def bubble(k):
  def d(g,im):
   if k==0:g.ellipse((1,1,5,5),outline=9);g.point([(2,2)],fill=5)
   else:g.ellipse((2,2,4,4),outline=9)
  return sprite(8,8,d)
 spr=cells(sub(0))+cells(sub(1))+[pearl(0),pearl(1),bubble(0),bubble(1)]
 (b/'spr.bin').write_bytes(b''.join(gg_tile(t) for t in spr))
 # the tune as the sound chip's bytes: sixteen melody notes for channel 0, four bass notes for channel 1
 def psg(m,ch):
  n=min(1023,round(3579545/32/(440*2**((m-69)/12))));return bytes([0x80|(ch<<5)|(n&15),n>>4])
 (b/'notes.bin').write_bytes(b''.join(psg(m+12,0) for m in melody)+b''.join(psg(melody[k],1) for k in (0,4,8,12)))

# ---------------------------------------------------------------------------------------------------
# PlayStation: Vertex Halo
def u32s(v):return b''.join(struct.pack('<I',x&0xffffffff) for x in v)
def vert(x,y,z):return [((y&0xffff)<<16)|(x&0xffff),z&0xffff]         # a point as the geometry processor takes it
def write_halo(melody):
 b=OUT/'halo';b.mkdir(parents=True,exist_ok=True);rng=random.Random(23)
 # the letters as a 16-colour texture at (640,0) in video memory and its colour table at (640,48),
 # as the words of the two upload commands
 sheet=np.zeros((32,128),np.uint8)
 for k,t in enumerate(font_tiles(1,2)):sheet[(k//16)*8:(k//16)*8+8,(k%16)*8:(k%16)*8+8]=t
 units=[int(sum(int(sheet[y,x*4+i])<<(4*i) for i in range(4))) for y in range(32) for x in range(32)]
 words=[0xa0000000,(0<<16)|640,(32<<16)|32]+[units[k]|(units[k+1]<<16) for k in range(0,len(units),2)]
 clut=[0,0x7fff,0x8c63]+[0]*13
 words+=[0xa0000000,(48<<16)|640,(1<<16)|16]+[clut[k]|(clut[k+1]<<16) for k in range(0,16,2)]
 (b/'font_cmds.bin').write_bytes(u32s(words))
 (b/'sintab.bin').write_bytes(s16s(sine_table(256,4096)))
 # a ring: twelve points on the outer rim, then twelve on the inner
 ring=[]
 for r in (74,54):
  for k in range(12):ring+=vert(round(r*math.cos(k*math.tau/12)),round(r*math.sin(k*math.tau/12)),0)
 (b/'ring.bin').write_bytes(u32s(ring))
 def hue(t):
  c=[max(0.0,min(1.0,abs(((t+o)%1.0)*6-3)-1)) for o in (0,2/3,1/3)];return int(c[0]*255)|(int(c[1]*255)<<8)|(int(c[2]*255)<<16)
 (b/'ringcols.bin').write_bytes(u32s([hue(k/12) for k in range(12)]))
 stars=[]
 for _ in range(40):stars+=vert(rng.randrange(-900,900),rng.randrange(-700,700),rng.randrange(0,2048))
 (b/'stars.bin').write_bytes(u32s(stars))
 # the flyer seen from behind: nose, two wing tips, fin, belly, and three points of its exhaust
 pts=[(0,-2,40),(-34,6,-20),(34,6,-20),(0,-16,-22),(0,8,-14),(-7,2,-22),(7,2,-22),(0,2,-52)]
 (b/'ship.bin').write_bytes(u32s([w for p in pts for w in vert(*p)]))
 tris=[(0x30,(0,0xf0e0d0),(1,0xa06030),(3,0xffffff)),(0x30,(0,0xf0e0d0),(3,0xffffff),(2,0xa06030)),
       (0x30,(1,0x804020),(3,0xc0a090),(4,0x402010)),(0x30,(3,0xc0a090),(2,0x804020),(4,0x402010)),
       (0x32,(5,0x2060ff),(6,0x2060ff),(7,0x000040))]
 tpl=[]
 for cmd,*vs in tris:
  for k,(i,c) in enumerate(vs):tpl+=[(cmd<<24 if k==0 else 0)|c,i*4]
 (b/'ship_tris.bin').write_bytes(u32s(tpl))
 # one looping block of ADPCM: a wave of 28 steps (filter 0, so each step is its 4-bit value shifted up)
 wave=[max(-8,min(7,round(6*math.sin(i*math.tau/28)+1.6*math.sin(2*i*math.tau/28)+0.8*math.sin(3*i*math.tau/28)))) for i in range(28)]
 blk=bytearray([1,0x07])
 for k in range(0,28,2):blk.append((wave[k]&15)|((wave[k+1]&15)<<4))
 (b/'sample.bin').write_bytes(bytes(blk))
 pitch=lambda m:min(0x3fff,round(440*2**((m-69)/12)*28*4096/44100))
 (b/'notes.bin').write_bytes(u16s([pitch(m+12) for m in melody]+[pitch(melody[k]-12) for k in (0,4,8,12)]))

# ---------------------------------------------------------------------------------------------------
# Neo Geo CD: Lantern Tide
def neo_colour(r,g,b):
 """A colour as the Neo Geo holds it: four high bits of each part, then the three low bits apart."""
 r>>=3;g>>=3;b>>=3;return ((r&1)<<14)|((g&1)<<13)|((b&1)<<12)|((r>>1)<<8)|((g>>1)<<4)|(b>>1)
def neo_fix(t):
 """An 8x8 text-layer tile: columns in the order 4-5, 6-7, 0-1, 2-3, two pixels a byte."""
 out=bytearray()
 for x in (4,6,0,2):
  for y in range(8):out.append(int(t[y,x])|(int(t[y,x+1])<<4))
 return bytes(out)
def neo_sprite(t):
 """A 16x16 sprite tile as a Neo Geo CD keeps it: four 8x8 blocks (top right, bottom right, top
 left, bottom left), each row as bit planes 1, 0, 3, 2."""
 out=bytearray()
 for bx,by in ((8,0),(8,8),(0,0),(0,8)):
  for y in range(8):
   for p in (1,0,3,2):
    v=0
    for x in range(8):v|=((int(t[by+y,bx+x])>>p)&1)<<x
    out.append(v)
 return bytes(out)
def write_lantern(melody):
 b=OUT/'lantern';b.mkdir(parents=True,exist_ok=True);rng=random.Random(5)
 fix=[np.zeros((8,8),np.uint8)]*32+font_tiles(1,2)+[np.zeros((8,8),np.uint8)]*160
 (b/'fix.bin').write_bytes(b''.join(neo_fix(t) for t in fix))
 # the night behind everything, 320 by 224: sky, moon, far hills, roofs, water with the moon's path
 im=Image.new('P',(320,224),1);g=ImageDraw.Draw(im)
 for y in range(150):
  t=y/150
  for x in range(320):im.putpixel((x,y),1+min(4,int(t*4+BAYER[y&3,x&3])))
 for _ in range(70):
  x,y=rng.randrange(320),rng.randrange(120);im.putpixel((x,y),rng.choice((8,8,9)))
 g.ellipse((228,22,268,62),fill=8);g.ellipse((233,26,262,55),fill=9);g.ellipse((240,30,250,40),fill=8)
 def hills(base,top,col,step):
  x=-40
  while x<360:
   w=rng.randrange(60,130);h=rng.randrange(top//2,top);g.polygon([(x,base),(x+w//2,base-h),(x+w,base)],fill=col);x+=rng.randrange(step//2,step)
 hills(152,46,6,70);hills(156,26,7,50)
 for _ in range(7):                                      # roofs along the shore, a light in each
  x=rng.randrange(10,290);w=rng.randrange(18,34);y=150
  g.rectangle((x+3,y-9,x+w-3,y),fill=10);g.polygon([(x-3,y-9),(x+w//2,y-20),(x+w+3,y-9)],fill=11);g.rectangle((x+w//2-2,y-6,x+w//2+1,y-2),fill=12)
 for y in range(150,224):                                # the water, darker to the front
  t=(y-150)/74
  for x in range(320):im.putpixel((x,y),13 if t+BAYER[y&3,x&3]-0.5<0.5 else 14)
 for y in range(152,224,3):                              # the moon's path on it
  w=6+(y-150)//3+rng.randrange(6);g.line([(248-w,y),(248+w,y)],fill=15 if y&1 else 9)
 pal_bg=[(0,0,0),(10,10,40),(14,16,56),(20,24,76),(28,34,96),(40,48,120),(22,26,60),(14,16,40),(250,240,200),(255,255,240),(40,30,50),(70,40,60),(255,200,90),(12,20,60),(8,12,40),(200,200,170)]
 tiles=[np.zeros((16,16),np.uint8)];seen={tiles[0].tobytes():0};bgmap=[]
 px=np.array(im,dtype=np.uint8)
 for cx in range(20):                                    # the map goes down each strip in turn
  for cy in range(14):
   t=px[cy*16:cy*16+16,cx*16:cx*16+16];k=t.tobytes()
   if k not in seen:seen[k]=len(tiles);tiles.append(t)
   bgmap.append(seen[k])
 # a paper lantern, 48 by 64, and the spark that lights it
 def lantern(g,im):
  g.line([(24,0),(24,6)],fill=1);g.rectangle((16,6,31,9),fill=2);g.ellipse((4,8,43,56),fill=3);g.ellipse((8,10,39,54),fill=4)
  g.ellipse((14,16,33,48),fill=5);g.ellipse((19,24,28,40),fill=6)
  for x in (12,24,35):g.arc((x-10,8,x+10,56),90,270,fill=2) if x<24 else g.arc((x-10,8,x+10,56),270,90,fill=2)
  g.line([(24,9),(24,56)],fill=2);g.rectangle((17,55,30,58),fill=2);g.line([(21,59),(21,63)],fill=7);g.line([(24,59),(24,63)],fill=7);g.line([(27,59),(27,63)],fill=7)
 lt=sprite(48,64,lantern);ltile=len(tiles)
 for r in range(4):
  for k in range(3):tiles.append(lt[r*16:r*16+16,k*16:k*16+16])
 def spark(g,im):
  g.line([(7,1),(7,5)],fill=1);g.line([(7,10),(7,14)],fill=1);g.line([(1,7),(5,7)],fill=1);g.line([(10,7),(14,7)],fill=1)
  g.ellipse((5,5,10,10),fill=2);g.rectangle((7,7,8,8),fill=3)
 ctile=len(tiles);tiles.append(sprite(16,16,spark))
 print('lantern: %d sprite tiles'%len(tiles))
 (b/'spr.bin').write_bytes(b''.join(neo_sprite(t) for t in tiles))
 (b/'bgmap.bin').write_bytes(u16s(bgmap,'>'))
 dim=[(0,0,0),(60,40,30),(50,24,24),(110,36,30),(150,52,36),(176,70,44),(190,90,56),(120,90,60)]
 lit=[(0,0,0),(120,80,40),(110,40,20),(230,90,30),(255,150,40),(255,210,90),(255,250,200),(230,180,90)]
 pals=[[(0,0,0),(255,255,255),(20,20,40)],pal_bg,dim,lit,[(0,0,0),(255,220,120),(255,160,40),(255,255,255)]]
 out=bytearray()
 for pl in pals:
  row=[neo_colour(*c) for c in pl]+[0]*16;row[0]=0;out+=u16s(row[:16],'>')
 (b/'pals.bin').write_bytes(bytes(out))
 (b/'sine.bin').write_bytes(bytes(v&255 for v in sine_table(256,127)))
 (b/'tiles.inc').write_text('    .equ LTILE, %d\n    .equ CTILE, %d\n'%(ltile,ctile))
 # the tune: tone periods for the sound chip's square-wave part, low byte first, then the same steps for its FM part
 tp=lambda m:round(125000/(440*2**((m-69)/12)))
 def fm(m):                                              # block and F-number: the two register values, high one first
  f=440*2**((m-69)/12)*(1<<20)/(8e6/144)/8;block=4
  while f>1400:f/=2;block+=1
  return bytes([(block<<3)|(round(f)>>8),round(f)&255])
 (b/'notes.bin').write_bytes(u16s([tp(m+12) for m in melody]+[tp(melody[k]-12) for k in (0,4,8,12)])+b''.join(fm(m) for m in melody))

MELODY={'gyro':[57,64,69,72,71,64,69,76,55,62,67,71,53,60,65,69],'mesa':[50,57,62,66,69,66,62,57,48,55,60,64,67,64,60,55],
        'kelp':[60,67,72,76,74,67,72,79,57,64,69,72,55,62,67,71],'halo':[52,59,64,67,71,67,64,59,50,57,62,66,69,66,62,57],
        'lantern':[62,69,74,77,76,69,74,81,60,67,72,76,58,65,70,74]}
WRITERS={'gyro':write_gyro,'mesa':write_mesa,'kelp':write_kelp,'halo':write_halo,'lantern':write_lantern}
if __name__=='__main__':
 import sys
 for name,fn in WRITERS.items():
  if len(sys.argv)<2 or name in sys.argv[1:]:fn(MELODY[name])
