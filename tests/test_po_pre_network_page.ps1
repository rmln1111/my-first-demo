$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'id="po-pre-network-restore-style"') { throw 'missing pre-network restore style' }
if ($html -notmatch '#deviceSearchHeader\{display:none') { throw 'reference search header should be removed' }
if ($html -notmatch '\.network-scope\{display:none') { throw 'network scope should be hidden on the pre-network page' }
if ($html -notmatch '#home \.toolbar\{display:flex') { throw 'original device toolbar should be visible' }

Write-Output 'PASS: PO page is restored to the pre-network layout'
