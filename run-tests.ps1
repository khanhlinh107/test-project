$mavenUrl = "https://archive.apache.org/dist/maven/maven-3/3.9.0/binaries/apache-maven-3.9.0-bin.zip"
$mavenZip = "$env:TEMP\maven.zip"
$mavenDir = "$env:TEMP\apache-maven-3.9.0"
$projectDir = "C:\Users\Admin\Desktop\test"

# Download Maven if not exists
if (-not (Test-Path $mavenDir)) {
    Write-Host "Downloading Maven..."
    Invoke-WebRequest -Uri $mavenUrl -OutFile $mavenZip
    Write-Host "Extracting Maven..."
    Expand-Archive -Path $mavenZip -DestinationPath $env:TEMP -Force
}

# Set environment and run tests
$env:PATH = "$mavenDir\bin;$env:PATH"
Set-Location $projectDir
& mvn clean test
