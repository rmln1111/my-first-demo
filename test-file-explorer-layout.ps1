$html = Get-Content -Raw 'gongcheng.html'
$required = @(
  '.file-explorer{display:grid;grid-template-columns:230px minmax(0,1fr);'
  '.file-explorer>.file-tree{grid-column:1;grid-row:1;position:relative;'
  '.file-explorer>.explorer-main{grid-column:2;grid-row:1;position:relative;'
  '.file-explorer .tree-folder-children.is-collapsed{display:none}'
)
foreach ($pattern in $required) {
  if ($html -notmatch [regex]::Escape($pattern)) { throw "Missing layout rule: $pattern" }
}
Write-Output 'file explorer layout assertions passed'
