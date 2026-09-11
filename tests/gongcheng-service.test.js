const fs = require('fs');
const html = fs.readFileSync('gongcheng.html', 'utf8');

for (const text of ['目标目录', '开始上传', '立即备份', '回退', '命令窗口', '下载日志']) {
  if (!html.includes(text)) throw new Error(`缺少登录后服务管理能力：${text}`);
}
for (const fn of ['switchSvcTab', 'handleFiles', 'startUpload', 'createBackup', 'runCommand', 'downloadServiceLog']) {
  if (!html.includes(`function ${fn}`)) throw new Error(`缺少交互函数：${fn}`);
}
console.log('service management requirements present');
