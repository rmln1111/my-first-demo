$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)

$actionsScript = [regex]::Match($html, '(?s)<script>\(function\(\)\{\s*const batchOnlineLabel=.*?</script>').Value
if (-not $actionsScript) { throw 'missing post-login action script' }

$newAuthIndex = $actionsScript.IndexOf('button[onclick*="openAuth"]')
$batchIndex = $actionsScript.IndexOf('button[onclick*="startBatch"]')
$hardwareIndex = $actionsScript.IndexOf("batchHardwareDownload")
if ($newAuthIndex -lt 0 -or $batchIndex -lt 0 -or $hardwareIndex -lt 0) {
  throw 'missing post-login action ordering logic'
}
if ($newAuthIndex -ge $batchIndex -or $batchIndex -ge $hardwareIndex) {
  throw 'post-login actions are not ordered: new authorization, online batch activation, hardware download'
}

Write-Output 'PASS: post-login action order is correct'
