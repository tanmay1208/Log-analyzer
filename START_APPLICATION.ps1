# Simple script to start the Log Diagnosis Tool application
# Usage: .\START_APPLICATION.ps1

Write-Host "=== Starting Log Diagnosis Tool ===" -ForegroundColor Green

# Navigate to project directory
cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool

# Use Java 17 from JAVA_HOME
$javaExe = Join-Path $env:JAVA_HOME "bin\java.exe"

if (-not (Test-Path $javaExe)) {
    Write-Host "ERROR: Java 17 not found at JAVA_HOME: $env:JAVA_HOME" -ForegroundColor Red
    exit 1
}

if (-not (Test-Path "target\log-diagnosis-tool-1.0.0.jar")) {
    Write-Host "ERROR: JAR file not found. Please build the application first." -ForegroundColor Red
    Write-Host "Run: mvn clean install -DskipTests" -ForegroundColor Yellow
    exit 1
}

# Start the application
Write-Host "Starting application with Java 17..." -ForegroundColor Cyan
& $javaExe -jar target\log-diagnosis-tool-1.0.0.jar

