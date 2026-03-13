@echo off
REM Build script for ElektroMania_Simple
REM This script compiles the simple version of ElektroMania

echo ========================================
echo Building ElektroMania Simple
echo ========================================
echo.

REM Check if Delphi is installed
if not exist "C:\Program Files (x86)\Embarcadero\Studio\20.0\bin\dcc32.exe" (
    echo ERROR: Delphi compiler not found!
    echo Please update the path in this script to match your Delphi installation.
    echo.
    pause
    exit /b 1
)

REM Set the Delphi compiler path
set DELPHI_BIN=C:\Program Files (x86)\Embarcadero\Studio\20.0\bin

echo Compiler: %DELPHI_BIN%\dcc32.exe
echo Project: ElektroMania_Simple.dpr
echo.

REM Change to the project directory
cd /d "%~dp0"

REM Run the compiler
echo Compiling...
"%DELPHI_BIN%\dcc32.exe" ElektroMania_Simple.dpr

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo Build successful!
    echo ========================================
    echo.
    echo Executable created: C:\CodeProjects\ElektroMania\ElektroMania_Simple.exe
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

