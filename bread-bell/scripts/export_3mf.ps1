# Regenerate all print-ready 3MF plates from bread_bell.scad using OpenSCAD
param(
    [string]$OpenSCAD = "C:\Program Files\OpenSCAD\openscad.com"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$OutDir = Join-Path $RepoRoot "3mf"
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$Parts = @(
    @{ Name = "01_base_tray";      Part = "base_tray" },
    @{ Name = "02_bell_dome";      Part = "bell_dome" },
    @{ Name = "03_vent_dial";      Part = "vent_dial" },
    @{ Name = "04_vent_retainer";  Part = "vent_retainer" },
    @{ Name = "05_bell_knob";      Part = "bell_knob" },
    @{ Name = "06_hardware_plate"; Part = "hardware_plate" }
)

foreach ($item in $Parts) {
    $outFile = Join-Path $OutDir ($item.Name + ".3mf")
    $tmpScad = Join-Path ([System.IO.Path]::GetTempPath()) ("bread_bell_" + $item.Name + ".scad")
    $scadPath = (Join-Path $RepoRoot "bread_bell.scad") -replace '\\', '/'
    Set-Content -Path $tmpScad -Value "include <$scadPath>`npart = `"$($item.Part)`";`n" -Encoding Ascii
    Write-Host "Exporting $outFile ..."
    & $OpenSCAD -o $outFile $tmpScad
    $code = $LASTEXITCODE
    Remove-Item -Force $tmpScad
    if ($code -ne 0) {
        throw "OpenSCAD failed exporting $outFile (exit code $code)"
    }
}

Write-Host "Done. All 3MF files written to $OutDir"
