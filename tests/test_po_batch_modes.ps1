$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

$onlineBatchLabel = ([char]0x6279)+([char]0x91cf)+([char]0x5728)+([char]0x7ebf)+([char]0x6fc0)+([char]0x6d3b)
$offlineBatchLabel = ([char]0x6279)+([char]0x91cf)+([char]0x79bb)+([char]0x7ebf)+([char]0x6fc0)+([char]0x6d3b)
$hardwareLabel = ([char]0x786c)+([char]0x4ef6)+([char]0x4fe1)+([char]0x606f)
$appVersionLabel = ([char]0x5e94)+([char]0x7528)+([char]0x7248)+([char]0x672c)
$systemVersionLabel = ([char]0x7cfb)+([char]0x7edf)+([char]0x7248)+([char]0x672c)

if ($html -notmatch [regex]::Escape($onlineBatchLabel)) { throw 'missing online batch activation label' }
if ($html -notmatch [regex]::Escape($offlineBatchLabel)) { throw 'missing offline batch activation label' }
if ($html -notmatch 'downloadHardwareInfo') { throw 'missing hardware info download logic' }
if ($html -notmatch [regex]::Escape($hardwareLabel)) { throw 'missing hardware info download entry' }
if ($html -notmatch 'currentLoginMode') { throw 'missing current login mode state' }
if ($html -notmatch [regex]::Escape($appVersionLabel)) { throw 'missing application version label' }
if ($html -notmatch [regex]::Escape($systemVersionLabel)) { throw 'missing system version label' }
if ($html -notmatch 'systemVersion') { throw 'missing system version data' }
if ($html -notmatch "(?s)if\(offline\)\{(?:(?!\}\s*else).)*?ensureButton\(actionRow,'batchHardwareDownload'") { throw 'offline mode must keep the batch hardware download button' }

Write-Output 'PASS: PO batch modes and hardware download are present'
