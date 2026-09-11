const http = require('http');
const fs = require('fs');
const path = require('path');

const root = __dirname;
const port = 8000;

const mime = {
  '.html': 'text/html; charset=utf-8',
  '.css': 'text/css; charset=utf-8',
  '.js': 'application/javascript; charset=utf-8',
  '.json': 'application/json; charset=utf-8',
  '.png': 'image/png',
  '.jpg': 'image/jpeg',
  '.svg': 'image/svg+xml',
  '.ico': 'image/x-icon'
};

// 允许访问的页面
const allowedPages = ['OM.html', 'QA.html', 'SADP.html', 'PO_Product.html', 'gongcheng.html'];

http.createServer((req, res) => {
  const requested = decodeURIComponent(req.url.split('?')[0]);
  const relative = requested === '/' ? '/index' : requested;

  // 根路径返回索引页
  if (relative === '/index' || relative === '/index.html' || relative === '') {
    const links = allowedPages
      .map(p => `      <li><a href="/${p}">${p}</a></li>`)
      .join('\n');
    const html = `<!DOCTYPE html>
<html lang="zh-CN">
<head>
  <meta charset="UTF-8">
  <title>终端原型预览</title>
  <style>
    body { font-family: "Microsoft YaHei", sans-serif; background: #f5f7fa; margin: 0; padding: 40px; }
    h1 { color: #1697c9; }
    ul { list-style: none; padding: 0; }
    li { margin: 10px 0; }
    a { display: inline-block; padding: 10px 20px; background: #fff; border-radius: 6px;
         text-decoration: none; color: #1697c9; box-shadow: 0 2px 6px rgba(0,0,0,0.06);
         min-width: 200px; transition: all .2s; }
    a:hover { background: #1697c9; color: #fff; }
  </style>
</head>
<body>
  <h1>终端原型文件预览</h1>
  <ul>
${links}
  </ul>
</body>
</html>`;
    res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
    res.end(html);
    return;
  }

  // 校验请求路径是否在允许列表内
  const file = path.resolve(root, `.${relative}`);
  const allowed = allowedPages.some(p => file === path.resolve(root, p));
  if (!allowed) {
    res.writeHead(403);
    res.end('Forbidden');
    return;
  }

  fs.readFile(file, (err, data) => {
    if (err) {
      res.writeHead(err.code === 'ENOENT' ? 404 : 500);
      res.end(err.code === 'ENOENT' ? 'Not found' : 'Server error');
      return;
    }
    res.writeHead(200, { 'Content-Type': mime[path.extname(file).toLowerCase()] || 'application/octet-stream' });
    res.end(data);
  });
}).listen(port, '0.0.0.0', () => {
  console.log(`LAN preview listening on 0.0.0.0:${port}`);
});
