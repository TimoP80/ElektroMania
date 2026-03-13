# ElektroMania XML to JSON Conversion Scripts

This directory contains tools for converting XML data files to JSON format.

## Quick Start

### Convert All Mods (Recommended)
```powershell
# Using Python converter (recommended)
.\Convert-AllXMLToJSON-Python.ps1
```

### Convert Specific Mod
```powershell
# Convert only base mod
.\Convert-AllXMLToJSON-Python.ps1 -ModPath "base"

# Convert only examplemod
.\Convert-AllXMLToJSON-Python.ps1 -ModPath "examplemod"
```

### Skip Already Converted Files
```powershell
.\Convert-AllXMLToJSON-Python.ps1 -SkipExisting
```

## Available Tools

### 1. xml_to_json_converter.py (Recommended)
Python-based converter with robust XML parsing and JSON generation.

**Requirements:**
- Python 3.x

**Single File Conversion:**
```bash
python xml_to_json_converter.py input.xml output.json
```

**Batch Conversion:**
```bash
# Convert all XML files in directory
python xml_to_json_converter.py --batch Data/Mods/base

# Skip existing JSON files
python xml_to_json_converter.py --batch Data/Mods/base --skip-existing

# Compact JSON (no indentation)
python xml_to_json_converter.py input.xml output.json --compact
```

**Features:**
- ✅ Handles nested structures
- ✅ Converts repeated elements to arrays
- ✅ Preserves attributes (prefixed with @)
- ✅ UTF-8 encoding
- ✅ Pretty-printed output
- ✅ Detailed error messages

### 2. Convert-AllXMLToJSON-Python.ps1
PowerShell wrapper for the Python converter.

**Usage:**
```powershell
# Convert all mods
.\Convert-AllXMLToJSON-Python.ps1

# Convert specific mod
.\Convert-AllXMLToJSON-Python.ps1 -ModPath "base"

# Skip existing files
.\Convert-AllXMLToJSON-Python.ps1 -SkipExisting
```

**Features:**
- Easy-to-use PowerShell interface
- Aggregated statistics across mods
- Color-coded output
- Error handling

### 3. Convert-AllXMLToJSON.ps1
PowerShell script using Delphi XMLtoJSON.exe converter.

**Requirements:**
- Compiled XMLtoJSON.exe in src/Converter/

**Usage:**
```powershell
# Dry run (see what would be converted)
.\Convert-AllXMLToJSON.ps1 -DryRun

# Convert with backups
.\Convert-AllXMLToJSON.ps1 -BackupOriginals

# Skip existing files
.\Convert-AllXMLToJSON.ps1 -SkipExisting

# Convert specific mod
.\Convert-AllXMLToJSON.ps1 -ModPath "base"
```

**Features:**
- Backup original files option
- Dry-run mode
- Detailed statistics
- Custom converter path support

## JSON Format

### Attributes
XML attributes are prefixed with `@`:
```xml
<MapFile name="test.xml">Description</MapFile>
```
```json
{
  "@name": "test.xml",
  "#text": "Description"
}
```

### Arrays
Repeated elements become JSON arrays:
```xml
<Root>
  <Item>First</Item>
  <Item>Second</Item>
</Root>
```
```json
{
  "Root": {
    "Item": ["First", "Second"]
  }
}
```

### Simple Elements
Simple text elements become string values:
```xml
<Title>ElektroMania</Title>
```
```json
{
  "Title": "ElektroMania"
}
```

## Troubleshooting

### Python Not Found
Install Python 3.x from https://www.python.org/downloads/

### Conversion Fails
Check if XML file is well-formed:
```bash
python -c "import xml.etree.ElementTree as ET; ET.parse('file.xml')"
```

### Permission Denied
Run PowerShell as Administrator or adjust execution policy:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## File Locations

```
ElektroMania/
├── scripts/
│   ├── xml_to_json_converter.py          # Python converter
│   ├── Convert-AllXMLToJSON-Python.ps1   # PowerShell wrapper (Python)
│   ├── Convert-AllXMLToJSON.ps1          # PowerShell script (Delphi)
│   └── README.md                         # This file
├── src/
│   └── Converter/
│       ├── XMLtoJSON.exe                 # Delphi converter
│       └── XMLToJSONConverter.pas        # Delphi source
└── Data/
    └── Mods/
        ├── base/                         # Base mod data
        └── examplemod/                   # Example mod data
```

## Best Practices

1. **Always backup** before batch conversion
2. **Test on one file** before batch processing
3. **Use --skip-existing** to avoid overwriting manual edits
4. **Validate JSON** after conversion
5. **Keep XML files** as backup during transition

## Examples

### Convert Single File
```bash
cd scripts
python xml_to_json_converter.py ../Data/Mods/base/ModInfo.xml ../Data/Mods/base/ModInfo.json
```

### Convert All Base Mod Files
```bash
cd scripts
python xml_to_json_converter.py --batch ../Data/Mods/base
```

### Convert All Mods (PowerShell)
```powershell
cd scripts
.\Convert-AllXMLToJSON-Python.ps1
```

### Dry Run to See What Would Be Converted
```powershell
.\Convert-AllXMLToJSON.ps1 -DryRun
```

## Support

For issues or questions:
1. Check the conversion logs
2. Validate XML file syntax
3. Review the documentation in `docs/`
4. Check failed files list in conversion summary

## Version History

- **v1.0** (2025-11-04)
  - Initial release
  - Python converter with batch support
  - PowerShell wrapper scripts
  - Successfully converted 76/79 files (96.2%)

