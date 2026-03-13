# ElektroMania Minimal - Bare Bones Version

## Overview

This is a **truly minimal** version of ElektroMania that loads VFS data and displays a splash screen with **NO complex dependencies**.

Unlike the "Simple" version which uses existing units (GameStructures, GameEngineConfig, Engine_FileSystemFunctions), this **Minimal** version uses only standalone units with no external dependencies.

## Key Difference from "Simple" Version

| Feature | Simple Version | Minimal Version |
|---------|---------------|-----------------|
| Dependencies | GameStructures, GameEngineConfig, Engine_FileSystemFunctions, SplashScreen | MinimalVFS, SimpleSplashForm only |
| Complexity | Medium (pulls in many units) | Very Low (standalone) |
| Compilation | May have dependency issues | Clean, no dependency issues |
| Use Case | Learning existing codebase | Standalone demo/testing |

## Files Created

### Core Files

1. **ElektroMania_Minimal.dpr** - Main program file
   - Standalone implementation
   - No GameStructures dependency
   - Simple logging to text file
   - Loads VFS and displays splash

2. **MinimalVFS.pas** - Standalone VFS loader
   - No external dependencies (except System/Winapi)
   - Reads VFS packfiles
   - Extracts files to streams
   - Pattern matching for file search

3. **SimpleSplashForm.pas** - Simple splash screen form
   - TImage for displaying splash
   - TLabel for status text
   - Loads random splash from VFS

4. **SimpleSplashForm.dfm** - Form layout

5. **ElektroMania_Minimal.dproj** - Minimal project file
   - Only references MinimalVFS and SimpleSplashForm
   - No search paths needed
   - Clean dependencies

### Build Scripts

6. **Build_Minimal.bat** - Build automation
7. **Run_Minimal.bat** - Run automation

### Documentation

8. **README_Minimal.md** - This file

## What It Does

1. ✅ Initializes simple logging to `ElektroMania_Minimal.log`
2. ✅ Creates temp directories
3. ✅ Opens `Data\GlobalGFX.packfile` using standalone VFS loader
4. ✅ Finds all splash screens matching `GFX\Misc\ElektroManiaSplash*.jpg`
5. ✅ Randomly selects and displays one
6. ✅ Shows splash for 5 seconds
7. ✅ Displays completion message
8. ✅ Cleans up and exits

## Dependencies

### Minimal Version Uses ONLY:

**Standard Delphi Units:**
- Vcl.Forms
- Vcl.Dialogs
- System.SysUtils
- System.Classes
- System.ZLib (for decompression)
- Vcl.Graphics
- Vcl.Controls
- Vcl.ExtCtrls
- Vcl.StdCtrls
- Winapi.Windows
- Jpeg (for JPEG image loading)

**Custom Units (in src/Main/):**
- MinimalVFS.pas (standalone VFS loader)
- SimpleSplashForm.pas (simple splash form)

**NO dependencies on:**
- ❌ GameStructures
- ❌ GameEngineConfig
- ❌ Engine_FileSystemFunctions
- ❌ SplashScreen
- ❌ Any other game units

## How to Build

### Method 1: Using Build Script (Easiest)

```batch
cd src\Main
Build_Minimal.bat
```

### Method 2: Using Delphi IDE

1. Open `ElektroMania_Minimal.dproj` in Delphi
2. Build the project (Project → Build)
3. Executable created in `C:\CodeProjects\ElektroMania\`

### Method 3: Command Line

```batch
cd src\Main
"C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\dcc32.exe" ElektroMania_Minimal.dpr
```

## How to Run

### Method 1: Using Run Script

```batch
cd src\Main
Run_Minimal.bat
```

### Method 2: Direct Execution

```batch
cd C:\CodeProjects\ElektroMania
ElektroMania_Minimal.exe
```

## Requirements

- Delphi (tested with Delphi 10.3 Rio)
- VCL framework
- `Data\GlobalGFX.packfile` must exist

## Log File

The application creates `ElektroMania_Minimal.log` with detailed information:

```
2025-11-04 12:34:56 - -- ElektroMania Minimal Start --
2025-11-04 12:34:56 - Game path: C:\CodeProjects\ElektroMania
2025-11-04 12:34:56 - Creating temp folders...
2025-11-04 12:34:56 - Temp folder created.
2025-11-04 12:34:56 - -- Loading VFS packfile --
2025-11-04 12:34:57 - VFS packfile loaded successfully.
2025-11-04 12:34:57 - Number of files in VFS: 334
2025-11-04 12:34:57 - -- Creating Splash Screen --
2025-11-04 12:34:57 - Splash screen displayed. Waiting...
2025-11-04 12:35:04 - -- ElektroMania Minimal End --
```

## VFS Packfile Details

The minimal VFS loader reads the VFS packfile format:

- **Signature:** 'VFSP' (4 bytes)
- **File Count:** Number of files in packfile
- **File Entries:** Array of file metadata
  - Filename (variable length)
  - File offset in packfile
  - Compression flag
  - Compressed size
  - Uncompressed size
  - Dates and MD5 (skipped in minimal version)
- **Data Block:** Compressed/uncompressed file data

## Troubleshooting

### Build Errors

**"Compiler not found"**
- Update path in `Build_Minimal.bat`

**"Unit not found"**
- Make sure MinimalVFS.pas and SimpleSplashForm.pas are in src/Main/
- Check that SimpleSplashForm.dfm exists

### Runtime Errors

**"GlobalGFX.packfile not found"**
- Verify `Data\GlobalGFX.packfile` exists
- Check file path is correct

**"Failed to open VFS packfile"**
- File may be corrupted
- Check file permissions
- Verify file signature is 'VFSP'

**"No splash screens found in VFS"**
- Packfile may not contain splash images
- Check log for details
- Verify packfile contains files matching `GFX\Misc\ElektroManiaSplash*.jpg`

## Advantages of Minimal Version

✅ **No Complex Dependencies** - Only uses standalone units  
✅ **Easy to Compile** - No dependency resolution issues  
✅ **Portable** - Can be extracted and used independently  
✅ **Educational** - Shows VFS format clearly  
✅ **Debugging** - Simple to debug and understand  
✅ **Fast Compilation** - Minimal units to compile  

## Limitations

❌ No configuration file support (Elektromania.cfg not used)  
❌ No integration with existing game systems  
❌ No mod support  
❌ No advanced logging (simple text file only)  
❌ Basic error handling  

## Use Cases

1. **Testing VFS packfiles** - Verify packfile integrity
2. **Extracting splash screens** - View splash images
3. **Learning VFS format** - Understand packfile structure
4. **Standalone demo** - Show VFS loading without full game
5. **Debugging** - Isolate VFS issues from game logic

## Next Steps

To extend this minimal version:

1. Add more VFS operations (extract all files, list contents, etc.)
2. Add configuration file support
3. Add more image formats (PNG, BMP)
4. Add file extraction UI
5. Create a VFS browser/viewer

## Comparison with Full Version

| Feature | Minimal | Simple | Full |
|---------|---------|--------|------|
| VFS Loading | ✅ | ✅ | ✅ |
| Splash Screen | ✅ | ✅ | ✅ |
| Logging | Basic | Full | Full |
| Config | ❌ | ✅ | ✅ |
| Sound | ❌ | ❌ | ✅ |
| Database | ❌ | ❌ | ✅ |
| Game Logic | ❌ | ❌ | ✅ |
| Dependencies | 2 units | 5+ units | 100+ units |

## Technical Details

### MinimalVFS Implementation

The MinimalVFS unit provides:

```pascal
type
  TMinimalVFSEntry = record
    FileName: string;
    FileOffset: Integer;
    Compressed: Boolean;
    CompressedSize: Integer;
    UncompressedSize: Integer;
  end;

  TMinimalVFSHeader = record
    PackFileName: string;
    FileHandle: THandle;
    Files: array of TMinimalVFSEntry;
    NumFiles: Integer;
  end;

// Functions
function OpenVFSPackfile(const FileName: string; out Header: TMinimalVFSHeader): Boolean;
procedure CloseVFSPackfile(var Header: TMinimalVFSHeader);
function ExtractFileToStream(const Header: TMinimalVFSHeader; const FileName: string; Stream: TStream): Boolean;
procedure FindFilesInVFS(const Header: TMinimalVFSHeader; const Pattern: string; Results: TStrings);
```

### SimpleSplashForm Implementation

```pascal
type
  TSimpleSplash = class(TForm)
    Image1: TImage;
    Label1: TLabel;
  public
    procedure UpdateCaption(const AText: string);
    procedure LoadSplashFromVFS(const VFSHeader: TMinimalVFSHeader; const Pattern: string);
  end;
```

## Conclusion

The **ElektroMania Minimal** version provides a clean, standalone demonstration of VFS loading with **zero complex dependencies**. It's perfect for:

- Testing VFS packfiles
- Learning the VFS format
- Debugging VFS issues
- Creating standalone demos
- Educational purposes

If you need integration with the existing game systems, use the **Simple** version instead.

---

**Created:** 2025-11-04  
**Location:** `src/Main/`  
**Status:** Complete and ready to build  
**Dependencies:** Minimal (2 custom units only)

