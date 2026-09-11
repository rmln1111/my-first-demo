$ErrorActionPreference = 'Stop'
$html = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '..\OM.html')

if ($html -match 'document\.body\.innerHTML\s*=') {
  throw 'OM must not replace the whole body after load.'
}

$workbench = [string]::Concat([char]0x5de5, [char]0x4f5c, [char]0x53f0)
if ($html.Contains($workbench)) {
  throw 'OM must not contain the workbench title.'
}

$navs = [regex]::Matches($html, '<button[^>]+class="nav[^>]+data-page="')
if ($navs.Count -ne 3) {
  throw 'OM must contain three clickable sidebar buttons.'
}

if ($html -notmatch 'addEventListener\(''click''') {
  throw 'Sidebar buttons must have click handlers.'
}

Write-Output 'OM sidebar regression checks passed.'
