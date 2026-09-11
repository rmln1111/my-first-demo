$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'id="po-table-restore-script"') { throw 'missing original table restore script' }
if ($html -match '\(window\.devices\|\|\[\]\)') { throw 'table restore must not replace the original device data source' }
Write-Output 'PASS: original PO device table is restored'
