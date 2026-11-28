const fs=require('fs'),{createHash}=require('crypto');
(async()=>{
 const [wasm,game,inputs]=process.argv.slice(2);
 const {instance}=await WebAssembly.instantiate(fs.readFileSync(wasm),{});
 const m=instance.exports, rom=fs.readFileSync(game),mem=m.memory.buffer;
 new Uint8Array(mem,m.md_cart_ptr(),rom.length).set(rom);if(!m.md_load(rom.length))throw Error('load');
 const video=createHash('sha256'),pcm=createHash('sha256');
 for(const buttons of JSON.parse(inputs)){m.md_step(buttons);video.update(new Uint8Array(mem,m.md_video_ptr(),320*224*4));pcm.update(new Uint8Array(mem,m.md_audio_ptr(),800*2*4))}
 console.log(JSON.stringify({video:video.digest('hex'),pcm:pcm.digest('hex')}));
})().catch(e=>{console.error(e);process.exitCode=1});
