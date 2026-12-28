# Regenerate all print-ready 3MF plates from cevapcici_extruder.scad using OpenSCAD
param(
    [string]$OpenSCAD = "C:\Program Files\OpenSCAD\openscad.com"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$OutDir = Join-Path $RepoRoot "3mf"
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$Parts = @(
    @{ Name = "01_extruder_barrel"; Part = "extruder_barrel" },
    @{ Name = "02_extruder_piston"; Part = "extruder_piston" },
    @{ Name = "03_full_plate";      Part = "full_plate" }
)

foreach ($item in $Parts) {
    $outFile = Join-Path $OutDir ($item.Name + ".3mf")
    $tmpScad = Join-Path ([System.IO.Path]::GetTempPath()) ("cevapcici_" + $item.Name + ".scad")
    $scadPath = (Join-Path $RepoRoot "cevapcici_extruder.scad") -replace '\\', '/'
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
