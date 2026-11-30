"""Serve the web player with the two headers a browser requires before a page may use threads.

Opened straight from disk the page works but stays single-threaded. Run this and open the printed address
to let the video processor run on its own thread: python3 tools/serve.py
"""
import argparse,functools,http.server
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
class Handler(http.server.SimpleHTTPRequestHandler):
 def end_headers(self):
  self.send_header('Cross-Origin-Opener-Policy','same-origin')
  self.send_header('Cross-Origin-Embedder-Policy','require-corp')
  self.send_header('Cache-Control','no-store')
  super().end_headers()
 def log_message(self,*args):pass
def main():
 p=argparse.ArgumentParser();p.add_argument('--port',type=int,default=8377);p.add_argument('--bind',default='127.0.0.1');a=p.parse_args()
 server=http.server.ThreadingHTTPServer((a.bind,a.port),functools.partial(Handler,directory=str(ROOT/'web')))
 print(f'Mercury Drive: http://{a.bind}:{a.port}/mercury-drive.html  (Ctrl+C to stop)',flush=True)
 try:server.serve_forever()
 except KeyboardInterrupt:pass
if __name__=='__main__':main()
