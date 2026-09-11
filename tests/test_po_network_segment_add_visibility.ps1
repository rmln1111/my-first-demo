$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'multiNetworkPanel[^>]*hidden') { throw 'multi-network panel should start hidden' }
if ($html -notmatch 'ranges\.innerHTML=\x27\x27;.*ranges\.classList\.add\(\x27hidden\x27\)') { throw 'multi-network range should be cleared and hidden initially' }
if ($html -notmatch 'window\.addNetworkRange\(\x27\x27\)') { throw 'adding a network range should call the add behavior' }
if ($html -notmatch 'ranges\.classList\.remove\(\x27hidden\x27\)') { throw 'adding a network range should reveal the range panel' }

Write-Output 'PASS: multi-network ranges appear after adding'
