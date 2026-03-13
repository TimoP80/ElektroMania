<#
.SYNOPSIS
    Batch converts all XML files using the Python converter.

.DESCRIPTION
    This script uses the Python xml_to_json_converter.py to convert all XML files
    in the ElektroMania mod directories to JSON format.

.PARAMETER ModPath
    Specific mod to convert (e.g., "base", "examplemod"). If not specified, converts all mods.

.PARAMETER SkipExisting
    If specified, skips files that already have a .json equivalent.

.EXAMPLE
    .\Convert-AllXMLToJSON-Python.ps1
    Converts all XML files in all mods

.EXAMPLE
    .\Convert-AllXMLToJSON-Python.ps1 -ModPath "base"
    Converts only base mod XML files
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory=$false)]
    [string]$ModPath = "",
    
    [Parameter(Mandatory=$false)]
    [switch]$SkipExisting
)

# Script configuration
$ErrorActionPreference = "Stop"
$ScriptRoot = Split-Path -Parent $PSCommandPath
$ProjectRoot = Split-Path -Parent $ScriptRoot
$PythonConverter = Join-Path $ScriptRoot "xml_to_json_converter.py"
$ModsRoot = Join-Path $ProjectRoot "Data\Mods"

# Check if Python is available
try {
    $pythonVersion = python --version 2>&1
    Write-Host "Using Python: $pythonVersion" -ForegroundColor Cyan
}
catch {
    Write-Host "ERROR: Python not found. Please install Python 3.x" -ForegroundColor Red
    exit 1
}

# Check if converter script exists
if (-not (Test-Path $PythonConverter)) {
    Write-Host "ERROR: Python converter not found at: $PythonConverter" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host ("=" * 80) -ForegroundColor Cyan
Write-Host "ElektroMania XML to JSON Batch Converter (Python)" -ForegroundColor Cyan
Write-Host ("=" * 80) -ForegroundColor Cyan
Write-Host ""

# Determine which mods to convert
if ($ModPath) {
    $modDir = Join-Path $ModsRoot $ModPath
    if (-not (Test-Path $modDir)) {
        Write-Host "ERROR: Mod directory not found: $modDir" -ForegroundColor Red
        exit 1
    }
    $modsToConvert = @($modDir)
}
else {
    $modsToConvert = Get-ChildItem -Path $ModsRoot -Directory | Select-Object -ExpandProperty FullName
}

# Convert each mod
$totalStats = @{
    total = 0
    success = 0
    failed = 0
    skipped = 0
}

foreach ($modDir in $modsToConvert) {
    $modName = Split-Path $modDir -Leaf
    
    Write-Host ""
    Write-Host "Converting mod: $modName" -ForegroundColor Yellow
    Write-Host ("-" * 80) -ForegroundColor Gray
    
    # Build Python command
    $args = @(
        $PythonConverter,
        "--batch",
        $modDir
    )
    
    if ($SkipExisting) {
        $args += "--skip-existing"
    }
    
    # Run Python converter
    try {
        $output = & python $args 2>&1
        
        # Parse output for statistics
        $output | ForEach-Object {
            if ($_ -match "Total files:\s+(\d+)") { $totalStats.total += [int]$matches[1] }
            if ($_ -match "Successful:\s+(\d+)") { $totalStats.success += [int]$matches[1] }
            if ($_ -match "Failed:\s+(\d+)") { $totalStats.failed += [int]$matches[1] }
            if ($_ -match "Skipped:\s+(\d+)") { $totalStats.skipped += [int]$matches[1] }
            
            # Display output
            Write-Host $_
        }
    }
    catch {
        Write-Host "ERROR converting mod $modName : $_" -ForegroundColor Red
        $totalStats.failed++
    }
}

# Print overall summary
Write-Host ""
Write-Host ("=" * 80) -ForegroundColor Cyan
Write-Host "Overall Conversion Summary" -ForegroundColor Cyan
Write-Host ("=" * 80) -ForegroundColor Cyan
Write-Host ""
Write-Host "  Total files processed: $($totalStats.total)" -ForegroundColor White
Write-Host "  Successfully converted: $($totalStats.success)" -ForegroundColor Green
Write-Host "  Skipped (already exist): $($totalStats.skipped)" -ForegroundColor Yellow
Write-Host "  Failed: $($totalStats.failed)" -ForegroundColor Red
Write-Host ""

if ($totalStats.success -gt 0) {
    Write-Host "Conversion complete! JSON files created alongside XML files." -ForegroundColor Green
    Write-Host "Original XML files have been preserved." -ForegroundColor Cyan
}

Write-Host ""

# Exit with appropriate code
if ($totalStats.failed -gt 0) {
    exit 1
}
else {
    exit 0
}

