$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'id="po-sidebar-restore-style"') { throw 'missing sidebar restore style' }
if ($html -notmatch '\.side\{display:flex') { throw 'left navigation should be visible' }
if ($html -notmatch 'sidebarToggle') { throw 'sidebar collapse button is missing' }
if ($html -match 'sideHead\.innerHTML=[^;]*side-title') { throw 'sidebar title should not be generated' }

Write-Output 'PASS: PO left navigation and collapse button are restored'
