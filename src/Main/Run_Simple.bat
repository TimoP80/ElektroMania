@echo off
REM Run script for ElektroMania_Simple
REM This script runs the simple version of ElektroMania

echo ========================================
echo Running ElektroMania Simple
echo ========================================
echo.

REM Check if the executable exists
if not exist "..\..\ElektroMania_Simple.exe" (
    echo ERROR: ElektroMania_Simple.exe not found!
    echo.
    echo Please build the project first using:
    echo   - Build_Simple.bat, or
    echo   - Open ElektroMania_Simple.dproj in Delphi and build
    echo.
    pause
    exit /b 1
)

REM Check if required data files exist
if not exist "..\..\Data\GlobalGFX.packfile" (
    echo WARNING: Data\GlobalGFX.packfile not found!
    echo The application may not run correctly.
    echo.
)

if not exist "..\..\Data\ArtistPhotosResource.packfile" (
    echo WARNING: Data\ArtistPhotosResource.packfile not found!
    echo The application may not run correctly.
    echo.
)

REM Change to the executable directory
cd /d "%~dp0..\.."

echo Starting ElektroMania_Simple.exe...
echo.

REM Run the executable
ElektroMania_Simple.exe

echo.
echo ========================================
echo Application closed
echo ========================================
echo.

REM Check if log file was created
if exist "ElektroMania_Simple.log" (
    echo Log file created: ElektroMania_Simple.log
    echo.
    echo Would you like to view the log file? (Y/N)
    choice /c YN /n
    if errorlevel 2 goto :end
    if errorlevel 1 notepad ElektroMania_Simple.log
)

:end
pause

