"""Create the offline single-file WASM appliance from the actual core and ROMs."""
import base64,json,io,sys
from PIL import Image
from machine import Machine,ROOT
def b64(data):return base64.b64encode(data).decode('ascii')
def main():
 p={'wasm':b64((ROOT/'web'/'drive.wasm').read_bytes())}
 for name,frames in [('apex',49),('relay',48),('prism',50)]:
  rom=ROOT/'roms'/(name+'.bin');m=Machine(rom)
  for i in range(frames):m.step((16 if 30<i<46 else 0) if name!='apex' else 0)
  im=Image.fromarray(m.video[:,:,:3]);out=io.BytesIO();im.save(out,format='PNG')
  p[name]={'rom':b64(rom.read_bytes()),'poster':b64(out.getvalue())}
 html=(ROOT/'web'/'index.template.html').read_text().replace('__BUNDLED_PAYLOAD__',json.dumps(p,separators=(',',':')))
 (ROOT/'web'/'mercury-drive.html').write_text(html)
if __name__=='__main__':main()
