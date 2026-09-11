$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

if ($html -notmatch "if\(mode==='current'\)modal\.classList\.remove\('show'\);window\.renderDevices\(\)") {
  throw 'switching back to current network search should refresh the device list'
}

if ($html -notmatch 'const networkDeviceSource=devices\.slice\(\)') {
  throw 'network filtering should keep an immutable device source'
}

if ($html -notmatch 'const source=networkDeviceSource') {
  throw 'network filtering should always start from the complete device source'
}

if ($html -notmatch 'try\{previousRender\(\)\}finally\{devices=source\}') {
  throw 'network filtering should restore the global device source after rendering'
}

if ($html -notmatch 'id="po-network-controller-final"') {
  throw 'missing canonical network controller'
}

if ($html -notmatch "currentTab\.onclick=function\(\)\{setMode\('current'\)\}") {
  throw 'current network tab should switch the canonical controller to current mode'
}

if ($html -notmatch 'id="po-network-controller-start"[\s\S]*?initializePoNetworkController') {
  throw 'canonical network controller should start after all legacy scripts'
}

Write-Output 'PASS: returning to current network search refreshes the device list'
