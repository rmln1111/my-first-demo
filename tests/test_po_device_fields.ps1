$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if (($html -notmatch '<th>CPUID</th>') -or ($html -notmatch 'version:') -or ($html -notmatch 'ip:') -or ($html -notmatch 'status:')) {
  throw 'device table fields are incomplete'
}

if ($html -notmatch 'cpuid.*version.*ip.*status') {
  throw 'device rows do not render the new fields'
}

if ($html -notmatch 'batchRows' -or $html -notmatch 'd\.cpuid.*d\.version.*d\.ip.*d\.status') {
  throw 'batch table fields are incomplete'
}

Write-Output 'PASS: PO device fields are updated'
