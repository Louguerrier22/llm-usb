# Shows download progress per model vs. the manifest.
param([string[]]$Tier)
if ($Tier) { $Tier = $Tier | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ } }
$root = Split-Path $PSScriptRoot -Parent
$total = 0.0; $done = 0.0
Get-Content "$root\models.tsv" | Where-Object { $_ -and $_ -notmatch '^#' } | ForEach-Object {
  $t,$repo,$pat,$name,$use,$gb = $_ -split '\|'
  if ($Tier -and $t -notin $Tier) { return }
  $dir = "$root\models\$name"
  $bytes = (Get-ChildItem $dir -Recurse -File -ErrorAction SilentlyContinue |
    Where-Object { $_.FullName -notmatch '[\\/]\.cache[\\/]' } |
    Measure-Object Length -Sum).Sum
  $have = if ($bytes) { $bytes / 1GB } else { 0.0 }
  $target = [double]$gb
  $total += $target; $done += [math]::Min($have, $target)
  $pct = if ($target -gt 0) { [math]::Min(100, $have / $target * 100) } else { 0 }
  "[{0,-10}] {1,-24} {2,6:N1} / {3,5} GB  {4,5:N0}%" -f $t, $name, $have, $gb, $pct
}
$overall = if ($total -gt 0) { $done / $total * 100 } else { 0 }
"`nTOTAL {0:N1} / {1:N1} GB ({2:N0}%)" -f $done, $total, $overall
