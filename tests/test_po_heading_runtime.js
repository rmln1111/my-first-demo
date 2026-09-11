const { spawn } = require('child_process');
const fs = require('fs');
const path = require('path');

const chrome = 'C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe';
const source = fs.readFileSync(path.join(__dirname, '..', 'PO_Product.html'), 'utf8');
const style = source.match(/<style id="shared-page-heading-style">([\s\S]*?)<\/style>/)?.[1];
const script = source.match(/<script id="shared-page-heading-script">([\s\S]*?)<\/script>/)?.[1];
if (!style || !script) throw new Error('Shared page heading production code was not found');
const seedToggle = '<button class="auth-sidebar-toggle"><svg></svg></button>';
const fixtureHtml = `<!doctype html><style>:root{--line:#e5eaf2}.auth-sidebar-toggle{width:28px;height:28px}</style><style>${style}</style>
<div id="po-main-heading">${seedToggle}<div><h1>生产授权</h1><p>选择待授权设备，完成出厂授权并同步至 WO 平台。</p></div></div>
<section id="company"><div class="head">${seedToggle}${seedToggle}<div><h1>企业额度</h1><p>管理生产企业的出厂授权额度。</p></div><div class="actions"></div></div></section>
<script>window.toggleSidebar=function(){};<\/script><script>${script}<\/script>`;
const fixture = 'data:text/html;charset=utf-8,' + encodeURIComponent(fixtureHtml);
const port = 9400 + Math.floor(Math.random() * 200);
const profile = path.join(__dirname, '..', `.chrome-heading-profile-${Date.now()}`);
const browser = spawn(chrome, [
  '--headless=new',
  '--disable-gpu',
  '--disable-software-rasterizer',
  '--disable-gpu-compositing',
  '--in-process-gpu',
  '--enable-unsafe-swiftshader',
  '--use-angle=swiftshader-webgl',
  '--no-first-run',
  '--remote-allow-origins=*',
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
      const target = targets.find(item => item.url.startsWith('data:text/html'));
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
    socket.addEventListener('error', () => reject(new Error('CDP socket failed: ' + target.webSocketDebuggerUrl + '\n' + browserErrors)), { once: true });
  });
  const value = await new Promise((resolve, reject) => {
    const timer = setTimeout(() => reject(new Error('CDP evaluation timed out\n' + browserErrors)), 15000);
    socket.addEventListener('message', async event => {
      const payload = typeof event.data === 'string' ? event.data : await event.data.text();
      const message = JSON.parse(payload);
      if (message.id !== 1) return;
      clearTimeout(timer);
      if (message.result.exceptionDetails) reject(new Error(message.result.exceptionDetails.text));
      else resolve(message.result.result.value);
    });
    socket.send(JSON.stringify({ id: 1, method: 'Runtime.evaluate', params: { expression, returnByValue: true } }));
  });
  socket.close();
  return value;
}

(async function () {
  try {
    const target = await waitForTarget();
    await new Promise(resolve => setTimeout(resolve, 1200));
    const result = await evaluate(target, `(() => {
      const style = element => {
        const computed = getComputedStyle(element);
        return {
          fontSize: computed.fontSize,
          fontWeight: computed.fontWeight,
          lineHeight: computed.lineHeight,
          color: computed.color,
          marginBottom: computed.marginBottom
        };
      };
      const measure = heading => {
        const title = heading.querySelector('h1');
        const description = heading.querySelector('p');
        const titleRect = title.getBoundingClientRect();
        const descriptionRect = description.getBoundingClientRect();
        return {
          toggleCount: heading.querySelectorAll('.auth-sidebar-toggle').length,
          titleStyle: style(title),
          descriptionStyle: style(description),
          vertical: descriptionRect.top >= titleRect.bottom,
          titleLeft: Math.round(titleRect.left),
          descriptionLeft: Math.round(descriptionRect.left)
        };
      };
      const homeHeading = document.getElementById('po-main-heading');
      const companyHeading = document.querySelector('#company .head');
      return { home: measure(homeHeading), company: measure(companyHeading) };
    })()`);

    const failures = [];
    if (result.home.toggleCount !== 1) failures.push(`production toggle count ${result.home.toggleCount}`);
    if (result.company.toggleCount !== 1) failures.push(`company toggle count ${result.company.toggleCount}`);
    if (JSON.stringify(result.home.titleStyle) !== JSON.stringify(result.company.titleStyle)) failures.push('title computed styles differ');
    if (JSON.stringify(result.home.descriptionStyle) !== JSON.stringify(result.company.descriptionStyle)) failures.push('description computed styles differ');
    if (!result.home.vertical || !result.company.vertical) failures.push('title and description are not vertically stacked');
    if (result.home.titleLeft !== result.home.descriptionLeft || result.company.titleLeft !== result.company.descriptionLeft) failures.push('title and description left edges differ');
    console.log(JSON.stringify(result, null, 2));
    if (failures.length) {
      console.error('FAIL: ' + failures.join('; '));
      process.exitCode = 1;
    } else {
      console.log('PASS: production and company headings render identically');
    }
  } finally {
    browser.kill();
  }
})().catch(error => {
  console.error(error.stack || error);
  browser.kill();
  process.exitCode = 1;
});
