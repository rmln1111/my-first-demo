$ErrorActionPreference = 'Stop'
$html = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '..\OM.html')

$required = @('SADP', 'SN', 'MAC', 'DHCP', 'IP', 'MAC')
foreach ($text in $required) {
  if ($html -notmatch [regex]::Escape($text)) { throw "Missing SADP requirement: $text" }
}

if ($html -notmatch 'id="scanLan"') { throw 'LAN scan action is missing.' }
if ($html -notmatch 'id="connectByIp"') { throw 'Cross-network IP connection action is missing.' }
if ($html -notmatch 'id="deviceName"') { throw 'Device name field is missing.' }
if ($html -notmatch 'downloadConfigLog') { throw 'Configuration log download action is missing.' }
foreach ($id in @('subnetMask', 'gateway', 'rows', 'scanStatus', 'connectionStatus')) {
  if ($html -notmatch ('id="' + $id + '"')) { throw "Missing SADP element: $id" }
}

Write-Output 'OM SADP requirement checks passed.'
