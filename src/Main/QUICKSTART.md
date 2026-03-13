# ElektroMania Simple - Quick Start Guide

## 🚀 Get Started in 3 Steps

### Step 1: Build
```
Double-click: Build_Simple.bat
```

### Step 2: Run
```
Double-click: Run_Simple.bat
```

### Step 3: Enjoy!
Watch the splash screen appear with a random ElektroMania image!

---

## 📋 Prerequisites

✅ Delphi installed (tested with Delphi 10.3 Rio)  
✅ VFS packfiles exist:
   - `Data\GlobalGFX.packfile`
   - `Data\ArtistPhotosResource.packfile`

---

## 🔧 If Build Fails

### Error: "Compiler not found"
**Fix:** Edit `Build_Simple.bat` and update this line:
```batch
set DELPHI_BIN=C:\Program Files (x86)\Embarcadero\Studio\20.0\bin
```
Change to match your Delphi installation path.

### Error: "Unit not found"
**Fix:** Open `ElektroMania_Simple.dproj` in Delphi IDE and build from there.
The project file includes all necessary search paths.

---

## 🔍 If Run Fails

### Error: "VFS packfiles not found"
**Fix:** Make sure you're running from the ElektroMania root directory where the `Data` folder exists.

### Error: "No splash screen images found"
**Fix:** The `GlobalGFX.packfile` needs to contain files matching:
```
GFX\Misc\ElektroManiaSplash*.jpg
```

---

## 📝 Check the Log

After running, check `ElektroMania_Simple.log` for details:

**Successful run looks like:**
```
-- ElektroMania Simple Start --
Game path: C:\CodeProjects\ElektroMania
-- InitConfig --
-- Loading VFS packfiles --
GFX INIT!
Opened VFSP file ... :: 334 file(s)
VFS packfiles loaded successfully.
-- Creating Splash Screen --
DisplayNewSplash: Found 93 splash screen images.
chose splash screen GFX\Misc\ElektroManiaSplash39.jpg
Splash screen displayed. Waiting...
-- ElektroMania Simple End --
```

---

## 📚 More Information

- **Full Documentation:** `README_Simple.md`
- **Architecture Details:** `ARCHITECTURE.md`
- **Project Summary:** `../../SIMPLE_VERSION_SUMMARY.md`

---

## 🎯 What You'll See

1. **Splash Screen** appears with random ElektroMania artwork
2. **Status Text** shows "ElektroMania - Simple Version"
3. **Wait 5 seconds** while viewing the splash
4. **Status Updates** to "Initialization complete!"
5. **Message Box** confirms successful completion
6. **Application Exits**

---

## 💡 Tips

- **View Log:** The run script offers to show the log file after execution
- **Multiple Runs:** Each run selects a different random splash screen
- **Fast Testing:** Just double-click `Run_Simple.bat` repeatedly to see different splashes

---

## 🛠️ Customization

Want to modify the wait time? Edit `ElektroMania_Simple.dpr`:

```pascal
// Change this line (currently 5000ms = 5 seconds)
Sleep(5000);

// To something else, e.g., 10 seconds:
Sleep(10000);
```

Then rebuild with `Build_Simple.bat`.

---

## ✅ Success Checklist

- [ ] Built successfully (no errors)
- [ ] Executable created: `ElektroMania_Simple.exe`
- [ ] Splash screen displays
- [ ] Random image shown
- [ ] Completion message appears
- [ ] Log file created
- [ ] No errors in log

---

## 🆘 Still Having Issues?

1. Check `ElektroMania_Simple.log` for error details
2. Verify all files exist in correct locations
3. Try building in Delphi IDE instead of batch file
4. Check file permissions on Data folder
5. Ensure VFS packfiles are not corrupted

---

## 🎉 Next Steps

Once the simple version works, you can:

1. **Study the code** - See how VFS loading works
2. **Extend it** - Add more features from the full version
3. **Experiment** - Modify splash screen behavior
4. **Learn** - Understand the VFS architecture

---

**Happy coding!** 🚀

