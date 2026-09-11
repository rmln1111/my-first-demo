$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'window\.removeRecordsPage=function') { throw 'missing records page removal logic' }
if ($html -notmatch 'removeRecordsPage\(\)') { throw 'records page removal is not invoked' }

Write-Output 'PASS: authorization records page is removed'
