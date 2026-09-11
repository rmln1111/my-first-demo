// 终端原型局域网静态服务器  端口 8766
const http = require('http');
const fs = require('fs');
const path = require('path');

const root = __dirname;
const port = 8766;
const types = {
	'.html': 'text/html; charset=utf-8',
	'.js': 'text/javascript',
	'.css': 'text/css',
	'.png': 'image/png',
	'.jpg': 'image/jpeg',
	'.svg': 'image/svg+xml',
	'.json': 'application/json',
	'.ico': 'image/x-icon',
	'.zfx': 'application/octet-stream'
};

http.createServer((req, res) => {
	let p = decodeURIComponent(req.url.split('?')[0]);
	if (p === '/') p = '/index.html';
	let f = path.join(root, p);
	if (!f.startsWith(root)) { res.writeHead(403); res.end(); return; }
	fs.readFile(f, (e, d) => {
		if (e) { res.writeHead(404); res.end('404 Not Found'); return; }
		res.writeHead(200, { 'Content-Type': types[path.extname(f).toLowerCase()] || 'application/octet-stream' });
		res.end(d);
	});
}).listen(port, '0.0.0.0', () => console.log(`serving ${root} on 0.0.0.0:${port}`));
