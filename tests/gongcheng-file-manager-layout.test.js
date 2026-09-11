const fs = require('fs');
const html = fs.readFileSync('gongcheng.html', 'utf8');
const openFileManager = html.match(/function openFileManager\(\)\{([\s\S]*?)\n\}/)?.[1] || '';

if (!openFileManager.includes('renderFileExplorer()')) {
  throw new Error('文件管理入口未渲染目录与文件预览');
}
if (openFileManager.includes('uploadTab.click()')) {
  throw new Error('文件管理入口仍会打开文件上传页面');
}

console.log('file management renders the directory and file preview');
