const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const { spawn } = require('node:child_process');
const { pathToFileURL } = require('node:url');

const profile = path.resolve(`.chrome-ops-check-${process.pid}`);
const browser = spawn('C:/Program Files/Google/Chrome/Application/chrome.exe', [
  '--headless=new', '--disable-gpu', '--no-first-run', '--remote-allow-origins=*',
  '--remote-debugging-port=9541', `--user-data-dir=${profile}`, 'about:blank'
], { stdio: 'ignore', windowsHide: true });
const delay = ms => new Promise(resolve => setTimeout(resolve, ms));

(async () => {
  let socket;
  try {
    let target;
    for (let i = 0; i < 50; i++) {
      try { target = (await (await fetch('http://127.0.0.1:9541/json/list')).json()).find(t => t.type === 'page'); } catch {}
      if (target) break;
      await delay(100);
    }
    assert.ok(target, 'Chrome should start');
    socket = new WebSocket(target.webSocketDebuggerUrl);
    await new Promise(resolve => socket.addEventListener('open', resolve, { once: true }));
    let sequence = 0;
    const pending = new Map(), errors = [];
    socket.addEventListener('message', event => {
      const message = JSON.parse(event.data);
      if (message.id) { pending.get(message.id)?.(message); pending.delete(message.id); }
      if (message.method === 'Runtime.exceptionThrown') errors.push(message.params.exceptionDetails.text);
    });
    const call = (method, params = {}) => new Promise((resolve, reject) => {
      const id = ++sequence;
      const timeout = setTimeout(() => reject(Error(`CDP timeout: ${method}`)), 5000);
      pending.set(id, message => { clearTimeout(timeout); message.error ? reject(Error(message.error.message)) : resolve(message.result); });
      socket.send(JSON.stringify({ id, method, params }));
    });
    const evaluate = async expression => {
      const result = await call('Runtime.evaluate', { expression, returnByValue: true, awaitPromise: true });
      if (result.exceptionDetails) throw Error(result.exceptionDetails.exception?.description || result.exceptionDetails.text);
      return result.result.value;
    };
    await call('Runtime.enable');
    await call('Page.enable');
    await call('Emulation.setDeviceMetricsOverride', { width: 1440, height: 1000, deviceScaleFactor: 1, mobile: false });
    await call('Page.navigate', { url: pathToFileURL(path.resolve('gongcheng.html')).href });
    await delay(500);
    assert.equal(await evaluate(`document.querySelectorAll('[contenteditable="true"], #commandInput').length`), 0, 'default page must not initialize a command window');
    await evaluate(`document.querySelector('.srvCard .btn.primary').click()`);
    assert.equal(await evaluate(`document.querySelector('.page.active').id`), 'pgSvc');
    assert.equal(await evaluate(`document.querySelectorAll('.service-card').length`), 3);
    assert.equal(await evaluate(`document.querySelectorAll('.ops-stat').length`), 4);
    assert.match(await evaluate(`document.getElementById('opsConsole').innerText`), /上海智慧云-01/);
    assert.match(await evaluate(`document.getElementById('service-card-saas').innerText`), /异常/);
    await evaluate(`window.confirm=()=>false; document.querySelector('#service-card-saas [data-action="restart"]').click()`);
    assert.match(await evaluate(`document.querySelector('#service-card-saas .service-status').innerText`), /异常/, 'cancel leaves state unchanged');
    await evaluate(`window.confirm=()=>true; document.querySelector('#service-card-saas [data-action="restart"]').click(); refreshOpsConsole()`);
    assert.match(await evaluate(`document.querySelector('#service-card-saas .service-status').innerText`), /重启中/, 'refresh must preserve pending restart');
    assert.equal(await evaluate(`document.querySelector('#service-card-saas [data-action="restart"]').disabled`), true);
    await delay(1400);
    assert.match(await evaluate(`document.querySelector('#service-card-saas .service-status').innerText`), /运行正常/);
    await call('Browser.setDownloadBehavior', { behavior: 'allow', downloadPath: profile });
    await evaluate(`document.querySelector('#service-card-saas .service-actions .btn:last-child').click()`);
    let filename;
    for (let i = 0; i < 30; i++) {
      filename = fs.readdirSync(profile).find(name => name.endsWith('.log'));
      if (filename) break;
      await delay(100);
    }
    assert.ok(filename, 'browser should save the downloaded log');
    const log = { filename, text: fs.readFileSync(path.join(profile, filename), 'utf8') };
    assert.match(log.text, /上海智慧云-01/);
    assert.match(log.text, /SaaS/);
    assert.match(log.text, /重启/);
    assert.match(log.text, /模拟|演示/);
    assert.match(log.filename, /saas.*\.log$/);
    await evaluate(`document.querySelector('#service-card-nginx [data-action="restart"]').click(); page('pgLog',document.querySelectorAll('.nav-new button')[2]); logout(); pickSrv(1)`);
    assert.equal(await evaluate(`document.querySelector('.page.active').id`), 'pgSvc', 'reconnect always opens operations');
    assert.match(await evaluate(`document.querySelector('#service-card-saas .service-status').innerText`), /异常/, 'servers have independent state');
    await delay(1400);
    assert.match(await evaluate(`document.getElementById('opsConsole').innerText`), /深圳私有区-01/);
    await evaluate(`logout(); pickSrv(0)`);
    assert.match(await evaluate(`document.querySelector('#service-card-saas .service-status').innerText`), /运行正常/, 'reconnect preserves this server state');
    fs.writeFileSync(path.join(profile, 'ops-desktop.png'), Buffer.from((await call('Page.captureScreenshot', { format: 'png' })).data, 'base64'));
    await call('Emulation.setDeviceMetricsOverride', { width: 780, height: 1000, deviceScaleFactor: 1, mobile: false });
    assert.equal(await evaluate(`document.documentElement.scrollWidth <= innerWidth`), true, 'narrow layout has no horizontal overflow');
    fs.writeFileSync(path.join(profile, 'ops-narrow.png'), Buffer.from((await call('Page.captureScreenshot', { format: 'png' })).data, 'base64'));
    await evaluate(`openFileManager()`);
    assert.equal(await evaluate(`document.querySelectorAll('[contenteditable="true"], #commandInput').length`), 0, 'legacy file view must not expose a terminal');
    await evaluate(`document.querySelector('[data-file="gateway.conf"]').click()`);
    assert.match(await evaluate(`document.getElementById('fileContent').innerText`), /listen 8088/);
    await evaluate(`openCommandWindow();switchSvcTab('terminal')`);
    assert.equal(await evaluate(`document.querySelectorAll('[contenteditable="true"], #commandInput').length`), 0, 'legacy command entry stays closed');
    assert.deepEqual(errors, [], 'no browser exceptions');
    console.log('PASS: operations entry, resources, service health, restart/cancel/refresh, per-server state, contextual log download, navigation and narrow layout');
    console.log(`Screenshots: ${profile}`);
  } finally {
    socket?.close();
    browser.kill();
  }
})().catch(error => { console.error(error); process.exitCode = 1; });
