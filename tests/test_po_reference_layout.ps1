$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

foreach ($id in @('deviceSearchHeader', 'deviceSearchTabs', 'deviceSearchToolbar', 'deviceSearchTable')) {
  if ($html -notmatch [regex]::Escape($id)) { throw "missing reference layout region: $id" }
}

Write-Output 'PASS: PO device search uses the reference layout structure'
