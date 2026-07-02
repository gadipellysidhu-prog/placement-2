@echo off
REM Download and install Temurin JDK 17 for Windows

setlocal enabledelayedexpansion

echo Installing JDK 17 for compilation...
echo.

REM Create temp directory
if not exist %TEMP%\jdk_install (
    mkdir %TEMP%\jdk_install
)

REM Download JDK using PowerShell
echo Downloading JDK 17 (this may take a minute)...
powershell -Command ^
"[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; ^
$url = 'https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.12%%2B7/OpenJDK17U-jdk_x64_windows_hotspot_17.0.12_7.zip'; ^
$output = '%TEMP%\jdk_install\jdk17.zip'; ^
Write-Host 'Downloading from: ' $url; ^
try { ^
  (New-Object Net.WebClient).DownloadFile($url, $output); ^
  Write-Host 'Download complete'; ^
} catch { ^
  Write-Host 'Error: ' $_.Exception.Message; ^
  exit 1; ^
}"

if %ERRORLEVEL% neq 0 (
    echo Failed to download JDK
    pause
    exit /b 1
)

REM Extract JDK
echo Extracting JDK...
powershell -Command ^
"Expand-Archive -Path '%TEMP%\jdk_install\jdk17.zip' -DestinationPath 'C:\Program Files' -Force; ^
Write-Host 'Extraction complete'"

REM Set JAVA_HOME
echo.
echo Setting JAVA_HOME...
setx JAVA_HOME "C:\Program Files\jdk-17.0.12+7"

echo.
echo ===== Installation Complete =====
echo JAVA_HOME has been set to: C:\Program Files\jdk-17.0.12+7
echo.
echo Please restart your terminal/IDE and try building again:
echo   cd backend
echo   mvn clean compile
echo.
pause
