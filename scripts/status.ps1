# Shows download progress per model vs. the manifest.
$root = Split-Path $PSScriptRoot -Parent
$total = 0; $done = 0
Get-Content "$root\models.tsv" | Where-Object { $_ -and $_ -notmatch '^#' } | ForEach-Object {
  $t,$repo,$pat,$name,$use,$gb = $_ -split '\|'
  $dir = "$root\models\$name"
  $have = (Get-ChildItem $dir -Recurse -File -Force -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum / 1GB
  $total += [double]$gb; $done += [math]::Min($have, [double]$gb)
  $pct = if ([double]$gb) { [math]::Min(100, $have / [double]$gb * 100) } else { 0 }
  "{0,-22} {1,6:N1} / {2,5} GB  {3,5:N0}%" -f $name, $have, $gb, $pct
}
"`nTOTAL {0:N1} / {1:N1} GB ({2:N0}%)" -f $done, $total, ($done / $total * 100)
