@echo off
REM Build script for ElektroMania_Minimal
REM This script compiles the minimal version of ElektroMania with no complex dependencies

echo ========================================
echo Building ElektroMania Minimal
echo ========================================
echo.

REM Try to find Delphi compiler
set DELPHI_BIN=

if exist "C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\dcc32.exe" (
    set "DELPHI_BIN=C:\Program Files (x86)\Embarcadero\Studio\20.0\bin"
)
if exist "C:\Program Files (x86)\Embarcadero\Studio\21.0\bin\dcc32.exe" (
    set "DELPHI_BIN=C:\Program Files (x86)\Embarcadero\Studio\21.0\bin"
)
if exist "C:\Program Files (x86)\Embarcadero\Studio\22.0\bin\dcc32.exe" (
    set "DELPHI_BIN=C:\Program Files (x86)\Embarcadero\Studio\22.0\bin"
)

if "%DELPHI_BIN%"=="" (
    echo ERROR: Delphi compiler not found!
    echo Please update the path in this script to match your Delphi installation.
    echo.
    pause
    exit /b 1
)

echo Compiler: %DELPHI_BIN%\dcc32.exe
echo Project: ElektroMania_Minimal.dpr
echo.

REM Change to the project directory
cd /d "%~dp0"

REM Run the compiler
echo Compiling...
"%DELPHI_BIN%\dcc32.exe" ElektroMania_Minimal.dpr

if %ERRORLEVEL% EQU 0 (
    REM Copy executable to root directory
    copy /Y ElektroMania_Minimal.exe ..\..\ElektroMania_Minimal.exe >nul

    echo.
    echo ========================================
    echo Build successful!
    echo ========================================
    echo.
    echo Executable created: ..\..\ElektroMania_Minimal.exe
    echo.
    echo This minimal version has NO complex dependencies:
    echo   - No GameStructures
    echo   - No GameEngineConfig
    echo   - No Engine_FileSystemFunctions
    echo   - Only uses MinimalVFS and SimpleSplashForm
    echo.
) else (
    echo.
    echo ========================================
    echo Build FAILED!
    echo ========================================
    echo.
    echo Check the error messages above.
    echo.
)

pause

