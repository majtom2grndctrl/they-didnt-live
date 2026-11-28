# Compile one map, or every map, under content\base\maps\.
#
#   scripts\build-map.ps1           # build every content\base\maps\*.map
#   scripts\build-map.ps1 start     # build content\base\maps\start.map
#
# Uses the engine install at $env:POSTRETRO_ROOT (default: ~\Tools\postretro-sdk).
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$engineRoot = if ($env:POSTRETRO_ROOT) { $env:POSTRETRO_ROOT } else { Join-Path $HOME 'Tools\postretro-sdk' }
if (-not (Test-Path $engineRoot)) {
    Write-Error "Engine install not found at '$engineRoot'. Set POSTRETRO_ROOT to a published SDK build."
}
$prlBuild = Join-Path (Resolve-Path $engineRoot).Path 'bin\prl-build.exe'
if (-not (Test-Path $prlBuild)) { Write-Error "$prlBuild not found." }

Push-Location $repoRoot
try {
    $mapsDir = 'content\base\maps'
    $names = if ($args.Count -gt 0) { $args } else {
        Get-ChildItem "$mapsDir\*.map" | ForEach-Object { $_.BaseName }
    }
    if (-not $names) { Write-Error "No .map files in $mapsDir." }

    foreach ($name in $names) {
        $name = $name -replace '\.map$', ''
        $src = "$mapsDir\$name.map"
        if (-not (Test-Path $src)) { Write-Error "$src does not exist." }
        Write-Host "==> $src"
        # --baked-root names the directory that CONTAINS materials/ (baked, not
        # baked\materials). It must match what the engine reads; postretro-tool
        # run passes the engine this same baked\.
        & $prlBuild $src --baked-root baked --cache-dir .build-caches\prl-cache -o "$mapsDir\$name.prl"
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }
} finally {
    Pop-Location
}
