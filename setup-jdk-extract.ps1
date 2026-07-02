# Simple JDK extraction script
$JDK_ZIP = $env:TEMP + "\jdk17.zip"
$INSTALL_PATH = "C:\Program Files"

Write-Host "Extracting JDK..."
Expand-Archive -Path $JDK_ZIP -DestinationPath $INSTALL_PATH -Force

Write-Host "Finding JDK folder..."
$dirs = Get-ChildItem $INSTALL_PATH
foreach ($dir in $dirs) {
    if ($dir.Name -like "*jdk*") {
        $JDK_HOME = $dir.FullName
        break
    }
}

if ($JDK_HOME) {
    Write-Host "Found JDK at: $JDK_HOME"
    
    # Check javac
    $javac_exe = $JDK_HOME + "\bin\javac.exe"
    if (Test-Path $javac_exe) {
        Write-Host "Javac found!"
        
        # Set environment
        $env:JAVA_HOME = $JDK_HOME
        $env:PATH = $JDK_HOME + "\bin;" + $env:PATH
        
        Write-Host "Testing java..."
        java -version
        
        Write-Host "Testing javac..."
        javac -version
        
        Write-Host "Done!"
    }
    else {
        Write-Host "ERROR: javac not found"
    }
}
else {
    Write-Host "ERROR: JDK not found"
}
