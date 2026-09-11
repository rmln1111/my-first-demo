const fs = require('fs');
const html = fs.readFileSync('gongcheng.html', 'utf8');
const openFileManager = html.match(/function openFileManager\(\)\{([\s\S]*?)\n\}/)?.[1] || '';

if (!openFileManager.includes('renderFileExplorer()')) {
  throw new Error('文件管理入口未渲染左侧目录和右侧命令窗口');
}
if (openFileManager.includes('uploadTab.click()')) {
  throw new Error('文件管理入口仍会打开文件上传页面');
}

console.log('file management defaults to explorer and terminal');
