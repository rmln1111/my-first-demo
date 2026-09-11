$html = Get-Content -Raw 'gongcheng.html'
$expected = "if(item.classList.contains('file')){closeFolderContextMenu();selectDemoFile(item.dataset.file,item)}"
if ($html -notlike "*$expected*") {
  throw 'Expected file context-menu handling to select the file and update the right-side preview before showing the menu.'
}
if ($html -notmatch "selectDemoFile\(item\.dataset\.file,item\)\}\s*if\(!menu\)return;.*menu\.classList\.add\('show'\)") {
  throw 'Expected the context menu to remain visible after selecting a file.'
}
Write-Output 'PASS file context-menu behavior contract'
