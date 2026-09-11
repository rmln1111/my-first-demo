$html = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '..\PO_Product.html')

if ($html -notmatch "trigger\.onclick=function\(\)\{if\(originalOtherSearch\)originalOtherSearch\(\);modal\.classList\.add\('show'\)\}") {
  throw 'other-network search should open the network settings modal directly'
}

Write-Output 'PASS: other-network search opens the settings modal directly'
