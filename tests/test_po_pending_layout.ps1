$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'auth-sidebar-toggle' -or $html -notmatch 'setAttribute\(''onclick'',''toggleSidebar\(\)''\)') { throw 'missing collapse button beside production authorization' }
if ($html -notmatch 'split\.replaceWith\(panel\)' -or $html -notmatch 'pending-full-width') { throw 'pending device panel should not leave an empty split column' }
if ($html -notmatch "footer\.id='pendingFooter'") { throw 'missing pending device total at the bottom of the list' }

Write-Output 'PASS: pending authorization layout structure'
