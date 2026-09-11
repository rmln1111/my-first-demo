const { spawn } = require('child_process');
const path = require('path');

const chrome = 'C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe';
const fixture = 'file:///' + path.join(__dirname, 'network_scope_runtime.html').replace(/\\/g, '/');
const port = 9333;
const profile = path.join(__dirname, '..', '.chrome-cdp-profile');
const browser = spawn(chrome, [
  '--headless=new',
  '--disable-gpu',
  '--no-first-run',
  '--allow-file-access-from-files',
  `--remote-debugging-port=${port}`,
  `--user-data-dir=${profile}`,
  fixture
], { stdio: ['ignore', 'ignore', 'pipe'] });

let browserErrors = '';
browser.stderr.on('data', chunk => { browserErrors += chunk; });

async function waitForTarget() {
  for (let attempt = 0; attempt < 50; attempt += 1) {
    try {
      const targets = await fetch(`http://127.0.0.1:${port}/json/list`).then(response => response.json());
      const target = targets.find(item => item.url.includes('network_scope_runtime.html'));
      if (target) return target;
    } catch (_) {}
    await new Promise(resolve => setTimeout(resolve, 100));
  }
  throw new Error('Chrome target did not start\n' + browserErrors);
}

async function evaluate(target, expression) {
  const socket = new WebSocket(target.webSocketDebuggerUrl);
  await new Promise((resolve, reject) => {
    socket.addEventListener('open', resolve, { once: true });
    socket.addEventListener('error', reject, { once: true });
  });
  const result = await new Promise((resolve, reject) => {
    const timer = setTimeout(() => reject(new Error('CDP evaluation timed out')), 3000);
    socket.addEventListener('message', event => {
      const message = JSON.parse(event.data);
      if (message.id !== 1) return;
      clearTimeout(timer);
      resolve(message.result.result.value);
    });
    socket.send(JSON.stringify({ id: 1, method: 'Runtime.evaluate', params: { expression, returnByValue: true } }));
  });
  socket.close();
  return result;
}

(async function(){
  try {
    const target = await waitForTarget();
    await new Promise(resolve => setTimeout(resolve, 1200));
    const result = await evaluate(target, `(() => {
      const output=document.getElementById('result');
      const frame=document.getElementById('fixture');
      return {
        result: output && output.textContent,
        otherCount: output && output.dataset.otherCount,
        currentCount: output && output.dataset.currentCount,
        bound: frame && frame.contentDocument.getElementById('currentNetworkSearch')?.dataset.finalRefreshBound,
        deviceRows: frame && frame.contentDocument.querySelectorAll('#deviceRows tr .deviceCheck').length
      };
    })()`);
    console.log(JSON.stringify(result));
    if (!result || result.result !== 'PASS') process.exitCode = 1;
  } finally {
    browser.kill();
  }
})().catch(error => {
  console.error(error.stack || error);
  browser.kill();
  process.exitCode = 1;
});
