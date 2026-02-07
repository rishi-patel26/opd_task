@echo off
echo ========================================
echo OPD Backend Requirements Installer
echo ========================================
echo.
echo This script will help you install:
echo   1. Java JDK 17+
echo   2. Apache Maven
echo   3. MySQL Server
echo.
echo Then download backend dependencies.
echo.
pause
echo.

REM Run the PowerShell script
powershell -ExecutionPolicy Bypass -File "%~dp0install-backend-requirements.ps1"
