$target = Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot '..') -Filter '02_PO*.html' |
  Where-Object { $_.Name -eq (Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot '..') -Filter '02_PO*.html' | Sort-Object Length | Select-Object -First 1).Name } |
  Select-Object -First 1
$html = Get-Content -Raw -LiteralPath $target.FullName -ErrorAction Stop

if ($html -notmatch 'id="recordDetail"') { throw '缺少授权日志详情视图' }
if ($html -notmatch 'function openRecordDetail\(') { throw '缺少日志详情打开逻辑' }
if ($html -notmatch 'onclick="openRecordDetail\(') { throw '详情按钮未连接日志详情逻辑' }
if ($html -notmatch 'function closeRecordDetail\(') { throw '缺少返回记录列表逻辑' }
if ($html -notmatch 'id="recordDetailBody"') { throw '缺少日志详情内容容器' }

Write-Output 'PASS: PO 授权日志详情交互结构完整'
