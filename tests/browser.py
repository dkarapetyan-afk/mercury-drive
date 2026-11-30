"""Exercise the offline multi-system file with Chromium: every title of the Library on its machine, then archives of other kinds."""
import argparse,json,struct,sys,tempfile,zipfile,zlib
from pathlib import Path
from playwright.sync_api import sync_playwright
ROOT=Path(__file__).resolve().parents[1]
GAMES=[('apex','.bin',138),('relay','.bin',51),('prism','.bin',144),
       ('solaris','.iso',148),('chrono','.iso',148),
       ('spire','.32x',148),('helios','.32x',148),
       ('radiant','.iso',144),('panzer','.iso',144),('knockout','.iso',136),('rivet','.iso',80)]
MACHINE={'apex':0,'relay':0,'prism':0,'solaris':1,'chrono':1,'spire':2,'helios':2,'radiant':3,'panzer':3,'knockout':3,'rivet':3}
# The titles of the later machines: where each keeps what the player steers (an expression over the core's cells, see
# tests/verify_demos.py), the value it must pass once Right has been held, and the machine it must be taken for.
LATER=[('halo','.iso','cells[0x3d0003]|0',10,4),('kelp','.gg','cells[0x21007]',112,5),('lantern','.iso','(cells[0x330006]<<8)+cells[0x330007]',170,6),
       ('mesa','.sfc','cells[0x230012]+(cells[0x230013]<<8)',520,7),('gyro','.gba','cells[0x240003]',5,8)]
SEGA_POS='((new Uint32Array(core.memory.buffer, core.md_debug_ptr()))[0x110]<<8) + (new Uint32Array(core.memory.buffer,core.md_debug_ptr()))[0x111]'
def neo_cart(folder,damaged):
 """A tiny Neo Geo cartridge as an archive of ROM chips, made here: a program (stored with its byte pairs swapped, as
 most dumps are) that puts one red character on the text layer, that character, and empty Z80, sample and sprite chips.
 With `damaged` one chip's checksum in the archive is wrong, as in a real archive seen. Returns the path and the chips."""
 prog=bytearray(b'\xff'*0x100000);prog[0:8]=bytes.fromhex('0010f30000c00402')
 for v in range(2,64):prog[v*4:v*4+4]=bytes.fromhex('00c00438' if 25<=v<=27 else '00c00426')
 prog[0x100:0x116]=b'NEO-GEO\0'+bytes.fromhex('0999'+'00100000'+'00100000'+'0000'+'0000')
 for at in (0x122,0x128,0x12e,0x134):prog[at:at+6]=bytes.fromhex('4ef9000002f0')
 prog[0x122:0x128]=bytes.fromhex('4ef900000200');prog[0x2f0:0x2f2]=bytes.fromhex('4e75')
 code=bytes.fromhex('4a390010fdae'+'6606'+'4ef900c00444'+'33fc0f0000400022'+'33fc800000401ffe'+'33fc70a5003c0000'+'33fc1041003c0002'+'60fe')
 prog[0x200:0x200+len(code)]=code;prog[0::2],prog[1::2]=prog[1::2],prog[0::2]
 chars=bytearray(0x20000)
 for l in range(4):chars[0x41*32+16+l]=0x11;chars[0x41*32+24+l]=0x11
 z80=bytearray(0x10000);z80[0:2]=b'\x18\xfe';z80[0x66:0x68]=b'\xed\x45'
 chips={'T_P1.ROM':bytes(prog),'t_s1.rom':bytes(chars),'t_m1.rom':bytes(z80),'t_v1.rom':bytes(0x10000),'t_c1.rom':bytes(range(256))*0x200,'t_c2.rom':bytes(range(255,-1,-1))*0x200}
 path=Path(folder)/('neo-damaged.zip' if damaged else 'neo.zip')
 with zipfile.ZipFile(path,'w',zipfile.ZIP_DEFLATED) as z:
  for k,v in chips.items():z.writestr(k,v)
 if damaged:
  raw=bytearray(path.read_bytes());at=raw.rfind(b'PK\x01\x02',0,raw.rfind(b't_c2.rom'));raw[at+16]^=0x5a;path.write_bytes(bytes(raw))
 return path,chips
def gba_zip(folder):
 """A tiny Game Boy Advance cartridge made here (it switches to the 15-bit bitmap mode and makes the top left pixel red), in an
 archive written by hand so that stray bytes follow the member's compressed data inside its stated size, as in real archives seen:
 other unzippers stop at the data's own end mark, and the page must too."""
 rom=bytearray(4096);rom[0:4]=bytes.fromhex('2e0000ea');rom[0xa0:0xac]=b'PAGETEST\0\0\0\0';rom[0xb2]=0x96
 rom[0xc0:0xe0]=b''.join(struct.pack('<I',w) for w in (0xe3a00301,0xe3a01b01,0xe2811003,0xe1c010b0,0xe3a00406,0xe3a0101f,0xe1c010b0,0xeafffffe))
 rom[0xbd]=(-(sum(rom[0xa0:0xbd])+0x19))&0xff
 c=zlib.compressobj(9,zlib.DEFLATED,-15);packed=c.compress(bytes(rom))+c.flush()+b'stray bytes after the end of the data'*7;name=b'tiny.gba'
 head=struct.pack('<IHHHHHIIIHH',0x04034b50,20,0,8,0,0,zlib.crc32(bytes(rom)),len(packed),len(rom),len(name),0)+name
 central=struct.pack('<IHHHHHHIIIHHHHHII',0x02014b50,20,20,0,8,0,0,zlib.crc32(bytes(rom)),len(packed),len(rom),len(name),0,0,0,0,0,0)+name
 end=struct.pack('<IHHHHIIH',0x06054b50,0,0,1,1,len(central),len(head)+len(packed),0)
 path=Path(folder)/'tiny-gba.zip';path.write_bytes(head+packed+central+end);return path
def snes_zip(folder):
 """A tiny Super NES cartridge made here (it makes the backdrop green and switches the screen on at full brightness), with a
 copier's 512-byte header in front of it as old dumps have, in an archive."""
 sys.path.insert(0,str(ROOT/'tests'));import verify_snes_video as sv
 b=sv.Build()
 for a,v in ((0x2100,0x80),(0x2121,0),(0x2122,0xe0),(0x2122,0x03),(0x212c,0),(0x2100,0x0f)):b.w(a,v)
 b.script.append((0xfffe,0));rom=b.image();path=Path(folder)/'tiny-snes.zip'
 with zipfile.ZipFile(path,'w',zipfile.ZIP_DEFLATED) as z:z.writestr('tiny.smc',bytes(512)+rom)
 return path
def run(browser_path=None,screen=None):
 with sync_playwright() as p:
  browser=p.chromium.launch(executable_path=browser_path,headless=True,args=['--no-sandbox','--disable-dev-shm-usage'])
  c=browser.new_context(viewport={'width':1280,'height':900},offline=True,accept_downloads=True)
  page=c.new_page();errors=[];remote=[]
  page.on('pageerror',lambda e:errors.append(str(e)))
  page.on('request',lambda req:remote.append(req.url) if req.url.startswith(('http:','https:')) else None)
  page.add_init_script('''window.observedAudio={count:0,peak:0,delta:0};const start=AudioBufferSourceNode.prototype.start;
    AudioBufferSourceNode.prototype.start=function(...args){const b=this.buffer;if(b&&b.numberOfChannels===2){const l=b.getChannelData(0),r=b.getChannelData(1);
      for(let i=0;i<l.length;i+=4){observedAudio.peak=Math.max(observedAudio.peak,Math.abs(l[i]));observedAudio.delta=Math.max(observedAudio.delta,Math.abs(l[i]-r[i]))}
      observedAudio.count++}return start.apply(this,args)};''')
  page.goto((ROOT/'web'/'mercury-drive.html').as_uri());page.wait_for_selector('#play:enabled',timeout=15000)
  if screen:page.screenshot(path=screen)
  report={'browser':browser.version,'games':{}};machines=set()
  assert page.locator('.cart').count()==len(GAMES)+len(LATER),page.locator('.cart').count()
  for g,ext,where,start_px,machine in [(g,ext,SEGA_POS,px,MACHINE[g]) for g,ext,px in GAMES]+LATER:
   page.locator(f'[data-cart="{g}"]').click()
   seen=page.evaluate("({mode:debug[55],label:document.getElementById('hw').textContent,notice:document.getElementById('notice').textContent})")
   assert seen['mode']==machine and seen['label']==page.evaluate('hwLabels[%d]'%machine) and seen['notice']=='',(g,seen)
   machines.add(seen['mode']);page.locator('#play').click()
   page.wait_for_function("document.getElementById('status').textContent==='Running'")
   page.keyboard.down('ArrowRight');page.keyboard.down('x')
   page.wait_for_function('debug[22]>30')
   page.keyboard.up('ArrowRight');page.keyboard.up('x')
   pos=page.evaluate(where)
   if g=='apex':      # of two opposite arrows held together the page gives the core the one pressed last, and a pad held both ways some other way is neither
    held=[]
    for act,key in (('down','ArrowLeft'),('down','ArrowRight'),('up','ArrowRight'),('down','ArrowUp'),('down','ArrowDown'),('up','ArrowUp'),('up','ArrowLeft'),('up','ArrowDown')):
     getattr(page.keyboard,act)(key);held.append(page.evaluate('pad()&15'))
    assert held==[4,8,4,5,6,6,2,0],held
    assert page.evaluate('(()=>{const was=playing;playing=false;core.md_step(15|64);const v=debug[30];playing=was;return v})()')==64
   assert pos>start_px and page.evaluate('debug[19]')==0,(g,pos,start_px)
   page.locator('#play').click();paused=page.evaluate('debug[22]');page.wait_for_timeout(80);assert page.evaluate('debug[22]')==paused
   with page.expect_download() as info:page.locator('#download').click()
   dl=info.value
   with tempfile.TemporaryDirectory() as tmp:
    path=Path(tmp)/(g+ext);dl.save_as(path);assert path.read_bytes()==(ROOT/'roms'/(g+ext)).read_bytes(),(g,dl.suggested_filename)
   page.locator('#reset').click();assert page.locator('#status').inner_text()=='Ready'
   report['games'][g]={'extension':ext,'machine':seen['label'],'move_right_x':pos,'pause_reset':True,'download_matches_rom':True}
  # every machine the page can name has a title of its own in the Library
  assert machines==set(range(page.evaluate('hwLabels.length'))),sorted(machines)
  report['every_machine_has_a_library_title']=sorted(machines)
  page.locator('#sound').click();assert page.locator('#sound').inner_text()=='Sound off'
  page.locator('#sound').click();assert page.locator('#sound').inner_text()=='Sound on'
  for sample in ('relay.bin','solaris.iso','helios.32x','radiant.iso'):
   page.locator('#file').set_input_files(str(ROOT/'roms'/sample))
   page.wait_for_function(f"document.querySelector('h1').textContent==='{sample}'")
   page.locator('#play').click();page.wait_for_function('debug[22]>25');page.locator('#play').click()
  report['local_rom_load']=['relay.bin','solaris.iso','helios.32x','radiant.iso'];report['web_audio']=page.evaluate('observedAudio')
  # A Neo Geo cartridge given as an archive of ROM chips: the page must build the same image as tools/machine.py does,
  # show the cartridge machine's label and the program's character, and say so when a chip's checksum is wrong.
  sys.path.insert(0,str(ROOT/'tools'));from machine import neogeo_cart_image
  with tempfile.TemporaryDirectory() as tmp:
   # the Game Boy Advance cartridge goes first: its picture is 160 lines high, and the cartridge loaded after it through the large-image path is 224, which the page once got wrong
   path=gba_zip(tmp);page.locator('#file').set_input_files(str(path));page.wait_for_function(f"document.querySelector('h1').textContent==='{path.name}'&&document.getElementById('status').textContent==='Ready'")
   gba=page.evaluate("""()=>{for(let i=0;i<4;i++)step(0);const v=new Uint32Array(core.memory.buffer,core.md_picture_ptr(),320*160);
     return{mode:debug[55],size:[debug[23],debug[63]],label:document.getElementById('hw').textContent,notice:document.getElementById('notice').textContent,px:[v[0]&0xffffff,v[1]&0xffffff]}}""")
   assert gba['mode']==8 and gba['size']==[240,160] and gba['label'].startswith('GAME BOY ADVANCE') and gba['px']==[0x0000ff,0] and gba['notice']=='',gba
   report['game_boy_advance_archive_with_stray_bytes']={'loaded':True,'picture_size':gba['size'],'label':gba['label'],'program_ran':True}
   # a Super NES cartridge with a copier's header: the header is dropped, the machine is named, its program runs and the picture is 256 by 224
   path=snes_zip(tmp);page.locator('#file').set_input_files(str(path));page.wait_for_function(f"document.querySelector('h1').textContent==='{path.name}'&&document.getElementById('status').textContent==='Ready'")
   snes=page.evaluate("""()=>{for(let i=0;i<8;i++)step(0);const v=new Uint32Array(core.memory.buffer,core.md_picture_ptr(),320*224);
     return{mode:debug[55],size:[debug[23],debug[63]||224],label:document.getElementById('hw').textContent,notice:document.getElementById('notice').textContent,px:[v[0]&0xffffff,v[255+223*320]&0xffffff]}}""")
   assert snes['mode']==7 and snes['size']==[256,224] and snes['label'].startswith('SUPER NES') and snes['px']==[0x00ff00,0x00ff00] and snes['notice']=='',snes
   report['super_nes_archive_with_copier_header']={'loaded':True,'picture_size':snes['size'],'label':snes['label'],'program_ran':True}
   seen=[]
   for damaged in (False,True):
    path,chips=neo_cart(tmp,damaged);want=neogeo_cart_image(chips)
    page.locator('#file').set_input_files(str(path));page.wait_for_function(f"document.querySelector('h1').textContent==='{path.name}'&&document.getElementById('status').textContent==='Ready'")
    got=page.evaluate("""()=>{for(let i=0;i<6;i++)step(0);const img=new Uint8Array(core.memory.buffer,currentLarge.ptr,currentLarge.bytesLen);
      return{bytes:img.length,crc:(crc32(0xffffffff,img)^0xffffffff)>>>0,label:document.getElementById('hw').textContent,notice:document.getElementById('notice').textContent,
       px:[40+24*320,44+24*320].map(i=>new Uint32Array(core.memory.buffer,core.md_video_ptr(),320*224)[i]&0xffffff)}}""")
    assert got['bytes']==len(want) and got['crc']==zlib.crc32(want),(got['bytes'],len(want),got['crc'],zlib.crc32(want))
    assert got['label'].startswith('NEO GEO ·') and got['px']==[0x0404f6,0],got
    assert ('t_c2.rom' in got['notice'] and 'damaged' in got['notice']) if damaged else got['notice']=='',got
    seen.append(got['crc'])
   page.locator('[data-cart="apex"]').click();page.wait_for_function("debug[55]===0")       # back to a Genesis title for what follows
   report['neo_geo_cartridge_archive']={'image_matches_python_loader':True,'bytes':got['bytes'],'label':got['label'],'character_pixel':True,'damaged_chip_reported_and_loaded':seen[0]==seen[1]}
  assert report['web_audio']['count']>25 and report['web_audio']['peak']>.015 and report['web_audio']['delta']>.015
  mobile=browser.new_context(viewport={'width':390,'height':800},is_mobile=True,has_touch=True,offline=True)
  tab=mobile.new_page();tab.goto((ROOT/'web'/'mercury-drive.html').as_uri());tab.wait_for_selector('#play:enabled')
  assert tab.locator('.touch').is_visible()
  tab.locator('#play').tap()
  cdp=mobile.new_cdp_session(tab)
  def mid(bit):
   b=tab.locator(f'[data-bit="{bit}"]').bounding_box()
   return {'x':b['x']+b['width']/2,'y':b['y']+b['height']/2,'id':bit+1}
  tab.locator('[data-bit="3"]').scroll_into_view_if_needed()
  cdp.send('Input.dispatchTouchEvent',{'type':'touchStart','touchPoints':[mid(3),mid(4)]})
  tab.wait_for_function('(pad() & 24) === 24')
  cdp.send('Input.dispatchTouchEvent',{'type':'touchEnd','touchPoints':[]})
  tab.wait_for_function('(pad() & 24) === 0')
  # Gamepad API: headless Chromium has no pad, so the page is given a made-up one and asked what it reads from it.
  gp=page.evaluate('''async()=>{
    const mk=(mapping,nb,axes)=>({id:'Test Pad (STANDARD GAMEPAD Vendor: 1234 Product: 5678)',index:1,connected:true,mapping,buttons:Array.from({length:nb},()=>({pressed:false,value:0})),axes});
    let fake=mk('standard',17,[0,0,0,0]);Object.defineProperty(navigator,'getGamepads',{value:()=>[null,fake],configurable:true});
    const out={before:document.getElementById('gp').textContent};window.dispatchEvent(new Event('gamepadconnected'));out.after=document.getElementById('gp').textContent;
    const press=(i,hw)=>{fake.buttons[i].pressed=true;const v=gamepadBits(hw);fake.buttons[i].pressed=false;return v};
    out.sega=Array.from({length:16},(_,i)=>press(i,0));out.sony=Array.from({length:16},(_,i)=>press(i,4));out.gba=Array.from({length:16},(_,i)=>press(i,8));out.snes=Array.from({length:16},(_,i)=>press(i,7));
    const stick=(x,y)=>{fake.axes[0]=x;fake.axes[1]=y;const v=gamepadBits(0);fake.axes[0]=fake.axes[1]=0;return v};
    out.stick=[stick(-1,0),stick(1,0),stick(0,-1),stick(0,1),stick(.3,-.3),stick(.8,.8)];
    fake.buttons[6].value=.9;out.trigger=gamepadBits(4);fake.buttons[6].value=0;
    fake=mk('',12,[0,0,0,0,0,0,0,0,0,1.2857]);out.hatRest=gamepadBits(0);out.hat=[-1,-.7143,-.4286,-.1429,.1429,.4286,.7143,1].map(h=>{fake.axes[9]=h;return gamepadBits(0)});
    fake=mk('',12,[0,0,0,0,0,0,-1,1]);out.hat2=gamepadBits(0);
    fake=mk('standard',17,[0,0,0,0]);fake.buttons[0].pressed=true;out.pad=pad();fake.buttons[0].pressed=false;
    if(playing)pause();fake.buttons[9].pressed=true;await new Promise(r=>setTimeout(r,700));out.started=playing;fake.buttons[9].pressed=false;if(playing)pause();
    // the set-up step: a pad with an odd layout (buttons numbered backwards, directions on a hat axis, a trigger on an axis that rests at -1)
    const nap=ms=>new Promise(r=>setTimeout(r,ms));fake=mk('',12,[0,0,0,0,0,-1,0,0,0,1.2857]);fake.id='Odd Pad';try{localStorage.removeItem('mercury-drive-pad:Odd Pad')}catch(e){}
    document.getElementById('gpset').click();await nap(120);
    const give=async f=>{f(true);await nap(110);f(false);await nap(110)};
    for(const h of [-1,.1429,.7143,-.4286])await give(on=>{fake.axes[9]=on?h:1.2857});                       // Up, Down, Left, Right on the hat
    for(const i of [11,10,9,8,7,6,5])await give(on=>{fake.buttons[i].pressed=on});                              // B, C, A, Start, X, Y, Z
    await give(on=>{fake.axes[5]=on?1:-1});                                                                    // L on an axis
    window.dispatchEvent(new KeyboardEvent('keydown',{code:'Escape'}));await nap(110);                          // R skipped
    await give(on=>{fake.buttons[0].pressed=on});await nap(120);                                               // Mode
    out.setupNote=document.getElementById('gp').textContent;out.stored=!!localStorage.getItem('mercury-drive-pad:Odd Pad');
    const one=f=>{f(true);const v=gamepadBits(0);f(false);return v};
    out.taught=[one(on=>{fake.axes[9]=on?-.7143:1.2857}),one(on=>{fake.buttons[11].pressed=on}),one(on=>{fake.buttons[8].pressed=on}),one(on=>{fake.axes[5]=on?1:-1}),one(on=>{fake.buttons[0].pressed=on}),one(on=>{fake.buttons[1].pressed=on})];
    document.getElementById('gpforget').click();out.forgot=!localStorage.getItem('mercury-drive-pad:Odd Pad');
    // a pad that says it is Sony's PS3 one but comes without a layout
    fake=mk('',17,[0,0,0,0]);fake.id='PLAYSTATION(R)3 Controller (Vendor: 054c Product: 0268)';out.ps3=[14,13,15,12,3,0,4,10].map(i=>{fake.buttons[i].pressed=true;const v=gamepadBits(4);fake.buttons[i].pressed=false;return v});
    Object.defineProperty(navigator,'getGamepads',{value:()=>[],configurable:true});window.dispatchEvent(new Event('gamepaddisconnected'));out.gone=document.getElementById('gp').textContent;return out}''')
  assert gp['stored'] and 'your set-up' in gp['setupNote'] and gp['taught']==[9,16,128,2048,8192,0] and gp['forgot'] and gp['ps3']==[16,32,64,256,128,8192,1,512],gp
  assert 'none seen' in gp['before'] and gp['after'].startswith('Gamepad: Test Pad.') and 'none seen' in gp['gone'],gp
  assert gp['sega']==[16,32,64,512,256,1024,2048,4096,8192,128,0,0,1,2,4,8] and gp['sony'][3:5]==[256,512] and gp['sony'][:3]==[16,32,64],gp
  assert gp['gba']==[64,16,64,16,2048,4096,2048,4096,8192,128,0,0,1,2,4,8],gp        # by position: bottom and left are B (the host's A), right and top are A, shoulders and triggers L and R
  assert gp['snes']==[16,32,64,256,2048,4096,2048,4096,8192,128,0,0,1,2,4,8],gp      # by position: bottom, right, left and top are B, A, Y and X (the host's B, C, A and X), shoulders and triggers L and R
  assert gp['stick']==[4,8,1,2,0,10] and gp['trigger']==2048 and gp['hatRest']==0 and gp['hat']==[1,9,8,10,2,6,4,5] and gp['hat2']==6 and gp['pad']&16 and gp['started'],gp
  # The picture of a connected pad beside the machine's own controller: what it says must be what the core is given.
  gv=page.evaluate('''async()=>{
    const nap=ms=>new Promise(r=>setTimeout(r,ms)),$$=q=>[...document.querySelectorAll('#gpdraw '+q)],fig=document.getElementById('gpview'),pick=document.getElementById('gphw');
    const mk=(id,mapping,nb,axes)=>({id,index:0,connected:true,mapping,buttons:Array.from({length:nb},()=>({pressed:false,value:0})),axes});
    let fake=null;Object.defineProperty(navigator,'getGamepads',{value:()=>[fake],configurable:true});
    const out={hidden:fig.hidden,machines:{}};const attach=g=>{fake=g;dispatchEvent(new Event(g?'gamepadconnected':'gamepaddisconnected'))};
    attach(mk('Xbox 360 Controller (XInput STANDARD GAMEPAD)','standard',17,[0,0,0,0]));out.shown=!fig.hidden;
    for(const hw of Object.keys(PADS)){pick.value=hw;pick.onchange({target:pick});const P=PADS[hw],bad=[];
      for(const e of $$('.gpb[data-k]')){const n=+e.dataset.k.slice(1);fake.buttons[n].pressed=true;gpLight();const bits=gamepadBits(+hw),label=e.querySelector('text').textContent,lit=$$('.gpc.on').map(x=>x.querySelector('text').textContent);fake.buttons[n].pressed=false;
        const want=P.b.filter(c=>c[0]&bits).map(c=>c[1]).concat([0,1,2,3].filter(i=>bits>>i&1).map(i=>gpDirs[i]));
        if(JSON.stringify([...lit].sort())!==JSON.stringify([...want].sort())||(want.length&&label!==want[0])||(!want.length&&label!==''))bad.push([e.dataset.k,label,want,lit])}
      out.machines[hw]={controls:$$('.gpc:not(.dir)').length,want:P.b.length,unreached:$$('.gpc.idle').length,lines:$$('.gpl').length,bad,heading:$$('.hd')[1].textContent===P.n}}
    // one control set by choosing it on the picture: the Genesis's A from the top button, on the Genesis only
    pick.value='0';pick.onchange({target:pick});const at=(n,hw)=>{fake.buttons[n].pressed=true;const v=gamepadBits(hw);fake.buttons[n].pressed=false;return v};
    out.before=[at(2,0),at(3,0),at(3,3)];$$('.gpc').find(e=>e.querySelector('text').textContent==='A').dispatchEvent(new MouseEvent('click',{bubbles:true}));await nap(100);
    out.asked=$$('[data-ask] text').map(e=>e.textContent);fake.buttons[3].pressed=true;await nap(120);fake.buttons[3].pressed=false;await nap(120);
    out.after=[at(2,0),at(3,0),at(3,1),at(3,3),at(0,0),at(12,0)];fake.axes[0]=-1;out.stick=gamepadBits(0);fake.axes[0]=0;
    out.kept=Object.keys(localStorage).filter(k=>k.startsWith('mercury-drive-pad:'));out.caption=document.getElementById('gpcap').textContent;
    document.getElementById('gpforget').click();out.forgotten=[at(2,0),at(3,0),Object.keys(localStorage).filter(k=>k.startsWith('mercury-drive-pad:')).length];
    // a pad whose layout the browser does not know is drawn by number, and its name is not taken for markup
    attach(mk('<b>Odd</b> USB Gamepad','',12,[0,0,0,0,0,0,0,0,0,1.2857]));pick.value='7';pick.onchange({target:pick});out.numbered=$$('.nm').some(e=>e.textContent==='button 11');out.markup=document.querySelectorAll('#gpview b').length;
    fake.axes[9]=-1;gpLight();out.hat=$$('.gpc.on text').map(e=>e.textContent);attach(null);out.gone=fig.hidden;pick.value='auto';pick.onchange({target:pick});return out}''')
  assert gv['hidden'] and gv['shown'] and gv['gone'] and set(gv['machines'])==set('0345678'),gv
  assert all(m['controls']==m['want'] and not m['unreached'] and not m['bad'] and m['lines']>=m['want'] and m['heading'] for m in gv['machines'].values()),gv['machines']
  assert gv['before']==[64,512,512] and gv['asked']==['A'] and gv['after']==[0,64,64,512,16,1] and gv['stick']==4 and len(gv['kept'])==1 and 'Your own set-up' in gv['caption'] and gv['forgotten']==[64,512,0],gv
  assert gv['numbered'] and gv['markup']==0 and gv['hat']==['▲'],gv
  report['gamepad']={'standard_layout_buttons':16,'game_boy_advance_layout':True,'stick_and_deadzone':True,'analog_trigger':True,'hat_switch_forms':2,'start_resumes':True,'indicator':True,'set_up_step_kept_and_forgotten':True,'ps3_pad_without_layout':True,'picture_beside_original_controllers':len(gv['machines']),'one_control_set_on_the_picture':True}
  report['touch_2_buttons']=True;report['network_requests']=remote;report['page_errors']=errors
  assert not errors and not remote
  browser.close();return report
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--chromium');p.add_argument('--screenshot');a=p.parse_args()
 r=run(a.chromium,a.screenshot);(ROOT/'tests'/'browser-results.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))
