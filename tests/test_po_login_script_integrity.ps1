$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

$loginScriptStart = $html.IndexOf('<script')
$loginScriptContentStart = $html.IndexOf('>', $loginScriptStart) + 1
$loginScriptEnd = $html.IndexOf('</script>', $loginScriptContentStart)
$loginScript = if ($loginScriptEnd -ge 0) { $html.Substring($loginScriptContentStart, $loginScriptEnd - $loginScriptContentStart) } else { $html }
if ($loginScript -match '<script\b') { throw 'login script contains nested script markup' }
if ($loginScript -notmatch 'function login\(') { throw 'login function is outside the first script block' }

Write-Output 'PASS: login script boundaries are intact'
