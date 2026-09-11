$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if (($html -notmatch '\\u5e94\\u7528\\u7248\\u672c') -or ($html -notmatch '\\u7cfb\\u7edf\\u7248\\u672c')) {
  throw 'PO product table must show application and system version columns'
}

if (($html -notmatch 'version\.appVersion') -or ($html -notmatch 'version\.systemVersion')) {
  throw 'PO product rows must have application and system version data'
}

if ($html -match 'if\(cells\.length<10\)return') {
  throw 'PO product rows must not skip the original seven-column data shape'
}

if ($html -notmatch "<th>IP \\u5730\\u5740</th><th>\\u8bbe\\u5907 SN</th>") {
  throw 'PO product table must show IP address before device SN'
}

Write-Output 'PASS: PO product version columns are present'
