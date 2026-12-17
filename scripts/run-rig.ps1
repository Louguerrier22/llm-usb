# Multi-GPU mining-rig launcher for llama-server (PCIe x1 riser safe: --split-mode layer).
# Examples:
#   .\scripts\run-rig.ps1 -Rig 3070ti
#   .\scripts\run-rig.ps1 -Rig 3080ti
#   .\scripts\run-rig.ps1 -Rig 3070ti -Model qwen3.8-27b-abl -Ctx 32768
#   .\scripts\run-rig.ps1 -Rig 3080ti -DryRun
param(
  [ValidateSet('3070ti', '3080ti', 'single')]
  [string]$Rig = '3070ti',
  [string]$Model,
  [int]$Ctx = 0,
  [int]$Port = 8080,
  [string]$BindHost = '0.0.0.0',
  [string]$LlamaServer = 'llama-server',
  [switch]$DryRun
)

$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent

$defaults = @{
  '3070ti' = @{ Model = 'qwen4-35b-a3b-abl';    Ctx = 32768; Split = 'layer' }
  '3080ti' = @{ Model = 'qwen3.5-122b-heretic'; Ctx = 16384; Split = 'layer' }
  'single' = @{ Model = 'qwopus3.5-9b-v2';      Ctx = 16384; Split = 'none'  }
}

if (-not $Model) {
  $Model = $defaults[$Rig].Model
  if ($Rig -eq 'single' -and -not (Test-Path (Join-Path $root "models\$Model")) -and (Test-Path (Join-Path $root 'models\qwen3.5-9b-abl'))) {
    $Model = 'qwen3.5-9b-abl'
  }
}
if ($Ctx -le 0)  { $Ctx   = $defaults[$Rig].Ctx }

$modelDir = Join-Path $root "models\$Model"
if (-not (Test-Path $modelDir)) {
  throw "Model directory not found: $modelDir"
}

$ggufs = Get-ChildItem -Path $modelDir -Recurse -File -Filter '*.gguf' |
  Where-Object { $_.Name -notmatch 'mmproj' -and $_.FullName -notmatch '[\\/]\.cache[\\/]' } |
  Sort-Object Name

if (-not $ggufs) {
  throw "No model .gguf found under $modelDir"
}

# For split multi-part GGUFs, llama-server takes part 00001 and loads the rest automatically.
$splitParts = @($ggufs | Where-Object { $_.Name -match '-\d{5}-of-\d{5}\.gguf$' })
if ($splitParts.Count -gt 0) {
  $mainModel = ($splitParts | Where-Object { $_.Name -match '-00001-of-' } | Select-Object -First 1)
  if (-not $mainModel) { throw "Incomplete split GGUF under $modelDir (missing part 00001)" }
} else {
  $mainModel = $ggufs[0]
}

$mmproj = Get-ChildItem -Path $modelDir -Recurse -File -Filter '*mmproj*.gguf' |
  Where-Object { $_.FullName -notmatch '[\\/]\.cache[\\/]' } |
  Sort-Object Name |
  Select-Object -First 1

$cmdArgs = @(
  '-m', $mainModel.FullName,
  '-ngl', '999',
  '-fa', 'on',
  '-c', "$Ctx",
  '--split-mode', $defaults[$Rig].Split,
  '--host', $BindHost,
  '--port', "$Port"
)

if ($Rig -eq '3080ti') {
  $cmdArgs += @('-ctk', 'q8_0', '-ctv', 'q8_0')
}

if ($mmproj) {
  $cmdArgs += @('--mmproj', $mmproj.FullName)
}

Write-Host "== Rig: $Rig | Model: $Model | Context: $Ctx | Port: $Port"
Write-Host ("   Command: " + $LlamaServer + " " + ($cmdArgs -join ' '))

if ($DryRun) { return }

& $LlamaServer @cmdArgs
exit $LASTEXITCODE
