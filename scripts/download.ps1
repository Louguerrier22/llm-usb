# Downloads every row of models.tsv into models\<name>\ (resumable; re-run to continue).
# Optional filter:  .\download.ps1 -Tier single-gpu,rig-3070ti,image
param([string[]]$Tier)
if ($Tier) { $Tier = $Tier | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ } }
$root = Split-Path $PSScriptRoot -Parent
$failed = $false
Get-Content "$root\models.tsv" | Where-Object { $_ -and $_ -notmatch '^#' } | ForEach-Object {
  $t,$repo,$pat,$name,$use,$gb = $_ -split '\|'
  if ($Tier -and $t -notin $Tier) { return }
  "== [$t] $name  (~$gb GB)  $use"
  $includeArgs = @()
  foreach ($p in ($pat -split ',')) {
    $trimmed = $p.Trim()
    if ($trimmed) { $includeArgs += @('--include', $trimmed) }
  }
  & hf download $repo @includeArgs --local-dir "$root\models\$name"
  if ($LASTEXITCODE) { "!! $name failed - re-run to resume"; $failed = $true }
}
if ($failed) { exit 1 }
