const fs = require('node:fs');
const html = fs.readFileSync('gongcheng.html', 'utf8');
if (!html.includes('openOpsConsole()')) throw new Error('登录后未进入服务器运维页');
if (!html.includes('查看资源占用、检测服务状态')) throw new Error('运维页说明缺失');
console.log('login defaults to operations console');
