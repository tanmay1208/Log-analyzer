# Simple script to check application status
# Usage: .\CHECK_STATUS.ps1

Write-Host "=== Log Diagnosis Tool Status ===" -ForegroundColor Cyan

# Check if port 8080 is listening
$port = Get-NetTCPConnection -LocalPort 8080 -ErrorAction SilentlyContinue
if ($port) {
    Write-Host "✅ Port 8080: LISTENING (PID: $($port.OwningProcess))" -ForegroundColor Green
    
    # Check health endpoint
    try {
        $health = Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/health" -Method GET -TimeoutSec 3
        Write-Host "✅ Application: RUNNING" -ForegroundColor Green
        Write-Host "   Health: $health" -ForegroundColor Gray
        Write-Host "`n🌐 Access URLs:" -ForegroundColor Cyan
        Write-Host "   Main UI: http://localhost:8080" -ForegroundColor White
        Write-Host "   Trends: http://localhost:8080/trends" -ForegroundColor White
        Write-Host "   API: http://localhost:8080/api/diagnosis/trends?days=7" -ForegroundColor White
    } catch {
        Write-Host "⚠️ Port listening but health check failed" -ForegroundColor Yellow
        Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor Gray
    }
} else {
    Write-Host "❌ Port 8080: NOT LISTENING" -ForegroundColor Red
    Write-Host "   Application is not running" -ForegroundColor Gray
}

