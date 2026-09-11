$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

foreach ($id in @('deviceSnQuery', 'deviceCompanyQuery', 'devicePoQuery', 'recordSnQuery', 'recordCompanyQuery', 'recordPoQuery')) {
  if ($html -notmatch [regex]::Escape($id)) { throw "missing search field: $id" }
}

if ($html -notmatch 'deviceSnQuery.*deviceCompanyQuery.*devicePoQuery') { throw 'device search fields are not grouped in order' }
if ($html -notmatch 'recordSnQuery.*recordCompanyQuery.*recordPoQuery') { throw 'record search fields are not grouped in order' }
if ($html -notmatch "deviceSnQuery.*deviceCompanyQuery.*devicePoQuery") { throw 'device filter does not read all three fields' }
if ($html -notmatch "recordSnQuery.*recordCompanyQuery.*recordPoQuery") { throw 'record filter does not read all three fields' }

Write-Output 'PASS: PO search fields are split'
