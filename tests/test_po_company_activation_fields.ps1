$html = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '..\PO_Product.html')
$activationTotal = -join ([char[]](0x6fc0, 0x6d3b, 0x7801, 0x603b, 0x6570))
$inactiveCount = -join ([char[]](0x672a, 0x6fc0, 0x6d3b, 0x6570, 0x91cf))
$companyCode = -join ([char[]](0x4f01, 0x4e1a, 0x7f16, 0x53f7))

if ($html -notmatch "<th>$activationTotal</th>") { throw 'missing activation total column' }
if ($html -notmatch "<th>$inactiveCount</th>") { throw 'missing inactive count column' }
if ($html -match "<th>$companyCode</th>") { throw 'company code column should be hidden' }
if ($html -notmatch '<td>\$\{x\[2\]\.toLocaleString\(\)\}</td><td><b>\$\{remain\.toLocaleString\(\)\}</b></td>') { throw 'company row does not render activation fields' }

Write-Output 'company activation fields check passed'
