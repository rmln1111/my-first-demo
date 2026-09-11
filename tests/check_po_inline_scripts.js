const fs = require('fs');
const vm = require('vm');
const path = require('path');

const html = fs.readFileSync(path.join(__dirname, '..', 'PO_Product.html'), 'utf8');
const scripts = [...html.matchAll(/<script(?:\s[^>]*)?>([\s\S]*?)<\/script>/gi)].map(match => match[1]);

scripts.forEach((source, index) => {
  new vm.Script(source, { filename: `PO_Product.html inline script ${index + 1}` });
});

console.log(`PASS: ${scripts.length} inline scripts parse`);
