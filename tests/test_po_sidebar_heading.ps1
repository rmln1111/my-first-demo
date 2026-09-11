$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'id="po-sidebar-heading-restore"') { throw 'missing sidebar heading update' }
if ($html -notmatch 'po-main-heading') { throw 'missing right-side page heading' }
if ($html -notmatch '\.side-subtitle\{display:none') { throw 'sidebar subtitle should be hidden' }
if ($html -notmatch '<div class="top-title">\s*<button id="sidebarToggle"') { throw 'missing main title collapse button' }
if ($html -match 'sideHead\.innerHTML=[^;]*side-title') { throw 'sidebar title should not be generated' }

Write-Output 'PASS: sidebar heading matches the reference hierarchy'
