$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

foreach ($id in @('currentNetworkSearch', 'otherNetworkSearch', 'networkSettingsForm', 'networkStartIp', 'networkEndIp', 'addIpRange', 'networkUsername', 'networkPassword', 'networkSearchButton')) {
  if ($html -notmatch [regex]::Escape($id)) { throw "missing network settings control: $id" }
}

if ($html -notmatch '&#32593;&#27573;&#35774;&#32622;') { throw 'missing network settings title' }
if ($html -notmatch '&#28155;&#21152;IP&#27573;') { throw 'missing add IP range label' }
if ($html -notmatch '&#24403;&#21069;&#32593;&#27573;&#25628;&#32034;') { throw 'missing current-network search label' }
if ($html -notmatch '&#20854;&#20182;&#32593;&#27573;&#25628;&#32034;') { throw 'missing other-network search label' }

Write-Output 'PASS: network settings form matches the requested layout'
