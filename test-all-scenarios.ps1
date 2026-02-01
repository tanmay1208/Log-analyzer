# Comprehensive Test Script for Log Diagnosis Tool
# Tests all scenarios including AI and non-AI analysis

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  LOG DIAGNOSIS TOOL - TEST SUITE" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$baseUrl = "http://localhost:8080/api/diagnosis"

# Test 1: Health Check
Write-Host "`n[TEST 1] Health Check" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray
try {
    $health = Invoke-RestMethod -Uri "$baseUrl/health" -Method GET
    Write-Host "✅ Status: $health" -ForegroundColor Green
} catch {
    Write-Host "❌ Health check failed: $_" -ForegroundColor Red
    exit 1
}

# Test 2: Basic Analysis WITHOUT AI
Write-Host "`n[TEST 2] Basic Analysis (No AI)" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray
$body2 = @{
    logs = "2024-01-15 10:30:45 ERROR: NullPointerException occurred`n2024-01-15 10:30:46 WARN: Database connection slow`n2024-01-15 10:30:47 INFO: Processing request"
    includeAIDiagnosis = $false
} | ConvertTo-Json

try {
    $response2 = Invoke-RestMethod -Uri "$baseUrl/analyze" -Method POST -ContentType "application/json" -Body $body2
    Write-Host "✅ Status: $($response2.status)" -ForegroundColor Green
    Write-Host "   Total Lines: $($response2.analysisResult.totalLines)" -ForegroundColor White
    Write-Host "   Errors: $($response2.analysisResult.errorCount)" -ForegroundColor White
    Write-Host "   Warnings: $($response2.analysisResult.warningCount)" -ForegroundColor White
    Write-Host "   Severity: $($response2.analysisResult.severity)" -ForegroundColor White
    Write-Host "   AI Diagnosis: $(if($response2.analysisResult.aiDiagnosis){'Present'}else{'Not included'})" -ForegroundColor Gray
    Write-Host "   Recommendations: $($response2.analysisResult.recommendations.Count)" -ForegroundColor White
} catch {
    Write-Host "❌ Test 2 failed: $_" -ForegroundColor Red
    Write-Host "   Error details: $($_.ErrorDetails.Message)" -ForegroundColor Red
}

# Test 3: Analysis WITH AI
Write-Host "`n[TEST 3] Full Analysis (With AI)" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray
$body3 = @{
    logs = "2024-01-15 10:30:45 ERROR: OutOfMemoryError`nJava heap space exhausted`n2024-01-15 10:30:46 WARN: Retrying connection`n2024-01-15 10:30:47 INFO: Processing request"
    includeAIDiagnosis = $true
} | ConvertTo-Json

try {
    Write-Host "   Sending request to internal AI framework..." -ForegroundColor Gray
    $response3 = Invoke-RestMethod -Uri "$baseUrl/analyze" -Method POST -ContentType "application/json" -Body $body3
    Write-Host "✅ Status: $($response3.status)" -ForegroundColor Green
    Write-Host "   Total Lines: $($response3.analysisResult.totalLines)" -ForegroundColor White
    Write-Host "   Errors: $($response3.analysisResult.errorCount)" -ForegroundColor White
    Write-Host "   Warnings: $($response3.analysisResult.warningCount)" -ForegroundColor White
    Write-Host "   Severity: $($response3.analysisResult.severity)" -ForegroundColor White
    if ($response3.analysisResult.aiDiagnosis) {
        Write-Host "   ✅ AI Diagnosis: Present ($($response3.analysisResult.aiDiagnosis.Length) characters)" -ForegroundColor Green
        Write-Host "   AI Diagnosis Preview: $($response3.analysisResult.aiDiagnosis.Substring(0, [Math]::Min(100, $response3.analysisResult.aiDiagnosis.Length)))..." -ForegroundColor Gray
    } else {
        Write-Host "   ⚠️  AI Diagnosis: Not included or failed" -ForegroundColor Yellow
    }
    Write-Host "   Recommendations: $($response3.analysisResult.recommendations.Count)" -ForegroundColor White
} catch {
    Write-Host "❌ Test 3 failed: $_" -ForegroundColor Red
    Write-Host "   Error details: $($_.ErrorDetails.Message)" -ForegroundColor Red
}

# Test 4: Multiple Errors Scenario
Write-Host "`n[TEST 4] Multiple Errors (With AI)" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray
$body4 = @{
    logs = "2024-01-15 10:30:45 ERROR: NullPointerException at line 123`n2024-01-15 10:30:46 ERROR: SQLException: Connection timeout`n2024-01-15 10:30:47 WARN: High memory usage detected`n2024-01-15 10:30:48 ERROR: FileNotFoundException: config.properties not found"
    includeAIDiagnosis = $true
} | ConvertTo-Json

try {
    $response4 = Invoke-RestMethod -Uri "$baseUrl/analyze" -Method POST -ContentType "application/json" -Body $body4
    Write-Host "✅ Status: $($response4.status)" -ForegroundColor Green
    Write-Host "   Total Lines: $($response4.analysisResult.totalLines)" -ForegroundColor White
    Write-Host "   Errors: $($response4.analysisResult.errorCount)" -ForegroundColor White
    Write-Host "   Error Patterns: $($response4.analysisResult.errorPatterns -join ', ')" -ForegroundColor White
    Write-Host "   Severity: $($response4.analysisResult.severity)" -ForegroundColor White
    Write-Host "   AI Diagnosis: $(if($response4.analysisResult.aiDiagnosis){'Present'}else{'Not included'})" -ForegroundColor Gray
} catch {
    Write-Host "❌ Test 4 failed: $_" -ForegroundColor Red
}

# Test 5: Database Error Scenario
Write-Host "`n[TEST 5] Database Error (With AI)" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray
$body5 = @{
    logs = "2024-01-15 10:30:45 ERROR: SQLException: Connection refused`nDatabase server is not responding`nConnection pool exhausted`n2024-01-15 10:30:46 WARN: Retrying database connection"
    includeAIDiagnosis = $true
} | ConvertTo-Json

try {
    $response5 = Invoke-RestMethod -Uri "$baseUrl/analyze" -Method POST -ContentType "application/json" -Body $body5
    Write-Host "✅ Status: $($response5.status)" -ForegroundColor Green
    Write-Host "   Errors: $($response5.analysisResult.errorCount)" -ForegroundColor White
    Write-Host "   Error Patterns: $($response5.analysisResult.errorPatterns -join ', ')" -ForegroundColor White
    Write-Host "   AI Diagnosis: $(if($response5.analysisResult.aiDiagnosis){'Present'}else{'Not included'})" -ForegroundColor Gray
} catch {
    Write-Host "❌ Test 5 failed: $_" -ForegroundColor Red
}

# Test 6: No Errors Scenario (Clean Logs)
Write-Host "`n[TEST 6] Clean Logs (No Errors)" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray
$body6 = @{
    logs = "2024-01-15 10:30:45 INFO: Application started`n2024-01-15 10:30:46 INFO: Database connected`n2024-01-15 10:30:47 INFO: Processing request`n2024-01-15 10:30:48 INFO: Request completed successfully"
    includeAIDiagnosis = $false
} | ConvertTo-Json

try {
    $response6 = Invoke-RestMethod -Uri "$baseUrl/analyze" -Method POST -ContentType "application/json" -Body $body6
    Write-Host "✅ Status: $($response6.status)" -ForegroundColor Green
    Write-Host "   Total Lines: $($response6.analysisResult.totalLines)" -ForegroundColor White
    Write-Host "   Errors: $($response6.analysisResult.errorCount)" -ForegroundColor White
    Write-Host "   Severity: $($response6.analysisResult.severity)" -ForegroundColor White
} catch {
    Write-Host "❌ Test 6 failed: $_" -ForegroundColor Red
}

# Test 7: Error Handling - Empty Logs
Write-Host "`n[TEST 7] Error Handling - Empty Logs" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray
$body7 = @{
    logs = ""
    includeAIDiagnosis = $false
} | ConvertTo-Json

try {
    $response7 = Invoke-RestMethod -Uri "$baseUrl/analyze" -Method POST -ContentType "application/json" -Body $body7
    if ($response7.status -eq "ERROR") {
        Write-Host "✅ Correctly rejected empty logs" -ForegroundColor Green
        Write-Host "   Message: $($response7.message)" -ForegroundColor Gray
    } else {
        Write-Host "⚠️  Expected error but got: $($response7.status)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "✅ Correctly rejected empty logs (exception caught)" -ForegroundColor Green
}

# Test 8: Filter by Log Level
Write-Host "`n[TEST 8] Filter by Log Level (ERROR only)" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray
$body8 = @{
    logs = "2024-01-15 10:30:45 ERROR: Critical error`n2024-01-15 10:30:46 WARN: Warning message`n2024-01-15 10:30:47 INFO: Info message`n2024-01-15 10:30:48 ERROR: Another error"
    logLevel = "ERROR"
    includeAIDiagnosis = $false
} | ConvertTo-Json

try {
    $response8 = Invoke-RestMethod -Uri "$baseUrl/analyze" -Method POST -ContentType "application/json" -Body $body8
    Write-Host "✅ Status: $($response8.status)" -ForegroundColor Green
    Write-Host "   Total Lines (filtered): $($response8.analysisResult.totalLines)" -ForegroundColor White
    Write-Host "   Errors: $($response8.analysisResult.errorCount)" -ForegroundColor White
    Write-Host "   (Should only show ERROR lines)" -ForegroundColor Gray
} catch {
    Write-Host "❌ Test 8 failed: $_" -ForegroundColor Red
}

# Test 9: Complex Log with Stack Trace
Write-Host "`n[TEST 9] Complex Log with Stack Trace (With AI)" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray
$body9 = @{
    logs = @"
2024-01-15 10:30:45 ERROR com.example.Service - NullPointerException occurred
	at com.example.Service.process(Service.java:123)
	at com.example.Controller.handle(Controller.java:45)
	at com.example.Main.main(Main.java:10)
Caused by: java.lang.NullPointerException
	at com.example.Service.process(Service.java:120)
2024-01-15 10:30:46 WARN com.example.Service - Database connection slow
2024-01-15 10:30:47 INFO com.example.Service - Processing request ID: 12345
"@
    includeAIDiagnosis = $true
} | ConvertTo-Json

try {
    $response9 = Invoke-RestMethod -Uri "$baseUrl/analyze" -Method POST -ContentType "application/json" -Body $body9
    Write-Host "✅ Status: $($response9.status)" -ForegroundColor Green
    Write-Host "   Total Lines: $($response9.analysisResult.totalLines)" -ForegroundColor White
    Write-Host "   Errors: $($response9.analysisResult.errorCount)" -ForegroundColor White
    Write-Host "   Exception Types: $($response9.analysisResult.exceptionTypes -join ', ')" -ForegroundColor White
    Write-Host "   AI Diagnosis: $(if($response9.analysisResult.aiDiagnosis){'Present'}else{'Not included'})" -ForegroundColor Gray
} catch {
    Write-Host "❌ Test 9 failed: $_" -ForegroundColor Red
}

# Summary
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  TEST SUITE COMPLETED" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan
Write-Host "All tests executed. Review results above." -ForegroundColor White
Write-Host "`nKey Endpoints:" -ForegroundColor Yellow
Write-Host "  - Health: $baseUrl/health" -ForegroundColor Gray
Write-Host "  - Analyze: $baseUrl/analyze" -ForegroundColor Gray

