$html = Get-Content -Raw 'gongcheng.html'
if ($html -notmatch "action==='backup'\|\|action==='rollback'") {
  throw 'Expected the backup context-menu action to navigate through the backup service feature entry point.'
}
if ($html -notmatch "openServiceFeature\('backup'\)") {
  throw 'Expected the backup context-menu action to navigate through the backup service feature entry point.'
}
if ($html -notmatch "if\(tab\)tab\.click\(\);else switchSvcTab\(id\)") {
  throw 'Expected backup navigation to work when the service subtab buttons are not rendered.'
}
Write-Output 'PASS backup context-menu navigation contract'
