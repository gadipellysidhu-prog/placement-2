@echo off
REM Build script for the Placement Platform

setlocal enabledelayedexpansion

REM Set Java environment
set JAVA_HOME=D:\clode 222\jdk\jdk-17.0.19+10
set PATH=!JAVA_HOME!\bin;!PATH!

REM Verify Java
echo Verifying Java setup...
"%JAVA_HOME%\bin\java.exe" -version
echo.

REM Change to backend directory
cd /d "d:\clode 222\files\placement-platform-foundation\placement-platform\backend"
if errorlevel 1 (
    echo ERROR: Could not change to backend directory
    pause
    exit /b 1
)

REM Run Maven build
echo Building project...
echo.
powershell -File mvn.ps1 clean compile

if %ERRORLEVEL% equ 0 (
    echo.
    echo ===================================
    echo BUILD SUCCESSFUL!
    echo ===================================
) else (
    echo.
    echo ===================================
    echo BUILD FAILED
    echo ===================================
    pause
    exit /b 1
)

pause
