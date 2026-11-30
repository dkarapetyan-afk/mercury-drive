"""Create the offline single-file WASM appliance from the actual core and the bundled cartridges and discs."""
import base64,json,io
from PIL import Image
from machine import Machine,ROOT
BUNDLED=[('apex','.bin',49),('relay','.bin',48),('prism','.bin',50),
         ('solaris','.iso',48),('chrono','.iso',48),
         ('spire','.32x',48),('helios','.32x',48),
         ('radiant','.iso',48),('panzer','.iso',48),('knockout','.iso',48),('rivet','.iso',48),
         ('halo','.iso',170),('kelp','.gg',200),('lantern','.iso',120),('mesa','.sfc',200),('gyro','.gba',230)]
# The pad held while a later title runs up to the frame its poster is taken from.
POSTER_PAD={'halo':lambda i:0,'kelp':lambda i:0,'lantern':lambda i:0,'mesa':lambda i:16,'gyro':lambda i:8 if 20<i<150 else 0}
def b64(data):return base64.b64encode(data).decode('ascii')
def main():
 p={'wasm':b64((ROOT/'web'/'drive.wasm').read_bytes())}
 mt=ROOT/'web'/'drive-mt.wasm'   # threaded build, used only by pages allowed to share memory
 if mt.exists():p['wasm_mt']=b64(mt.read_bytes())
 for name,ext,frames in BUNDLED:
  rom=ROOT/'roms'/(name+ext);m=Machine(rom)
  for i in range(frames):
   if name in POSTER_PAD:pad=POSTER_PAD[name](i)
   elif name in ('apex','relay','prism'):
    pad=(16 if 30<i<46 else 0) if name!='apex' else 0
   else:
    pad=(8 if 12<i<24 else 0)|(16 if 30<i<46 else 0)
   m.step(pad)
  im=Image.fromarray(m.picture[:,:,:3]);out=io.BytesIO();im.save(out,format='PNG')
  p[name]={'rom':b64(rom.read_bytes()),'poster':b64(out.getvalue())}
 html=(ROOT/'web'/'index.template.html').read_text().replace('__BUNDLED_PAYLOAD__',json.dumps(p,separators=(',',':')))
 (ROOT/'web'/'mercury-drive.html').write_text(html)
if __name__=='__main__':main()
