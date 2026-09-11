$html = Get-Content -Raw (Join-Path $PSScriptRoot '..\PO_Product.html')

if ($html -notmatch 'id="offlineActivationModal"') {
  throw 'missing direct offline activation upload modal'
}
if ($html -notmatch 'id="offlineActivationFile"[^>]*type="file"') {
  throw 'missing offline activation file input'
}
if ($html -notmatch 'function openOfflineActivation') {
  throw 'missing direct offline activation modal handler'
}
if ($html -notmatch 'mode===.offline.\)return openOfflineActivation') {
  throw 'single-device offline activation does not open upload modal directly'
}
if ($html -notmatch 'batchActivationMode===.offline.\)return openOfflineActivation') {
  throw 'batch offline activation does not open upload modal directly'
}

Write-Output 'PASS: offline activation opens upload modal directly'
