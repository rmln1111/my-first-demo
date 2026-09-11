$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'id="po-multi-network-layout-style"') { throw 'missing multi-network split layout style' }
if ($html -notmatch 'id="po-network-settings-panel"') { throw 'missing right network settings panel' }
if ($html -notmatch 'id="po-device-list-panel"') { throw 'missing left device list panel' }
if ($html -notmatch 'multiNetworkPanel[^>]*hidden') { throw 'multi-network panel should remain hidden before adding' }

Write-Output 'PASS: multi-network page keeps the left device list'
