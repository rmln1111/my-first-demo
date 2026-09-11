const fs = require('fs');
const html = fs.readFileSync('gongcheng.html', 'utf8');

if (!html.includes('id="backupReturnBtn"')) throw new Error('backup return button is missing');
if (!html.includes('>返回</button>')) throw new Error('backup return label must be 返回');
if (!html.includes("openServiceFeature('upload')")) throw new Error('backup return target is missing');
if (!/#pgSvc > \.head\{[^}]*border-bottom:1px solid var\(--line\)/.test(html)) throw new Error('backup page heading divider is missing');
if (!/#svc-backup \.panelbody\{[^}]*padding-left:0;[^}]*padding-right:0/.test(html)) throw new Error('backup table content is not aligned with the heading');
if (/<div class="panelhead"><b>备份与回退<\/b>/.test(html)) throw new Error('duplicate backup panel title remains');
if (!/<div class="panelhead"><button id="backupReturnBtn"[\s\S]*?>返回<\/button><button class="btn primary sm"[^>]*>立即备份<\/button>/.test(html)) {
  throw new Error('backup action buttons are not aligned at the table top-left');
}
console.log('backup return button requirements present');
