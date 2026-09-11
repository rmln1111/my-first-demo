$html = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '..\PO_Product.html')

if ($html -notmatch 'canOnlineActivate') {
  throw 'missing shared online activation guard'
}

if ($html -notmatch "currentLoginMode==='offline'" -or $html -notmatch 'canOnlineActivate') {
  throw 'online activation guard does not check offline login mode'
}

if ($html -notmatch 'authStep2' -or $html -notmatch 'selectedMode.value===.online.' -or $html -notmatch 'return window.canOnlineActivate\(\)') {
  throw 'single-device online authorization is not guarded'
}

if ($html -notmatch 'mode===.online.' -or $html -notmatch 'window.canOnlineActivate\(\)') {
  throw 'device online activation entry is not guarded'
}

if ($html -notmatch 'onlineBatch\.hidden=offline' -or $html -notmatch 'button\.hidden=offline') {
  throw 'offline login does not hide online activation buttons'
}

if ($html -notmatch 'onlineAuthOption.*hidden') {
  throw 'offline login does not hide online authorization option'
}

Write-Output '离线登录在线激活限制测试通过'
