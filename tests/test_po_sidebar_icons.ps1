$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch 'class="nav-icon"') { throw 'sidebar icon style is missing' }
if ($html -notmatch 'data-nav-icon="production"') { throw 'production authorization menu icon is missing' }
if ($html -notmatch 'data-nav-icon="quota"') { throw 'company quota menu icon is missing' }
if ($html -notmatch 'aria-hidden="true"') { throw 'sidebar icons should be hidden from screen readers' }
if ($html -notmatch '\u751F\u4EA7\u6388\u6743' -or $html -notmatch '\u4F01\u4E1A\u989D\u5EA6') { throw 'sidebar menu labels should remain present' }
if ($html -notmatch "button\.querySelector\('span'\)\?\.remove\(\)") { throw 'legacy sidebar icon placeholders should be removed before adding SVG icons' }

Write-Output 'PASS: sidebar menu items include accessible inline SVG icons'
