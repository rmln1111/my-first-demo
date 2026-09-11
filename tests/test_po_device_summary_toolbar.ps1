$ErrorActionPreference = 'Stop'
$html = [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot '..\PO_Product.html'), [System.Text.Encoding]::UTF8)
$summaryScript = [regex]::Match($html, '(?s)<script id="po-device-summary-toolbar-script">.*?</script>').Value
if (-not $summaryScript) { throw 'missing device summary script body' }

if ($html -notmatch 'id="po-device-summary-toolbar-script"') { throw 'missing device summary toolbar script' }
if ($html -notmatch "summary\.id='deviceSummary'") { throw 'missing device summary container' }
if ($html -notmatch 'deviceTotalLabel') { throw 'missing total device statistic' }
if ($html -notmatch 'devicePendingLabel') { throw 'missing pending device statistic' }
if ($html -notmatch 'deviceInProgressLabel') { throw 'missing in-progress authorization statistic' }
if ($summaryScript -notmatch 'syncDeviceSummary') { throw 'summary must expose an explicit sync function' }
if ($summaryScript -notmatch 'batchModal') { throw 'in-progress statistic must inspect batch authorization devices' }
if ($summaryScript -notmatch 'batchRows') { throw 'in-progress statistic must inspect batch authorization devices' }
if ($summaryScript -notmatch 'offlineActivationModal') { throw 'in-progress statistic must inspect offline authorization devices' }
if ($summaryScript -notmatch 'dataset\.sns') { throw 'in-progress statistic must inspect offline authorization devices' }
if ($html -notmatch 'totalDeviceCount=Array\.isArray\(devices\)\?devices\.length') { throw 'total statistic must use the initial device total' }
if ($html -notmatch 'actionRow\.appendChild\(summary\)') { throw 'device summary must share the batch action row' }
if ($html -notmatch '#home \.pending-footer\{display:none!important') { throw 'old bottom pending footer should be hidden' }
if ($html -notmatch 'devices\.length') { throw 'device summary must use the device data source' }
if ($summaryScript -match 'const pending=document\.getElementById\(''pending''\)') { throw 'device summary must not depend on the removed pending metric' }
if ($summaryScript -match 'const authorized=document\.getElementById\(''authorized''\)') { throw 'device summary must not depend on the removed authorized metric' }

Write-Output 'PASS: device summary is positioned with batch actions'
