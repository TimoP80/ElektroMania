@echo off
REM Run script for ElektroMania_Minimal
REM This script runs the minimal version of ElektroMania

echo ========================================
echo Running ElektroMania Minimal
echo ========================================
echo.

REM Check if the executable exists
if not exist "..\..\ElektroMania_Minimal.exe" (
    echo ERROR: ElektroMania_Minimal.exe not found!
    echo.
    echo Please build the project first using:
    echo   - Build_Minimal.bat, or
    echo   - Open ElektroMania_Minimal.dproj in Delphi and build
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

REM Change to the executable directory
cd /d "%~dp0..\.."

echo Starting ElektroMania_Minimal.exe...
echo.

REM Run the executable
ElektroMania_Minimal.exe

echo.
echo ========================================
echo Application closed
echo ========================================
echo.

REM Check if log file was created
if exist "ElektroMania_Minimal.log" (
    echo Log file created: ElektroMania_Minimal.log
    echo.
    echo Would you like to view the log file? (Y/N)
    choice /c YN /n
    if errorlevel 2 goto :end
    if errorlevel 1 notepad ElektroMania_Minimal.log
)

:end
pause

