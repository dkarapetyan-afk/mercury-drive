"""Exercise the offline multi-system file with Chromium across Genesis, Sega CD, 32X, and Saturn."""
import argparse,json,tempfile
from pathlib import Path
from playwright.sync_api import sync_playwright
ROOT=Path(__file__).resolve().parents[1]
GAMES=[('apex','.bin',138),('relay','.bin',51),('prism','.bin',144),
       ('solaris','.iso',148),('chrono','.iso',148),
       ('spire','.32x',148),('helios','.32x',148),
       ('radiant','.iso',144),('panzer','.iso',144),('knockout','.iso',136)]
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
  report={'browser':browser.version,'games':{}}
  for g,ext,start_px in GAMES:
   page.locator(f'[data-cart="{g}"]').click();page.locator('#play').click()
   page.wait_for_function("document.getElementById('status').textContent==='Running'")
   page.keyboard.down('ArrowRight');page.keyboard.down('x')
   page.wait_for_function('debug[22]>30')
   page.keyboard.up('ArrowRight');page.keyboard.up('x')
   pos=page.evaluate('((new Uint32Array(core.memory.buffer, core.md_debug_ptr()))[0x110]<<8) + (new Uint32Array(core.memory.buffer,core.md_debug_ptr()))[0x111]')
   assert pos>start_px,(g,pos,start_px)
   page.locator('#play').click();paused=page.evaluate('debug[22]');page.wait_for_timeout(80);assert page.evaluate('debug[22]')==paused
   with page.expect_download() as info:page.locator('#download').click()
   dl=info.value
   with tempfile.TemporaryDirectory() as tmp:
    path=Path(tmp)/(g+ext);dl.save_as(path);assert path.read_bytes()==(ROOT/'roms'/(g+ext)).read_bytes(),(g,dl.suggested_filename)
   page.locator('#reset').click();assert page.locator('#status').inner_text()=='Ready'
   report['games'][g]={'extension':ext,'move_right_x':pos,'pause_reset':True,'download_matches_rom':True}
  page.locator('#sound').click();assert page.locator('#sound').inner_text()=='Sound off'
  page.locator('#sound').click();assert page.locator('#sound').inner_text()=='Sound on'
  for sample in ('relay.bin','solaris.iso','helios.32x','radiant.iso'):
   page.locator('#file').set_input_files(str(ROOT/'roms'/sample))
   page.wait_for_function(f"document.querySelector('h1').textContent==='{sample}'")
   page.locator('#play').click();page.wait_for_function('debug[22]>25');page.locator('#play').click()
  report['local_rom_load']=['relay.bin','solaris.iso','helios.32x','radiant.iso'];report['web_audio']=page.evaluate('observedAudio')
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
  report['touch_2_buttons']=True;report['network_requests']=remote;report['page_errors']=errors
  assert not errors and not remote
  browser.close();return report
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--chromium');p.add_argument('--screenshot');a=p.parse_args()
 r=run(a.chromium,a.screenshot);(ROOT/'tests'/'browser-results.json').write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r,indent=2))
