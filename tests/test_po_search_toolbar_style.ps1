$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch "className='search-field'") { throw 'search fields are not wrapped for toolbar styling' }
if ($html -notmatch 'search-field') { throw 'search field labels are missing' }
if ($html -notmatch '#home \.toolbar\{[^}]*flex-wrap:wrap') { throw 'search toolbar does not support responsive wrapping' }
if ($html -notmatch '#home \.toolbar \.search-field input\{[^}]*height:34px') { throw 'search inputs do not use the reference height' }

Write-Output 'PASS: PO search toolbar uses the reference layout styling'
