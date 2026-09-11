$html = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '..\PO_Product.html')

if (($html -split 'class="window-controls"').Count - 1 -lt 2) { throw 'login and app should both have shared window controls' }
if ($html -notmatch 'id="loginFooter"[^>]*>[^<]*v1\.2\.0') { throw 'login footer should expose application version' }
if ($html -notmatch 'class="app-footer"[^>]*>[^<]*v1\.2\.0') { throw 'app footer should expose application version' }
if ($html -match '<aside class="side"[^>]*>[\s\S]*?<div class="brand"') { throw 'sidebar should not duplicate the top brand icon' }
if ($html -notmatch 'function toggleWindow') { throw 'shared window control behavior is missing' }
