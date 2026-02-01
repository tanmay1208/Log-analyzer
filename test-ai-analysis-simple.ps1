# Quick AI Analysis Test - Single Test Case
# Simple test to verify AI log analysis is working

Write-Host "=== Quick AI Log Analysis Test ===" -ForegroundColor Green
Write-Host ""

# Check if API key is set
if (-not $env:OPENAI_API_KEY) {
    Write-Host "⚠️  WARNING: OPENAI_API_KEY is not set!" -ForegroundColor Yellow
    Write-Host "   AI diagnosis will not be available." -ForegroundColor Yellow
    Write-Host ""
}

# Sample error log
$testLog = @{
    logs = @"
ERROR: BeanCreationException: Error creating bean with name 'userService'
Caused by: org.springframework.beans.factory.NoSuchBeanDefinitionException: 
No qualifying bean of type [com.example.UserRepository] found for dependency
at org.springframework.beans.factory.annotation.AutowiredAnnotationBeanPostProcessor.inject(AutowiredAnnotationBeanPostProcessor.java:573)
"@
    serviceName = "test-service"
    environment = "dev"
    includeAIDiagnosis = $true
} | ConvertTo-Json

Write-Host "Sending test request..." -ForegroundColor Cyan

try {
    $response = Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" `
        -Method POST `
        -ContentType "application/json" `
        -Body $testLog `
        -ErrorAction Stop
    
    Write-Host ""
    Write-Host "✅ SUCCESS!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Status: $($response.status)" -ForegroundColor White
    Write-Host "Message: $($response.message)" -ForegroundColor White
    Write-Host ""
    Write-Host "Analysis Results:" -ForegroundColor Cyan
    Write-Host "  - Total Lines: $($response.analysisResult.totalLines)" -ForegroundColor White
    Write-Host "  - Errors: $($response.analysisResult.errorCount)" -ForegroundColor White
    Write-Host "  - Warnings: $($response.analysisResult.warningCount)" -ForegroundColor White
    Write-Host "  - Severity: $($response.analysisResult.severity)" -ForegroundColor White
    Write-Host ""
    
    if ($response.analysisResult.aiDiagnosis) {
        Write-Host "AI Diagnosis:" -ForegroundColor Cyan
        Write-Host $response.analysisResult.aiDiagnosis -ForegroundColor White
        Write-Host ""
    } else {
        Write-Host "⚠️  AI Diagnosis not available (API key may not be set)" -ForegroundColor Yellow
        Write-Host ""
    }
    
    if ($response.analysisResult.recommendations) {
        Write-Host "Recommendations:" -ForegroundColor Cyan
        foreach ($rec in $response.analysisResult.recommendations) {
            Write-Host "  - $rec" -ForegroundColor White
        }
        Write-Host ""
    }
    
    Write-Host "Full Response (JSON):" -ForegroundColor Cyan
    $response | ConvertTo-Json -Depth 10
    
} catch {
    Write-Host ""
    Write-Host "❌ ERROR: $($_.Exception.Message)" -ForegroundColor Red
    if ($_.Exception.Response) {
        $reader = New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
        $responseBody = $reader.ReadToEnd()
        Write-Host "Response: $responseBody" -ForegroundColor Red
    }
}

