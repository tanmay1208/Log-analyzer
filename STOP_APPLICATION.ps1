# Simple script to stop the Log Diagnosis Tool application
# Usage: .\STOP_APPLICATION.ps1

Write-Host "=== Stopping Log Diagnosis Tool ===" -ForegroundColor Yellow

# Find and stop the application process
$processes = Get-Process -Name java -ErrorAction SilentlyContinue | Where-Object {
    $cmdLine = (Get-CimInstance Win32_Process -Filter "ProcessId = $($_.Id)").CommandLine
    $cmdLine -like "*log-diagnosis-tool*"
}

if ($processes.Count -eq 0) {
    Write-Host "No running application found." -ForegroundColor Gray
} else {
    foreach ($proc in $processes) {
        Write-Host "Stopping process PID: $($proc.Id)" -ForegroundColor Cyan
        Stop-Process -Id $proc.Id -Force -ErrorAction SilentlyContinue
    }
    Start-Sleep -Seconds 2
    Write-Host "✅ Application stopped" -ForegroundColor Green
}

