const fs = require('fs');
const html = fs.readFileSync('gongcheng.html', 'utf8');

const loginBody = html.match(/function doLogin\(\)\{([\s\S]*?)\n\}/)?.[1] || '';
if (!loginBody.includes('openFileManager()')) {
  throw new Error('登录成功后未打开文件管理页面');
}

if (!/<section id="pgSvc" class="page active">/.test(html)) {
  throw new Error('主应用默认页面不是文件管理');
}
if (/<section id="pgDeploy" class="page active">/.test(html)) {
  throw new Error('部署系统仍被标记为默认 active 页面');
}
const fileManagerBody = html.match(/function openFileManager\(\)\{([\s\S]*?)\n\}/)?.[1] || '';
if (!fileManagerBody.includes("switchSvcTab('upload'")) {
  throw new Error('文件管理默认内容未切换到文件上传/浏览面板');
}

console.log('login defaults to file management');
