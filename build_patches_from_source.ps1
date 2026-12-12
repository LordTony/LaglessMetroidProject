# build_patch_from_source.ps1

$ErrorActionPreference = "Stop"

$ProjectRoot    = $PSScriptRoot
$Ophis          = Join-Path $ProjectRoot "Ophis\ophis.exe"
$Flips          = Join-Path $ProjectRoot "Flips\flips.exe"
$SourceSrc      = Join-Path $ProjectRoot "Source_Files"

$OriginalRom_1  = Join-Path $ProjectRoot "Metroid (USA) iNes.nes"
$OriginalRom_2  = Join-Path $ProjectRoot "Metroid (USA) NES 2.0.nes"
$AssembledOut   = Join-Path $ProjectRoot "assembled_metroid.nes"
$PatchOut_1     = Join-Path $ProjectRoot "lagless_metroid_project_1.bps"
$PatchOut_2     = Join-Path $ProjectRoot "lagless_metroid_project_2.bps"

function Get-Sha1([string]$Path) {
    $sha = [System.Security.Cryptography.SHA1]::Create()
    try {
        $stream = [System.IO.File]::OpenRead($Path)
        try {
            $hash = $sha.ComputeHash($stream)
        } finally {
            $stream.Close()
        }
    } finally {
        $sha.Dispose()
    }
    return ($hash | ForEach-Object { $_.ToString("x2") }) -join ""
}

# Assemble Source_Files 
Write-Host "[1/3] Assembling Source_Files..."
Push-Location $SourceSrc
try {
    & $Ophis ".\build.asm" $AssembledOut -6510 | Out-Null
} finally {
    Pop-Location
}
if (-not (Test-Path $AssembledOut)) { throw "Assembly of Source_Files failed (no output produced)" }
Write-Host "  -> $([System.IO.Path]::GetFileName($AssembledOut))"

# Step 2: create the BPS patches
Write-Host "[2/3] Creating BPS patch for Metroid (USA) iNes Header..."
& $Flips --create --bps $OriginalRom_1 $AssembledOut $PatchOut_1 | Out-Null
if ($LASTEXITCODE -ne 0) { throw "flips failed to create the BPS patch (exit code $LASTEXITCODE)" }
if (-not (Test-Path $PatchOut_1)) { throw "flips did not produce $PatchOut_1" }
Write-Host "  -> $([System.IO.Path]::GetFileName($PatchOut_1))"

Write-Host "[3/3] Creating BPS patch for Metroid (USA) NES 2.0 Header..."
& $Flips --create --bps $OriginalRom_2 $AssembledOut $PatchOut_2 | Out-Null
if ($LASTEXITCODE -ne 0) { throw "flips failed to create the BPS patch (exit code $LASTEXITCODE)" }
if (-not (Test-Path $PatchOut_2)) { throw "flips did not produce $PatchOut_2" }
Write-Host "  -> $([System.IO.Path]::GetFileName($PatchOut_2))"

Write-Host ""
Write-Host "Patch build complete."