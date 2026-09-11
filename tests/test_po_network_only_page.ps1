$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'id="po-network-only-restore-style"') { throw 'missing network-only restore style' }
if ($html -notmatch '\.appbar\{display:none') { throw 'PO app navigation should be hidden' }
if ($html -notmatch '\.main>\.top\{display:none') { throw 'PO page header should be hidden' }
if ($html -notmatch '\.network-scope\{display:flex') { throw 'network segment selector should remain visible' }

Write-Output 'PASS: network-only device search page is restored'
