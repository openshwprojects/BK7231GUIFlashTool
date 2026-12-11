@echo off
:: Build script for BK7231GUIFlashTool (.NET 11)
:: Requires the .NET 11 SDK.

where dotnet >nul 2>&1
if %ERRORLEVEL% neq 0 (
    echo [ERROR] dotnet not found on PATH.
    echo Please install the .NET 11 SDK.
    exit /b 1
)

:: Set version from argument or default to 1.0.0
set FLASHERVERSION=1.0.0
if not "%~1"=="" set FLASHERVERSION=%~1

echo [INFO] Building BK7231Flasher version %FLASHERVERSION%...
echo [INFO] Target: Release (Any CPU)

dotnet build BK7231Flasher.slnx -c Release /p:FLASHERVERSION=%FLASHERVERSION%

if %ERRORLEVEL% equ 0 (
    echo.
    echo [SUCCESS] Build completed successfully!
    echo [INFO] Executable path: BK7231Flasher\bin\Release\net11.0-windows\BK7231Flasher.exe
) else (
    echo.
    echo [ERROR] Build failed with error code %ERRORLEVEL%
    exit /b %ERRORLEVEL%
)
