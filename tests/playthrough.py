"""Clear and lose all three ROMs through controller input, then press Start."""
import argparse,json,random,sys
from pathlib import Path
from verify import GAMES,ROOT,Machine,Reference,wait_for_game,state_game
def exercise(g,win,lib):
 path=ROOT/'roms'/(g+'.bin');m=Machine(path);r=Reference(lib,path);rng=random.Random(8);target=old=0
 try:
  for e in (m,r):wait_for_game(e)
  for tick in range(16000):
   if not win:pad=0
   elif g=='apex':pad=16|(4 if m.word(16)>12 else 0)
   elif g=='relay':pad=16
   else:
    vy=m.word(22);p=m.word(16);x=m.word(176);y=m.word(178)
    if vy==0:pad=16 if tick%2==0 else 0
    else:
     if (vy==3 and old!=3) or (tick%90==0 and y<120):target=rng.choice([0,6,9,17,22,28])
     aim=max(12,min(276,x-target));pad=4 if p>aim+2 else 8 if p<aim-2 else 0
    old=vy
   m.step(pad);r.step(pad)
   if state_game(g,m)!=state_game(g,r):raise AssertionError((g,tick,'state diverged'))
   if m.word(8):
    outcome,score=m.word(8),m.word(6)
    assert outcome==(1 if win else 2)
    assert not win or score==({'prism':48}.get(g,12))
    m.step(0);r.step(0);m.step(128);r.step(128)
    for e in (m,r):
     wait_for_game(e);assert e.word(8)==0 and e.word(6)==0 and e.word(26)==3
    return {'frames':tick+1,'score':score,'restart':'3 lives, 0 score in both implementations'}
  raise AssertionError((g,'timed out'))
 finally:r.close()
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--reference',required=True);a=p.parse_args()
 result={g:{mode:exercise(g,mode=='clear',a.reference) for mode in ('clear','loss')} for g in GAMES}
 (ROOT/'tests'/'playthrough-results.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
