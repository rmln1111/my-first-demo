const fs = require('node:fs');
const html = fs.readFileSync('gongcheng.html', 'utf8');
for (const text of ['服务器资源', 'Nacos', 'Nginx', 'SaaS 平台', '重启', '下载日志']) {
  if (!html.includes(text)) throw new Error(`缺少运维能力：${text}`);
}
for (const fn of ['renderOpsConsole', 'checkManagedService', 'restartManagedService', 'downloadManagedLog']) {
  if (!html.includes(`function ${fn}`)) throw new Error(`缺少运维交互函数：${fn}`);
}
console.log('operations management requirements present');
