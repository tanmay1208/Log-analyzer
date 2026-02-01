# Script to set OpenAI API Key and restart the application
# Usage: .\SET_API_KEY_AND_RESTART.ps1

Write-Host "=== Setting OpenAI API Key and Restarting Application ===" -ForegroundColor Green
Write-Host ""

# Check if API key is provided as argument
if ($args.Count -gt 0) {
    $apiKey = $args[0]
    Write-Host "Setting API key from argument..." -ForegroundColor Cyan
} else {
    # Prompt for API key
    Write-Host "Please enter your OpenAI API key:" -ForegroundColor Yellow
    Write-Host "(Or set it manually: `$env:OPENAI_API_KEY='sk-your-key')" -ForegroundColor Gray
    Write-Host ""
    $apiKey = Read-Host "Enter API Key (or press Enter to skip)"
}

if ($apiKey -and $apiKey.Trim() -ne "") {
    $env:OPENAI_API_KEY = $apiKey.Trim()
    Write-Host "✅ API Key set successfully!" -ForegroundColor Green
    Write-Host "   Preview: $($env:OPENAI_API_KEY.Substring(0, [Math]::Min(10, $env:OPENAI_API_KEY.Length)))..." -ForegroundColor Gray
    Write-Host ""
} else {
    Write-Host "⚠️  No API key provided. Skipping..." -ForegroundColor Yellow
    Write-Host "   You can set it later with: `$env:OPENAI_API_KEY='sk-your-key'" -ForegroundColor Gray
    Write-Host ""
}

# Find and stop running application
Write-Host "Checking for running application on port 8080..." -ForegroundColor Cyan
$connection = Get-NetTCPConnection -LocalPort 8080 -ErrorAction SilentlyContinue
if ($connection) {
    $pid = $connection.OwningProcess
    Write-Host "   Found process: $pid" -ForegroundColor Yellow
    Write-Host "   Stopping application..." -ForegroundColor Yellow
    Stop-Process -Id $pid -Force -ErrorAction SilentlyContinue
    Start-Sleep -Seconds 2
    Write-Host "   ✅ Application stopped" -ForegroundColor Green
} else {
    Write-Host "   No application running on port 8080" -ForegroundColor Gray
}
Write-Host ""

# Navigate to project directory
$projectDir = "C:\Users\tanmaykh\.vscode\log-diagnosis-tool"
if (Test-Path $projectDir) {
    Set-Location $projectDir
    Write-Host "Changed to project directory: $projectDir" -ForegroundColor Cyan
} else {
    Write-Host "❌ Project directory not found: $projectDir" -ForegroundColor Red
    exit 1
}
Write-Host ""

# Start application
Write-Host "Starting application..." -ForegroundColor Cyan
Write-Host "   (This will take 15-20 seconds to start)" -ForegroundColor Gray
Write-Host ""

# Start in background
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$projectDir'; `$env:OPENAI_API_KEY='$env:OPENAI_API_KEY'; Write-Host 'Starting Log Diagnosis Tool...' -ForegroundColor Green; Write-Host 'API Key: ' -NoNewline; if (`$env:OPENAI_API_KEY) { Write-Host 'SET' -ForegroundColor Green } else { Write-Host 'NOT SET' -ForegroundColor Red }; Write-Host ''; mvn spring-boot:run"

Write-Host "✅ Application starting in new window..." -ForegroundColor Green
Write-Host ""
Write-Host "Wait 15-20 seconds, then test with:" -ForegroundColor Yellow
Write-Host "  .\test-ai-analysis-simple.ps1" -ForegroundColor White
Write-Host ""
Write-Host "Or check health:" -ForegroundColor Yellow
Write-Host "  curl http://localhost:8080/api/diagnosis/health" -ForegroundColor White
Write-Host ""

