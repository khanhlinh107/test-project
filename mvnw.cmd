@REM This is a simple Maven wrapper script for Windows
@REM It will call Maven if it's available in PATH

@echo off
setlocal enabledelayedexpansion

if not "%JAVA_HOME%"=="" (
    set JAVA_EXE=%JAVA_HOME%\bin\java.exe
) else (
    set JAVA_EXE=java.exe
)

title Apache Maven 3.9.0

mvn %*
