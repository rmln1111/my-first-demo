$html = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '..\PO_Product.html')

if ($html -notmatch 'id="po-light-blue-theme"') { throw 'Missing PO light blue theme override style' }
if ($html -notmatch '--blue:#2563eb') { throw 'Primary theme color is not light blue' }
if ($html -notmatch '--blue2:#eff6ff') { throw 'Light blue theme color is missing' }
if ($html -notmatch '\.page-num\.active\{[^}]*background:var\(--blue\)') { throw 'Pagination active state is not tied to the light blue theme' }
if ($html -notmatch '\.nav button\.active\{[^}]*background:var\(--blue2\);color:var\(--blue\)') { throw 'Sidebar active state is not tied to the light blue theme' }

Write-Output 'PASS: PO light blue theme styles are defined and used by pagination and sidebar states.'
