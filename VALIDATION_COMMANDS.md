# Validation Commands - AI Analysis

## 🧪 Test Commands

### **Test 1: Analysis WITHOUT AI (Basic Features)**

**Command:**
```powershell
$body = @{
    logContent = "2024-01-15 10:30:45 ERROR: NullPointerException occurred`n2024-01-15 10:30:46 WARN: Database connection slow`n2024-01-15 10:30:47 INFO: Processing request"
    includeAIDiagnosis = $false
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body

Write-Host "`n=== Analysis WITHOUT AI ===" -ForegroundColor Cyan
Write-Host "Status: $($response.status)" -ForegroundColor $(if($response.status -eq "SUCCESS"){"Green"}else{"Red"})
Write-Host "Total Lines: $($response.analysisResult.totalLines)"
Write-Host "Errors: $($response.analysisResult.errorCount)"
Write-Host "Warnings: $($response.analysisResult.warningCount)"
Write-Host "Severity: $($response.analysisResult.severity)"
Write-Host "Error Patterns: $($response.analysisResult.errorPatterns -join ', ')"
Write-Host "AI Diagnosis: $($response.analysisResult.aiDiagnosis)" -ForegroundColor Gray
Write-Host "`nRecommendations:" -ForegroundColor Yellow
$response.analysisResult.recommendations | ForEach-Object { Write-Host "  • $_" }
```

**Expected Result:**
- ✅ Status: SUCCESS
- ✅ Errors detected: 1
- ✅ Warnings detected: 1
- ✅ Error patterns found
- ✅ Recommendations generated
- ✅ AI Diagnosis: null (because AI is disabled)

---

### **Test 2: Analysis WITH AI (Full Features)**

**Command:**
```powershell
$body = @{
    logContent = "2024-01-15 10:30:45 ERROR: OutOfMemoryError`nJava heap space exhausted`n2024-01-15 10:30:46 WARN: Retrying connection`n2024-01-15 10:30:47 INFO: Processing request"
    includeAIDiagnosis = $true
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body

Write-Host "`n=== Analysis WITH AI ===" -ForegroundColor Cyan
Write-Host "Status: $($response.status)" -ForegroundColor $(if($response.status -eq "SUCCESS"){"Green"}else{"Red"})
Write-Host "Total Lines: $($response.analysisResult.totalLines)"
Write-Host "Errors: $($response.analysisResult.errorCount)"
Write-Host "Warnings: $($response.analysisResult.warningCount)"
Write-Host "Severity: $($response.analysisResult.severity)"

Write-Host "`n=== AI Diagnosis Status ===" -ForegroundColor Yellow
if ($response.analysisResult.aiDiagnosis -and 
    $response.analysisResult.aiDiagnosis -notlike "*unavailable*" -and
    $response.analysisResult.aiDiagnosis -notlike "*SSL*" -and
    $response.analysisResult.aiDiagnosis -notlike "*error*") {
    Write-Host "✅ AI Diagnosis: WORKING!" -ForegroundColor Green
    Write-Host "`nAI Analysis:" -ForegroundColor White
    Write-Host $response.analysisResult.aiDiagnosis
} else {
    Write-Host "❌ AI Diagnosis: NOT WORKING" -ForegroundColor Red
    Write-Host "Reason: $($response.analysisResult.aiDiagnosis)" -ForegroundColor Yellow
}

Write-Host "`nRecommendations:" -ForegroundColor Yellow
$response.analysisResult.recommendations | ForEach-Object { Write-Host "  • $_" }
```

**Expected Result (If AI Works):**
- ✅ Status: SUCCESS
- ✅ Errors detected
- ✅ AI Diagnosis contains actual AI-generated text
- ✅ Detailed analysis from OpenAI
- ✅ Root cause explanation
- ✅ Recommended actions

**Current Result (AI Blocked):**
- ✅ Status: SUCCESS
- ✅ Errors detected
- ❌ AI Diagnosis: "AI diagnosis unavailable: Failed to get AI diagnosis: javax.net.ssl.SSLHandshakeException..."

---

## 🚀 Quick Validation Script (Both Tests)

**Copy-paste this to test both scenarios:**

```powershell
Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  Log Analyzer Validation Tests" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Test 1: WITHOUT AI
Write-Host "TEST 1: Analysis WITHOUT AI" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray

$body1 = @{
    logContent = "2024-01-15 10:30:45 ERROR: NullPointerException`n2024-01-15 10:30:46 WARN: Database connection slow"
    includeAIDiagnosis = $false
} | ConvertTo-Json

$response1 = Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST -ContentType "application/json" -Body $body1

Write-Host "Status: $($response1.status)" -ForegroundColor $(if($response1.status -eq "SUCCESS"){"Green"}else{"Red"})
Write-Host "Errors: $($response1.analysisResult.errorCount), Warnings: $($response1.analysisResult.warningCount)"
Write-Host "Severity: $($response1.analysisResult.severity)"
if ($response1.analysisResult.aiDiagnosis) {
    Write-Host "AI Diagnosis: $($response1.analysisResult.aiDiagnosis)" -ForegroundColor Gray
} else {
    Write-Host "AI Diagnosis: null (expected - AI disabled)" -ForegroundColor Gray
}

# Test 2: WITH AI
Write-Host "`nTEST 2: Analysis WITH AI" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Gray

$body2 = @{
    logContent = "2024-01-15 10:30:45 ERROR: OutOfMemoryError`nJava heap space exhausted`n2024-01-15 10:30:46 WARN: Retrying connection"
    includeAIDiagnosis = $true
} | ConvertTo-Json

$response2 = Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST -ContentType "application/json" -Body $body2

Write-Host "Status: $($response2.status)" -ForegroundColor $(if($response2.status -eq "SUCCESS"){"Green"}else{"Red"})
Write-Host "Errors: $($response2.analysisResult.errorCount), Warnings: $($response2.analysisResult.warningCount)"
Write-Host "Severity: $($response2.analysisResult.severity)"

if ($response2.analysisResult.aiDiagnosis -and 
    $response2.analysisResult.aiDiagnosis -notlike "*unavailable*" -and
    $response2.analysisResult.aiDiagnosis -notlike "*SSL*") {
    Write-Host "✅ AI Diagnosis: WORKING!" -ForegroundColor Green
    Write-Host "AI Analysis (first 200 chars): $($response2.analysisResult.aiDiagnosis.Substring(0, [Math]::Min(200, $response2.analysisResult.aiDiagnosis.Length)))..."
} else {
    Write-Host "❌ AI Diagnosis: NOT WORKING" -ForegroundColor Red
    Write-Host "Issue: $($response2.analysisResult.aiDiagnosis.Substring(0, [Math]::Min(100, $response2.analysisResult.aiDiagnosis.Length)))..."
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  Validation Complete" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan
```

---

## 📋 Individual Commands (Copy-Paste Ready)

### **Command 1: Test WITHOUT AI**
```powershell
$body = @{logContent="ERROR: NullPointerException`nWARN: Connection timeout"; includeAIDiagnosis=$false} | ConvertTo-Json; Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze -Method POST -ContentType "application/json" -Body $body | ConvertTo-Json -Depth 10
```

### **Command 2: Test WITH AI**
```powershell
$body = @{logContent="ERROR: OutOfMemoryError`nJava heap space exhausted"; includeAIDiagnosis=$true} | ConvertTo-Json; $response = Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze -Method POST -ContentType "application/json" -Body $body; if($response.analysisResult.aiDiagnosis -and $response.analysisResult.aiDiagnosis -notlike "*unavailable*"){Write-Host "✅ AI Working: $($response.analysisResult.aiDiagnosis.Substring(0,200))"}else{Write-Host "❌ AI Not Working: $($response.analysisResult.aiDiagnosis)"}
```

---

## ✅ What to Check

### **Test WITHOUT AI - Should Show:**
- ✅ Status: SUCCESS
- ✅ Error count > 0
- ✅ Error patterns detected
- ✅ Recommendations generated
- ✅ AI Diagnosis: null (expected)

### **Test WITH AI - Should Show:**
- ✅ Status: SUCCESS
- ✅ Error count > 0
- ✅ AI Diagnosis: Contains actual AI text (if working)
- ❌ AI Diagnosis: Contains error message (if SSL blocked)

---

**Use these commands to validate both scenarios!** 🚀

