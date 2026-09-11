$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch '\.loginbox\{[^}]*padding:46px 30px 40px') {
  throw 'login box vertical padding has not been increased'
}
if ($html -notmatch '\.loginbox\{[^}]*width:100%;max-width:520px') {
  throw 'login box width rules changed unexpectedly'
}

Write-Output '登录框尺寸测试通过'
