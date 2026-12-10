# Downloads every row of models.tsv into models\<name>\ (resumable; re-run to continue).
# Optional filter:  .\download.ps1 -Tier laptop,desktop
param([string[]]$Tier)
$root = Split-Path $PSScriptRoot -Parent
Get-Content "$root\models.tsv" | Where-Object { $_ -and $_ -notmatch '^#' } | ForEach-Object {
  $t,$repo,$pat,$name,$use,$gb = $_ -split '\|'
  if ($Tier -and $t -notin $Tier) { return }
  "== [$t] $name  (~$gb GB)  $use"
  hf download $repo --include $pat --local-dir "$root\models\$name"
  if ($LASTEXITCODE) { "!! $name failed - re-run to resume" }
}
