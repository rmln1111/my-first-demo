$html = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot '..\PO_Product.html')

if ($html -notmatch 'id="po-pending-footer-sync-script-final"') { throw 'missing pending footer sync script' }
if ($html -notmatch 'document\.getElementById\(''pending''\)\.textContent=devices\.length;[\r\n ]+document\.getElementById\(''pendingLabel''\)\.textContent=devices\.length') {
  throw 'network filtering must keep the pending total based on all devices'
}
if ($html -notmatch 'querySelectorAll\(''\.pending-footer''\)' -or $html -notmatch 'querySelectorAll\(''#deviceRows \.deviceCheck''\)\.length') {
  throw 'visible pending footers must follow the rendered device rows'
}
if ($html -notmatch 'new MutationObserver\(syncPendingFooter\)' -or $html -notmatch 'observe\(document\.body') {
  throw 'pending footer sync must run after asynchronously-created footers'
}

Write-Output 'PASS: pending footer count has a unique live update target'
