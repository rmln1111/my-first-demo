const fs = require('fs');

const html = fs.readFileSync('gongcheng.html', 'utf8');
const terminal = html.match(/<div class="svc-pane hidden" id="svc-terminal">([\s\S]*?)<\/div><\/div><\/div>/)?.[1] || '';

if (terminal.includes('>执行</button>')) throw new Error('命令窗口仍显示执行按钮');
if (!terminal.includes('id="terminalHint"')) throw new Error('命令提示未放在输入框下方');
if (!terminal.includes("onkeydown=\"if(event.key==='Enter')runCommand()\"")) throw new Error('回车执行行为缺失');
if (!html.includes('terminalHint.textContent')) throw new Error('命令提示内容未初始化');
if (!html.includes('page(\'pgSvc\',document.querySelector(\'.nav-new button\'));openCommandWindow()')) throw new Error('页面加载后未直接打开命令窗口');
if (!html.includes('commandInput.focus()')) throw new Error('命令输入框未自动聚焦');

console.log('terminal command UI requirements present');
