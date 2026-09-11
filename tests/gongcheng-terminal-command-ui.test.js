const fs = require('node:fs');
const html = fs.readFileSync('gongcheng.html', 'utf8');
if (!html.includes('命令窗口未开放')) throw new Error('命令窗口未被收紧');
if (html.includes('id="commandInput"')) throw new Error('仍暴露命令输入框');
if (html.includes('contenteditable="true"')) throw new Error('仍暴露可编辑终端');
console.log('command window is restricted');
