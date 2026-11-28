# Launch the authoring engine on this project.
#
#   scripts\run.ps1                     # boots to the engine's fallback menu
#   scripts\run.ps1 maps\start.prl      # any args forward to postretro-tool run
#
# Uses the engine install at $env:POSTRETRO_ROOT (default: ~\Tools\postretro-sdk),
# a published PostRetro SDK build.
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$engineRoot = if ($env:POSTRETRO_ROOT) { $env:POSTRETRO_ROOT } else { Join-Path $HOME 'Tools\postretro-sdk' }
if (-not (Test-Path $engineRoot)) {
    Write-Error "Engine install not found at '$engineRoot'. Set POSTRETRO_ROOT to a published SDK build."
}
$engineRoot = (Resolve-Path $engineRoot).Path
$tool = Join-Path $engineRoot 'bin\postretro-tool.exe'
if (-not (Test-Path $tool)) { Write-Error "$tool not found." }

Push-Location $repoRoot
try {
    & $tool run --install-root $engineRoot @args
    exit $LASTEXITCODE
} finally {
    Pop-Location
}
