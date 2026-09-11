$html = Get-Content -Raw 'gongcheng.html'

if ($html -notmatch 'stageSelect\.addEventListener\([\s\S]*?stageMain[\s\S]*?rePick\(\)') {
  throw 'Regression check failed: blank stageMain click does not reset the login panel.'
}

Write-Output 'PASS: blank stageMain click resets the login panel.'
