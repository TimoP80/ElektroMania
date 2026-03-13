# ElektroMania Simple - Bare Bones Version

## Overview

This is a minimal, bare bones version of ElektroMania that demonstrates the core functionality:
- Loading data from VFS (Virtual File System) packfiles
- Displaying a splash screen from the VFS

## Files Created

1. **ElektroMania_Simple.dpr** - Main program file
2. **ElektroMania_Simple.dproj** - Delphi project file
3. **Build_Simple.bat** - Batch script to compile the project
4. **Run_Simple.bat** - Batch script to run the compiled executable
5. **README_Simple.md** - This documentation file

## What It Does

The simple version performs the following operations:

1. **Initializes Logging** - Creates a log file (`ElektroMania_Simple.log`) to track execution
2. **Sets Up Environment** - Configures floating point settings and decimal separator
3. **Creates Temp Directory** - Ensures `Data\Temp` folder exists
4. **Loads VFS Packfiles** - Opens the following VFS packfiles:
   - `Data\ArtistPhotosResource.packfile` - Contains artist photos
   - `Data\GlobalGFX.packfile` - Contains global graphics including splash screens
5. **Displays Splash Screen** - Shows a random splash screen from the VFS for 5 seconds
6. **Cleanup** - Properly closes VFS handles

## Dependencies

The simple version uses the following units:

- **GameStructures.pas** - Core game data structures and logging functions
- **GameEngineConfig.pas** - Configuration management
- **vfsengine.pas** - Virtual File System engine
- **Engine_FileSystemFunctions.pas** - VFS helper functions
- **SplashScreen.pas** - Splash screen form

### Search Paths

The project includes all src subdirectories in the search path:
- Artist, Bass, Bio, Blog, Character, Collaborators, Compilation
- Computer, Config, Contract, Converter, Countries, Cue, CustomTracks
- DBX, Data, DigitalFormat, DiscoGS, Editor, Engine
- GPT, GPU, Game, GameStructures, Genres, Hardware
- MD5, Main, NameGenerator, Other, SongNames, Sound, WebSnippets

This ensures the compiler can find all required units and dependencies.

## How to Build

### Method 1: Using Build Script (Easiest)

1. Double-click `Build_Simple.bat`
2. The script will compile the project automatically
3. The executable will be created in `C:\CodeProjects\ElektroMania\`

**Note:** You may need to update the Delphi path in `Build_Simple.bat` if your Delphi installation is in a different location.

### Method 2: Using Delphi IDE

1. Open `ElektroMania_Simple.dproj` in Delphi
2. Build the project (Project → Build)
3. The executable will be created in `C:\CodeProjects\ElektroMania\`

### Method 3: Using Command Line

```batch
cd src\Main
"C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\dcc32.exe" ElektroMania_Simple.dpr
```

(Adjust the path to match your Delphi installation)

## How to Run

### Method 1: Using Run Script (Easiest)

1. Double-click `Run_Simple.bat`
2. The script will:
   - Check if the executable exists
   - Check if required data files exist
   - Run the application
   - Offer to show the log file after execution

### Method 2: Direct Execution

1. Make sure the following files exist in the ElektroMania directory:
   - `Data\GlobalGFX.packfile`
   - `Data\ArtistPhotosResource.packfile`

2. Run `ElektroMania_Simple.exe` from the ElektroMania directory

3. The application will:
   - Display a splash screen with a random ElektroMania splash image
   - Show status messages on the splash screen
   - Wait for 5 seconds
   - Show a completion message
   - Exit

## Log File

The application creates `ElektroMania_Simple.log` in the same directory as the executable. This log contains:
- Startup messages
- VFS loading status
- Splash screen selection details
- Any errors that occur

## VFS Packfiles

The VFS (Virtual File System) packfiles are custom archive files that contain compressed game assets. The splash screen images are stored in the `GlobalGFX.packfile` under the path:
- `GFX\Misc\ElektroManiaSplash*.jpg`

The VFS engine automatically:
- Decompresses files on-the-fly
- Validates MD5 checksums
- Manages temporary file extraction

## Differences from Full Version

This simple version **does not** include:
- Main game form
- Sound system
- Music player
- XML data loading
- Database initialization
- Mod system
- Network features
- Game logic

It's purely a demonstration of:
- VFS loading
- Splash screen display
- Basic initialization

## Next Steps

To extend this simple version, you could:
1. Add more forms from the full version
2. Initialize the sound system
3. Load XML game data
4. Add the main menu
5. Implement game logic

## Troubleshooting

### "Failed to load VFS packfiles"
- Ensure `Data\GlobalGFX.packfile` exists
- Check that the file is not corrupted
- Verify file permissions

### "No splash screen images found"
- The `GlobalGFX.packfile` may not contain splash screen images
- Check the log file for details
- Verify the packfile contains files matching `GFX\Misc\ElektroManiaSplash*.jpg`

### Application crashes on startup
- Check `ElektroMania_Simple.log` for error details
- Ensure all required DLLs are present
- Verify Delphi runtime libraries are installed

## License

Same as the main ElektroMania project.

## Author

Created as a bare bones demonstration version of ElektroMania.

