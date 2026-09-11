$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'window\.addDeviceSearchButton=function') { throw 'missing device search button logic' }
if ($html -notmatch 'addDeviceSearchButton\(\)') { throw 'device search button logic is not invoked' }

Write-Output 'PASS: device search button is added'
