$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'id="po-navigation-restore-style"') { throw 'missing navigation restore style' }
if ($html -notmatch '#deviceSearchToolbar\{display:none') { throw 'custom device toolbar should be hidden' }
if ($html -match 'removeTopNavigation\(\);') { throw 'top navigation should not be removed' }

Write-Output 'PASS: original navigation is restored and custom toolbar is removed'
