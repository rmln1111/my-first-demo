$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

foreach ($id in @('networkScopeToggle', 'singleNetworkPanel', 'multiNetworkPanel', 'singleNetworkInput', 'networkRanges', 'addNetworkRange')) {
  if ($html -notmatch [regex]::Escape($id)) { throw "missing network segment control: $id" }
}

if ($html -notmatch 'networkSegmentMode') { throw 'missing network segment mode state' }
if ($html -notmatch 'networkRanges.*filter') { throw 'network ranges are not applied to device filtering' }
if ($html -notmatch 'addNetworkRange') { throw 'missing add-network-range behavior' }

Write-Output 'PASS: network segment modes are wired'
