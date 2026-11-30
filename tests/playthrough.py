"""Clear and lose all eleven games through controller input, then press Start."""
import argparse,json,random
from pathlib import Path
from verify import GAMES,ALL_GAMES,EXT,ROOT,Machine,Reference,wait_for_game,state_game
def steer(pos,target,tol=2):return 8 if pos<target-tol else 4 if pos>target+tol else 0
def rivet_screen(m):
 sx=(m.word(16)-m.word(0x4e))&0xffff
 return sx-0x10000 if sx>=0x8000 else sx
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
 if g=='rivet':
  sx,py=rivet_screen(m),m.word(18)
  ex,ey,et=m.word(0x40),m.word(0x42),m.word(0x44)
  shot,sy,gnd=m.word(0x48),m.word(0x4a),m.word(0x50)
  fire=16
  face=8 if ex>=sx else 4
  # Crouch-fire a hound unless a bomb is already in the column. One hit kills it.
  if et==3 and not (shot and sy<140 and abs(shot-sx)<40):
   if ey<178 and abs(ex-sx)<32:
    away=4 if ex>=sx else 8
    if (away==4 and sx<48) or (away==8 and sx>220):return fire|64
    return fire|64|away
   return fire|2|face
  # Boss. Hull guns fire four shots a volley: a high one passes over a crouch, a low one needs a short hop.
  # Mortars come in threes, aimed left of, on and right of where Wren stands as each is fired, and take
  # about 76 frames to land: hold still for the first two, step 48 pixels right before the third is fired,
  # and wait there. Wren fights from the left of the arena, clear of where the hounds are let out.
  if et==5:
   stype=m.word(0x4c)
   if shot and stype==2 and (state.get('mt') is None or tick-state['mt']>170):
    state['mt']=tick;state['mhome']=sx
   if state.get('mt') is not None:
    dt=tick-state['mt']
    if dt<24:return fire|(8 if dt%8==0 else 0)
    if dt<132:return steer(sx,state['mhome']+48,tol=2)|fire
    if dt>170:state['mt']=None
   if state.get('rhop',0):
    state['rhop']-=1
    return fire|64
   if shot and stype!=2 and -16<shot-sx<70:
    # Stay down until a high shot is well past; hop a low one as it closes in.
    if sy<=168:return fire|2|8
    if gnd and 0<shot-sx<28:
     state['rhop']=2
     return fire|64
   if not gnd:return fire
   return steer(sx,60,tol=6)|fire|(32 if tick%30==0 else 0)
  if shot and abs(shot-sx)<52:
   dest=(sx-28 if sx>78 else sx) if sx<shot else (sx+28 if sx<190 else sx)
   hop=64 if gnd and sy>py-80 else 0
   return steer(sx,dest,tol=4)|fire|hop
  if et==2:
   if shot and sy<py-20 and abs(shot-sx)<48:
    return steer(sx,(80 if shot>sx else 200),tol=6)|fire|1
   return steer(sx,max(50,min(240,ex)),tol=3)|fire|1
  if et==4:return steer(sx,(80 if (tick//28)%2==0 else 180),tol=4)|fire|(32 if tick%45==0 else 0)
  if et and ey+36<py:return steer(sx,max(50,min(240,ex)),tol=3)|fire|1
  if et:
   aim=(ex-50) if ex>sx else (ex+36)
   return steer(sx,max(50,min(230,aim)),tol=5)|fire
  return steer(sx,200,tol=8)|fire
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
 if g=='rivet':return 0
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
