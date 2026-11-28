# Build the diagnostic runtime and create a readable executable name.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Push-Location $root
try {
    & cargo build --locked --profile diag -p victory --features diagnostics
    if ($LASTEXITCODE -ne 0) { throw "Build failed with exit code $LASTEXITCODE" }
    $folder = Join-Path $root 'target\diag'
    $source = Join-Path $folder 'victory.exe'
    $target = Join-Path $folder 'GTA 6 Port by Arafanh.exe'
    Copy-Item -LiteralPath $source -Destination $target -Force
    Write-Host "Built: $target"
} finally { Pop-Location }
