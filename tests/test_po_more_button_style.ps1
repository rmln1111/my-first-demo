$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch "more\.className='btn sm device-search-more'") { throw 'more button should keep the existing toolbar button class' }
if ($html -notmatch "toolbar\.insertBefore\(more,oldReset\.nextSibling\)") { throw 'more button should be inserted immediately after reset' }
if ($html -notmatch '#home \.toolbar #deviceMoreFilters\{[^}]*background:#fff') { throw 'more button should use the reference white background style' }
if ($html -notmatch '#home \.toolbar #deviceMoreFilters::after\{[^}]*content:"\\25BE"') { throw 'more button should show a down arrow' }

Write-Output 'PASS: PO more button is placed after reset and uses the reference style'
