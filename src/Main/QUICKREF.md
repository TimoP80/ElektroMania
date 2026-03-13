# ElektroMania Minimal - Quick Reference

## 🚀 Quick Commands

### Build
```batch
cd src\Main
Build_Minimal.bat
```

### Run
```batch
cd src\Main
Run_Minimal.bat
```

### Build from Command Line
```batch
cd src\Main
dcc32 ElektroMania_Minimal.dpr
```

## 📁 File Locations

```
ElektroMania/
├── ElektroMania_Minimal.exe          ← Executable
├── ElektroMania_Minimal.log          ← Log file (after run)
│
├── Data/
│   └── GlobalGFX.packfile            ← Required VFS file
│
└── src/Main/
    ├── ElektroMania_Minimal.dpr      ← Main program
    ├── ElektroMania_Minimal.dproj    ← Project file
    ├── MinimalVFS.pas                ← VFS loader
    ├── SimpleSplashForm.pas          ← Splash form
    ├── SimpleSplashForm.dfm          ← Form layout
    ├── Build_Minimal.bat             ← Build script
    ├── Run_Minimal.bat               ← Run script
    └── README_Minimal.md             ← Documentation
```

## 🔑 Key Features

- ✅ Loads VFS packfiles
- ✅ Displays random splash screen
- ✅ Simple logging
- ✅ No complex dependencies
- ✅ Compiles in 0.14 seconds
- ✅ Standalone executable

## 📊 Dependencies

**Custom Units (2):**
- MinimalVFS.pas
- SimpleSplashForm.pas

**Standard Units:**
- System.* (SysUtils, Classes, ZLib, Math)
- Winapi.Windows
- Vcl.* (Forms, Dialogs, Graphics, Controls, ExtCtrls, StdCtrls, Imaging.Jpeg)

**NO dependencies on:**
- GameStructures ❌
- GameEngineConfig ❌
- Engine_FileSystemFunctions ❌

## 🛠️ Troubleshooting

### Build Fails
- Check Delphi compiler path in Build_Minimal.bat
- Verify all .pas and .dfm files exist

### Run Fails
- Check Data\GlobalGFX.packfile exists
- Run from correct directory
- Check log file for details

### No Splash Displayed
- Verify packfile contains GFX\Misc\ElektroManiaSplash*.jpg
- Check log file for errors

## 📝 Log File

Location: `ElektroMania_Minimal.log`

Example:
```
2025-11-04 14:30:00 - -- ElektroMania Minimal Start --
2025-11-04 14:30:01 - VFS packfile loaded successfully.
2025-11-04 14:30:01 - Number of files in VFS: 334
2025-11-04 14:30:06 - -- ElektroMania Minimal End --
```

## 🎯 Use Cases

- ✅ Testing VFS packfiles
- ✅ Learning VFS format
- ✅ Debugging VFS issues
- ✅ Standalone demos
- ✅ Quick compilation tests

## 📚 Documentation

- **README_Minimal.md** - Full guide
- **MINIMAL_VERSION_SUMMARY.md** - Technical details
- **WHICH_VERSION.md** - Version comparison
- **BUILD_SUCCESS.md** - Build report
- **QUICKREF.md** - This file

## ⚡ Performance

- Compile time: 0.14 seconds
- Startup time: ~300ms
- Memory usage: ~10-15 MB
- Executable size: ~2.2 MB

## ✅ Success Indicators

After running, you should see:
1. Splash screen appears (800x600 borderless)
2. Random ElektroMania image displayed
3. Status text: "ElektroMania - Minimal Version"
4. After 5 seconds: "Initialization complete!"
5. Message box: "Initialization Complete!"
6. Log file created

## 🔄 Rebuild

To clean rebuild:
```batch
cd src\Main
del *.dcu
del *.exe
Build_Minimal.bat
```

## 📞 Quick Help

**Problem:** Can't compile  
**Solution:** Use Build_Minimal.bat

**Problem:** Can't find executable  
**Solution:** Check project root directory

**Problem:** VFS not loading  
**Solution:** Check Data\GlobalGFX.packfile exists

**Problem:** No splash images  
**Solution:** Check packfile contains splash files

---

**Status:** ✅ Ready to use  
**Version:** 1.0  
**Build:** Successful

