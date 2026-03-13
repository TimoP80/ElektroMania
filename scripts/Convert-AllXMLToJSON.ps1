<#
.SYNOPSIS
    Batch converts all XML files in ElektroMania mod directories to JSON format.

.DESCRIPTION
    This script recursively finds all XML files in the Data/Mods directory and converts
    them to JSON format using the XMLtoJSON.exe converter. It preserves the original
    XML files and creates corresponding .json files alongside them.

.PARAMETER ModPath
    Specific mod to convert (e.g., "base", "examplemod"). If not specified, converts all mods.

.PARAMETER ConverterPath
    Path to the XMLtoJSON.exe converter. Defaults to src\Converter\XMLtoJSON.exe

.PARAMETER BackupOriginals
    If specified, creates .xml.bak backup files before conversion.

.PARAMETER SkipExisting
    If specified, skips files that already have a .json equivalent.

.EXAMPLE
    .\Convert-AllXMLToJSON.ps1
    Converts all XML files in all mods

.EXAMPLE
    .\Convert-AllXMLToJSON.ps1 -ModPath "base" -BackupOriginals
    Converts only base mod XML files and creates backups

.EXAMPLE
    .\Convert-AllXMLToJSON.ps1 -SkipExisting
    Converts only XML files that don't have JSON equivalents yet
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory=$false)]
    [string]$ModPath = "",
    
    [Parameter(Mandatory=$false)]
    [string]$ConverterPath = "src\Converter\XMLtoJSON.exe",
    
    [Parameter(Mandatory=$false)]
    [switch]$BackupOriginals,
    
    [Parameter(Mandatory=$false)]
    [switch]$SkipExisting,
    
    [Parameter(Mandatory=$false)]
    [switch]$DryRun
)

# Script configuration
$ErrorActionPreference = "Continue"
$ScriptRoot = Split-Path -Parent $PSScriptRoot
if (-not $ScriptRoot) { $ScriptRoot = "." }

# Paths
$ProjectRoot = Resolve-Path (Join-Path $ScriptRoot "..")
$ConverterExe = Join-Path $ProjectRoot $ConverterPath
$ModsRoot = Join-Path $ProjectRoot "Data\Mods"

# Statistics
$script:TotalFiles = 0
$script:SuccessCount = 0
$script:FailCount = 0
$script:SkipCount = 0
$script:FailedFiles = @()

# Colors for output
$ColorSuccess = "Green"
$ColorError = "Red"
$ColorWarning = "Yellow"
$ColorInfo = "Cyan"

function Write-Header {
    param([string]$Text)
    Write-Host ""
    Write-Host ("=" * 80) -ForegroundColor $ColorInfo
    Write-Host $Text -ForegroundColor $ColorInfo
    Write-Host ("=" * 80) -ForegroundColor $ColorInfo
    Write-Host ""
}

function Write-Status {
    param(
        [string]$Message,
        [string]$Color = "White"
    )
    Write-Host "  $Message" -ForegroundColor $Color
}

function Convert-XMLFile {
    param(
        [string]$XmlPath,
        [string]$JsonPath
    )
    
    $script:TotalFiles++
    $fileName = Split-Path $XmlPath -Leaf
    
    # Check if JSON already exists and skip if requested
    if ($SkipExisting -and (Test-Path $JsonPath)) {
        Write-Status "SKIP: $fileName (JSON already exists)" $ColorWarning
        $script:SkipCount++
        return $true
    }
    
    # Backup original if requested
    if ($BackupOriginals -and -not $DryRun) {
        $backupPath = "$XmlPath.bak"
        if (-not (Test-Path $backupPath)) {
            Copy-Item $XmlPath $backupPath -Force
            Write-Status "Created backup: $fileName.bak" "Gray"
        }
    }
    
    # Dry run - just report what would be done
    if ($DryRun) {
        Write-Status "WOULD CONVERT: $fileName" $ColorInfo
        $script:SuccessCount++
        return $true
    }
    
    # Perform conversion
    try {
        $output = & $ConverterExe $XmlPath $JsonPath 2>&1
        
        if ($LASTEXITCODE -eq 0 -and (Test-Path $JsonPath)) {
            Write-Status "OK: $fileName" $ColorSuccess
            $script:SuccessCount++
            return $true
        }
        else {
            Write-Status "FAIL: $fileName - $output" $ColorError
            $script:FailCount++
            $script:FailedFiles += $XmlPath
            return $false
        }
    }
    catch {
        Write-Status "ERROR: $fileName - $($_.Exception.Message)" $ColorError
        $script:FailCount++
        $script:FailedFiles += $XmlPath
        return $false
    }
}

function Convert-ModDirectory {
    param([string]$ModDir)
    
    $modName = Split-Path $ModDir -Leaf
    Write-Header "Converting mod: $modName"
    
    # Find all XML files in this mod
    $xmlFiles = Get-ChildItem -Path $ModDir -Filter "*.xml" -Recurse -File
    
    if ($xmlFiles.Count -eq 0) {
        Write-Status "No XML files found in $modName" $ColorWarning
        return
    }
    
    Write-Status "Found $($xmlFiles.Count) XML files" $ColorInfo
    Write-Host ""
    
    foreach ($xmlFile in $xmlFiles) {
        $jsonPath = [System.IO.Path]::ChangeExtension($xmlFile.FullName, ".json")
        Convert-XMLFile -XmlPath $xmlFile.FullName -JsonPath $jsonPath
    }
}

# Main script execution
Write-Header "ElektroMania XML to JSON Batch Converter"

# Validate converter exists
if (-not (Test-Path $ConverterExe)) {
    Write-Host "ERROR: Converter not found at: $ConverterExe" -ForegroundColor $ColorError
    Write-Host "Please build the converter first or specify correct path with -ConverterPath" -ForegroundColor $ColorError
    exit 1
}

Write-Status "Converter: $ConverterExe" $ColorInfo
Write-Status "Mods Root: $ModsRoot" $ColorInfo

if ($DryRun) {
    Write-Status "DRY RUN MODE - No files will be modified" $ColorWarning
}

Write-Host ""

# Determine which mods to convert
if ($ModPath) {
    $modDir = Join-Path $ModsRoot $ModPath
    if (-not (Test-Path $modDir)) {
        Write-Host "ERROR: Mod directory not found: $modDir" -ForegroundColor $ColorError
        exit 1
    }
    Convert-ModDirectory -ModDir $modDir
}
else {
    # Convert all mods
    $modDirs = Get-ChildItem -Path $ModsRoot -Directory
    
    foreach ($modDir in $modDirs) {
        Convert-ModDirectory -ModDir $modDir.FullName
        Write-Host ""
    }
}

# Print summary
Write-Header "Conversion Summary"
Write-Host ""
Write-Host "  Total files processed: $script:TotalFiles" -ForegroundColor White
Write-Host "  Successfully converted: $script:SuccessCount" -ForegroundColor $ColorSuccess
Write-Host "  Skipped (already exist): $script:SkipCount" -ForegroundColor $ColorWarning
Write-Host "  Failed: $script:FailCount" -ForegroundColor $ColorError
Write-Host ""

if ($script:FailCount -gt 0) {
    Write-Host "Failed files:" -ForegroundColor $ColorError
    foreach ($file in $script:FailedFiles) {
        Write-Host "  - $file" -ForegroundColor $ColorError
    }
    Write-Host ""
}

if ($DryRun) {
    Write-Host "This was a DRY RUN. No files were actually converted." -ForegroundColor $ColorWarning
    Write-Host "Run without -DryRun to perform actual conversion." -ForegroundColor $ColorWarning
}
elseif ($script:SuccessCount -gt 0) {
    Write-Host "Conversion complete! JSON files created alongside XML files." -ForegroundColor $ColorSuccess
    Write-Host "Original XML files have been preserved." -ForegroundColor $ColorInfo
}

Write-Host ""

# Exit with appropriate code
if ($script:FailCount -gt 0) {
    exit 1
}
else {
    exit 0
}

