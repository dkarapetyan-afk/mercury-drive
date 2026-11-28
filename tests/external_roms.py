"""Characterize external homebrew at a fixed frame count; do not bundle its ROMs."""
import argparse,hashlib,json
from pathlib import Path
import numpy as np
from verify import ROOT,Machine,Reference,rgb9
def main():
 p=argparse.ArgumentParser();p.add_argument('--reference',required=True);p.add_argument('directory',type=Path);a=p.parse_args()
 meta={'author':'Nameless Algorithm','source_commit':'a9b503d3f85d7ceb723a938c977fe57d90e04427','frames_per_rom':300,'programs':{}}
 for name in ('very_minimal','hello','framebuf','mandelbrot'):
  path=a.directory/('namalgo-'+name+'.gen');m=Machine(path);r=Reference(a.reference,path)
  try:
   for _ in range(300):m.step(0);r.step(0)
   w=r.pic.shape[1];u=rgb9(m.video[:,:w,:3],255);v=rgb9(r.pic,238)
   record={'rom_sha256':hashlib.sha256(path.read_bytes()).hexdigest(),'completed_frames':300,'reference_size':[w,r.pic.shape[0]],'equal_pixels_on_frame_300':int(np.all(u==v,axis=2).sum()),'total_pixels':w*r.pic.shape[0]}
   if name=='hello':
    a1=np.all(u==[7,7,3],axis=2);a2=np.all(v==[7,7,3],axis=2)
    assert np.array_equal(a1,a2) and a1.sum()==3920
    record['yellow_text_mask_matches']=True;record['yellow_text_pixels']=int(a1.sum())
   meta['programs'][name]=record
  finally:r.close()
 (ROOT/'tests'/'external-results.json').write_text(json.dumps(meta,indent=2)+'\n')
if __name__=='__main__':main()
