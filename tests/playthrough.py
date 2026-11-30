"""Clear and lose all ten games through controller input, then press Start."""
import argparse,json,random
from pathlib import Path
from verify import GAMES,ALL_GAMES,EXT,ROOT,Machine,Reference,wait_for_game,state_game
def steer(pos,target,tol=2):return 8 if pos<target-tol else 4 if pos>target+tol else 0
def pad_clear(g,m,tick,rng,state):
 if g=='apex':return 16|(4 if m.word(16)>12 else 0)
 if g=='relay':return 16
 if g=='prism':
  vy=m.word(22);p=m.word(16);x=m.word(176);y=m.word(178)
  if vy==0:pad=16 if tick%2==0 else 0
  else:
   if (vy==3 and state['old']!=3) or (tick%90==0 and y<120):state['target']=rng.choice([0,6,9,17,22,28])
   aim=max(12,min(276,x-state['target']));pad=4 if p>aim+2 else 8 if p<aim-2 else 0
  state['old']=vy;return pad
 if g=='solaris':
  ex,ox=m.word(0x40),m.word(0x48)
  aim=max(20,min(276,ex))
  if abs(ox-aim)<32:aim=20 if ox>148 else 276
  return steer(m.word(16),aim)|(16 if tick%4<2 else 0)
 if g=='chrono':
  aim=max(24,min(276,m.word(0x40)))
  return steer(m.word(16),aim)|(16 if tick%4<2 else 0)
 if g=='spire':
  gx,mx=m.word(0x40),m.word(0x48);sc=m.word(16)+12
  aim_c=max(32,min(288,gx))
  if abs(mx-aim_c)<64 or abs(mx-sc)<64:aim_c=32 if mx>=160 else 288
  return steer(sc,aim_c,tol=3)|(16 if tick%6<3 else 0)
 if g=='knockout':
  px,ox,op=m.word(16),m.word(0x40),m.word(0x48)
  if op in (1,2):return steer(px,88 if ox>136 else 184)
  return steer(px,ox)|([16,64,32][(tick//4)%3] if tick%4<2 else 0)
 px,py=m.word(16),m.word(18)
 ex,ox=m.word(0x40),m.word(0x48)
 aim=max(20,min(268,ex))
 if abs(ox-px)<36 or (px<ox<aim) or (aim<ox<px):
  aim=20 if (px<ox or (abs(px-ox)<8 and ox>150)) else 268
 vert=1 if (g=='panzer' and py>102 and abs(ox-px)>=34) else (2 if py<(188 if g=='helios' else 174) else 0)
 # Helios advances its game clock once every several frames, so its fire rhythm follows that clock
 # rather than the host frame count; the result then does not depend on which frame the game booted on.
 fire=((m.word(0)+2)&3)<2 if g=='helios' else tick%4<2
 return steer(px,aim)|vert|(16 if fire else 0)
def pad_loss(g,m):
 if g in ('apex','relay','prism','chrono'):return 0
 if g=='knockout':return steer(m.word(16),m.word(0x40),tol=2)
 if g=='spire':return steer(m.word(16)+12,m.word(0x48),tol=2)
 return steer(m.word(16),m.word(0x48),tol=2)
def exercise(g,win,lib):
 path=ROOT/'roms'/(g+EXT[g]);is_gen=g in GAMES
 m=Machine(path);r=Reference(lib,path) if is_gen else None
 rng=random.Random(8);st={'target':0,'old':0}
 try:
  wait_for_game(m)
  if r:wait_for_game(r)
  for tick in range(16000):
   pad=pad_clear(g,m,tick,rng,st) if win else pad_loss(g,m)
   m.step(pad)
   if r:
    r.step(pad)
    if state_game(g,m)!=state_game(g,r):raise AssertionError((g,tick,'state diverged'))
   if m.word(8):
    outcome,score=m.word(8),m.word(6)
    assert outcome==(1 if win else 2),(g,win,outcome,score)
    assert not win or score==({'prism':48}.get(g,12)),(g,score)
    m.step(0);m.step(128)
    for _ in range(12):
     if m.word(8)==0:break
     m.step(0)
    wait_for_game(m)
    assert m.word(8)==0 and m.word(6)==0 and m.word(26)==3
    if r:
     r.step(0);r.step(128);wait_for_game(r)
     assert r.word(8)==0 and r.word(6)==0 and r.word(26)==3
    return {'frames':tick+1,'score':score,'restart':'3 lives, 0 score' + (' in both implementations' if r else '')}
  raise AssertionError((g,win,'timed out',m.word(6),m.word(26)))
 finally:
  if r:r.close()
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--reference',required=True);a=p.parse_args()
 result={g:{mode:exercise(g,mode=='clear',a.reference) for mode in ('clear','loss')} for g,_ in ALL_GAMES}
 (ROOT/'tests'/'playthrough-results.json').write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
