$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if (($html -notmatch 'id="sidebarAccount"') -and ($html -notmatch "account.id='sidebarAccount'")) { throw 'missing sidebar account block' }
if (($html -notmatch 'id="sidebarLoginStatus"') -and ($html -notmatch "id='sidebarLoginStatus'")) { throw 'missing sidebar login status' }
if (($html -notmatch 'id="sidebarLogout"') -and ($html -notmatch "id='sidebarLogout'")) { throw 'missing sidebar logout button' }
if ($html -notmatch 'removeTopNavigation') { throw 'missing top navigation removal logic' }
if ($html -notmatch '<div class="top-title">\s*<button id="sidebarToggle"') { throw 'missing main title collapse control' }
if ($html -notmatch 'currentLoginMode') { throw 'missing current login mode state' }
if ($html -notmatch "document\.getElementById\('sidebarAvatarButton'\)\.textContent=offline\?") { throw 'account status update targets the wrong avatar element' }
if ($html -notmatch "status\.textContent=offline\?[^;]+;status\.classList\.toggle\('offline',offline\)") { throw 'missing online/offline status mapping' }
$accountLabel = ([char]0x8d26)+([char]0x53f7)
$offlineAvatarLabel = ([char]0x79bb)
if ($html -notmatch ("const name=offline\?'" + [regex]::Escape($accountLabel) + "'")) { throw 'offline account should display the generic account name' }
if ($html -notmatch ("sidebarAvatarButton'\)\.textContent=offline\?'" + [regex]::Escape($offlineAvatarLabel) + "'")) { throw 'offline avatar should display the 离 character' }

Write-Output 'PASS: sidebar account and top navigation structure'
