$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

foreach ($id in @('deviceSnQuery', 'deviceIpQuery', 'deviceCpuidQuery', 'deviceMoreFilters', 'deviceAppVersionQuery', 'deviceSystemVersionQuery', 'deviceAuthStatusQuery', 'deviceSearchButton')) {
  if ($html -notmatch [regex]::Escape($id)) { throw "missing device search control: $id" }
}

if ($html -notmatch 'deviceSnQuery.*deviceIpQuery.*deviceCpuidQuery') { throw 'base search fields are not grouped in order' }
if ($html -notmatch 'deviceAppVersionQuery.*deviceSystemVersionQuery.*deviceAuthStatusQuery') { throw 'more search fields are not grouped in order' }
if ($html -notmatch 'deviceSearchButton.*renderDevices') { throw 'search button does not trigger device filtering' }
if ($html -notmatch 'deviceIpQuery.*deviceCpuidQuery.*deviceAppVersionQuery.*deviceSystemVersionQuery.*deviceAuthStatusQuery') { throw 'device filter does not read all requested fields' }

Write-Output 'PASS: device search filters are split into base and more fields'
