$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

$onlineLabel = ([char]0x5728)+([char]0x7ebf)+([char]0x6fc0)+([char]0x6d3b)+([char]0x767b)+([char]0x5f55)
$offlineLabel = ([char]0x79bb)+([char]0x7ebf)+([char]0x6fc0)+([char]0x6d3b)+([char]0x767b)+([char]0x5f55)
if ($html -notmatch [regex]::Escape($onlineLabel)) { throw 'missing online login entry' }
if ($html -notmatch [regex]::Escape($offlineLabel)) { throw 'missing offline login entry' }
if (($html -notmatch 'id="onlineLoginPanel"') -and ($html -notmatch "online.id='onlineLoginPanel'")) { throw 'missing online login panel' }
if (($html -notmatch 'id="offlineLoginPanel"') -and ($html -notmatch "offline.id='offlineLoginPanel'")) { throw 'missing offline login panel' }
if ($html -notmatch 'id="activationCode"') { throw 'missing activation code field' }
if ($html -notmatch 'switchLoginMode=function') { throw 'missing login mode switch logic' }
if ($html -notmatch 'activeLoginMode') { throw 'missing active login mode state' }

Write-Output '登录模式测试通过'
