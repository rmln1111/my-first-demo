const {spawn}=require('node:child_process');
const path=require('node:path');
const {pathToFileURL}=require('node:url');
const browser=spawn('C:/Program Files/Google/Chrome/Application/chrome.exe', ['--headless=new','--disable-gpu','--no-first-run','--remote-allow-origins=*','--remote-debugging-port=9537',`--user-data-dir=${path.resolve('.chrome-gongcheng-check')}`,'about:blank'], {stdio:'ignore'});
const delay=ms=>new Promise(r=>setTimeout(r,ms));
(async()=>{let socket;
try{
 let target;
 for(let i=0;i<50;i++){try{target=(await (await fetch('http://127.0.0.1:9537/json/list')).json()).find(t=>t.type==='page');if(target)break;}catch{}await delay(100);}
 if(!target)throw Error('Chrome did not start');
 socket=new WebSocket(target.webSocketDebuggerUrl);await new Promise(r=>socket.addEventListener('open',r,{once:true}));
 let seq=0;const pending=new Map(), errors=[];
 socket.addEventListener('message',e=>{const m=JSON.parse(e.data);if(m.id){pending.get(m.id)?.(m);pending.delete(m.id);}if(m.method==='Runtime.exceptionThrown')errors.push(m.params.exceptionDetails.exception?.description||m.params.exceptionDetails.text);});
 const call=(method,params={})=>new Promise(r=>{const id=++seq;pending.set(id,r);socket.send(JSON.stringify({id,method,params}));});
 await call('Runtime.enable');await call('Page.enable');
 await call('Page.navigate',{url:pathToFileURL(path.resolve('gongcheng.html')).href});await delay(800);
 const evaluate=async expression=>(await call('Runtime.evaluate',{expression,returnByValue:true})).result;
 console.log('initial',JSON.stringify(await evaluate(`({title:document.title,cards:document.querySelectorAll('.srvCard').length,body:document.body.innerText.slice(0,350),visible:document.getElementById('stageSelect').getBoundingClientRect().height})`)));
 console.log('login',JSON.stringify(await evaluate(`(()=>{pickSrv(0);lgPwd.value='test';doLogin();return {app:document.getElementById('stageApp')?.className,files:document.querySelectorAll('[data-file]').length,visible:document.getElementById('stageApp').getBoundingClientRect().height}})()`)));
 console.log('handlers',JSON.stringify(await evaluate(`(()=>{const bad=[];for(const e of document.querySelectorAll('*'))for(const a of e.attributes)if(a.name.startsWith('on'))try{new Function(a.value)}catch(x){bad.push([a.value,x.message])}return bad})()`)));
 console.log('errors',JSON.stringify(errors));
}catch(e){console.error(e);process.exitCode=1;}finally{socket?.close();browser.kill();}
})();
