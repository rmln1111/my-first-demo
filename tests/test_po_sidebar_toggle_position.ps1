$html = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '..\PO_Product.html')

if ($html -match 'sideHead\.innerHTML=[^;]*side-title') { throw 'sidebar title should be removed' }
if ($html -match 'sideHead\.innerHTML=[^;]*sidebarToggle') { throw 'sidebar toggle should be removed' }
if ($html -notmatch '<div class="top-title">\s*<button id="sidebarToggle"[^>]*onclick="toggleSidebar\(\)"') { throw 'sidebar toggle should be placed before the main title' }
