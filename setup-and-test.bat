@echo off
setlocal enabledelayedexpansion

REM Download and install Maven if not present
if not exist "%USERPROFILE%\.m2\repository" (
    echo Downloading Maven...
    REM Create temporary directory for Maven
    if not exist "%TEMP%\maven-setup" mkdir "%TEMP%\maven-setup"
    cd /d "%TEMP%\maven-setup"
    
    REM Download Maven using PowerShell
    powershell -Command "Invoke-WebRequest -Uri 'https://archive.apache.org/dist/maven/maven-3/3.9.0/binaries/apache-maven-3.9.0-bin.zip' -OutFile 'maven.zip'"
    
    REM Extract Maven
    powershell -Command "Expand-Archive -Path 'maven.zip' -DestinationPath ."
    
    REM Set Maven to PATH
    set PATH=%TEMP%\maven-setup\apache-maven-3.9.0\bin;%PATH%
)

REM Run Maven test
cd /d c:\Users\Admin\Desktop\test
mvn clean test

endlocal
