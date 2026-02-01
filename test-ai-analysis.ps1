# AI Log Analysis Test Script
# This script tests the AI-powered log analysis endpoint

Write-Host "=== AI Log Analysis Test Suite ===" -ForegroundColor Green
Write-Host ""

# Check if API key is set
if (-not $env:OPENAI_API_KEY) {
    Write-Host "⚠️  WARNING: OPENAI_API_KEY is not set!" -ForegroundColor Yellow
    Write-Host "   AI diagnosis will not be available." -ForegroundColor Yellow
    Write-Host "   Set it with: `$env:OPENAI_API_KEY='sk-your-key-here'" -ForegroundColor Yellow
    Write-Host ""
}

# Test 1: BeanCreationException (Spring Boot Error)
Write-Host "Test 1: BeanCreationException (Spring Boot)" -ForegroundColor Cyan
Write-Host "----------------------------------------" -ForegroundColor Cyan

$test1 = @{
    logs = @"
2025-01-19 10:15:23.456 ERROR [main] org.springframework.context.ApplicationContextException: 
Failed to start bean 'webServerStartStop'; nested exception is org.springframework.beans.factory.BeanCreationException: 
Error creating bean with name 'userService': Injection of autowired dependencies failed; 
nested exception is org.springframework.beans.factory.BeanCreationException: 
Could not autowire field: private com.example.UserRepository com.example.UserService.userRepository; 
nested exception is org.springframework.beans.factory.NoSuchBeanDefinitionException: 
No qualifying bean of type [com.example.UserRepository] found for dependency: 
expected at least 1 bean which qualifies as autowire candidate for this dependency. 
Dependency annotations: {@org.springframework.beans.factory.annotation.Autowired(required=true)}

at org.springframework.beans.factory.annotation.AutowiredAnnotationBeanPostProcessor$AutowiredFieldElement.inject(AutowiredAnnotationBeanPostProcessor.java:573)
at org.springframework.beans.factory.annotation.InjectionMetadata.inject(InjectionMetadata.java:88)
at org.springframework.beans.factory.annotation.AutowiredAnnotationBeanPostProcessor.postProcessPropertyValues(AutowiredAnnotationBeanPostProcessor.java:331)
at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.populateBean(AbstractAutowireCapableBeanFactory.java:1214)
at org.springframework.beans.factory.support.AbstractAutowireCapableBeanFactory.doCreateBean(AbstractAutowireCapableBeanFactory.java:543)
"@
    serviceName = "user-service"
    environment = "dev"
    includeAIDiagnosis = $true
} | ConvertTo-Json -Depth 10

try {
    $response1 = Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" `
        -Method POST `
        -ContentType "application/json" `
        -Body $test1 `
        -ErrorAction Stop
    
    Write-Host "✅ Status: $($response1.status)" -ForegroundColor Green
    Write-Host "   Errors Found: $($response1.analysisResult.errorCount)" -ForegroundColor Green
    Write-Host "   Severity: $($response1.analysisResult.severity)" -ForegroundColor Green
    if ($response1.analysisResult.aiDiagnosis) {
        Write-Host "   AI Diagnosis: $($response1.analysisResult.aiDiagnosis.Substring(0, [Math]::Min(200, $response1.analysisResult.aiDiagnosis.Length)))..." -ForegroundColor Green
    }
    Write-Host ""
} catch {
    Write-Host "❌ Test 1 Failed: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

# Test 2: NullPointerException
Write-Host "Test 2: NullPointerException" -ForegroundColor Cyan
Write-Host "---------------------------" -ForegroundColor Cyan

$test2 = @{
    logs = @"
2025-01-19 11:20:15.789 ERROR [http-nio-8080-exec-5] com.example.Service.processData(Service.java:45)
java.lang.NullPointerException
    at com.example.Service.processData(Service.java:45)
    at com.example.Controller.handleRequest(Controller.java:23)
    at sun.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
    at sun.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:62)
    at sun.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
    at java.lang.reflect.Method.invoke(Method.java:498)
    at org.springframework.web.method.support.InvocableHandlerMethod.doInvoke(InvocableHandlerMethod.java:205)
    at org.springframework.web.method.support.InvocableHandlerMethod.invokeForRequest(InvocableHandlerMethod.java:133)
"@
    serviceName = "api-service"
    environment = "prod"
    includeAIDiagnosis = $true
} | ConvertTo-Json -Depth 10

try {
    $response2 = Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" `
        -Method POST `
        -ContentType "application/json" `
        -Body $test2 `
        -ErrorAction Stop
    
    Write-Host "✅ Status: $($response2.status)" -ForegroundColor Green
    Write-Host "   Errors Found: $($response2.analysisResult.errorCount)" -ForegroundColor Green
    Write-Host "   Severity: $($response2.analysisResult.severity)" -ForegroundColor Green
    if ($response2.analysisResult.aiDiagnosis) {
        Write-Host "   AI Diagnosis: $($response2.analysisResult.aiDiagnosis.Substring(0, [Math]::Min(200, $response2.analysisResult.aiDiagnosis.Length)))..." -ForegroundColor Green
    }
    Write-Host ""
} catch {
    Write-Host "❌ Test 2 Failed: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

# Test 3: Database Connection Error
Write-Host "Test 3: Database Connection Error" -ForegroundColor Cyan
Write-Host "----------------------------------" -ForegroundColor Cyan

$test3 = @{
    logs = @"
2025-01-19 12:30:45.123 ERROR [main] org.springframework.jdbc.CannotGetJdbcConnectionException: 
Could not get JDBC Connection; nested exception is java.sql.SQLException: 
Connection refused. Check that the hostname and port are correct and that the postmaster is accepting TCP/IP connections.

at org.springframework.jdbc.datasource.DataSourceUtils.getConnection(DataSourceUtils.java:81)
at org.springframework.jdbc.core.JdbcTemplate.execute(JdbcTemplate.java:371)
at org.springframework.jdbc.core.JdbcTemplate.query(JdbcTemplate.java:446)
at com.example.UserRepository.findAll(UserRepository.java:15)
Caused by: java.sql.SQLException: Connection refused
    at org.postgresql.core.v3.ConnectionFactoryImpl.openConnectionImpl(ConnectionFactoryImpl.java:280)
    at org.postgresql.core.ConnectionFactory.openConnection(ConnectionFactory.java:49)
    at org.postgresql.core.PGConnection.<init>(PGConnection.java:211)
"@
    serviceName = "database-service"
    environment = "dev"
    includeAIDiagnosis = $true
} | ConvertTo-Json -Depth 10

try {
    $response3 = Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" `
        -Method POST `
        -ContentType "application/json" `
        -Body $test3 `
        -ErrorAction Stop
    
    Write-Host "✅ Status: $($response3.status)" -ForegroundColor Green
    Write-Host "   Errors Found: $($response3.analysisResult.errorCount)" -ForegroundColor Green
    Write-Host "   Severity: $($response3.analysisResult.severity)" -ForegroundColor Green
    if ($response3.analysisResult.aiDiagnosis) {
        Write-Host "   AI Diagnosis: $($response3.analysisResult.aiDiagnosis.Substring(0, [Math]::Min(200, $response3.analysisResult.aiDiagnosis.Length)))..." -ForegroundColor Green
    }
    Write-Host ""
} catch {
    Write-Host "❌ Test 3 Failed: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

# Test 4: OutOfMemoryError
Write-Host "Test 4: OutOfMemoryError" -ForegroundColor Cyan
Write-Host "-----------------------" -ForegroundColor Cyan

$test4 = @{
    logs = @"
2025-01-19 13:45:30.567 ERROR [GC task thread#0 (ParallelGC)] java.lang.OutOfMemoryError: Java heap space
Exception in thread "main" java.lang.OutOfMemoryError: Java heap space
    at java.util.Arrays.copyOf(Arrays.java:3210)
    at java.util.ArrayList.grow(ArrayList.java:267)
    at java.util.ArrayList.ensureExplicitCapacity(ArrayList.java:241)
    at java.util.ArrayList.ensureCapacityInternal(ArrayList.java:233)
    at java.util.ArrayList.add(ArrayList.java:464)
    at com.example.DataProcessor.processLargeDataset(DataProcessor.java:89)
"@
    serviceName = "data-processor"
    environment = "prod"
    includeAIDiagnosis = $true
} | ConvertTo-Json -Depth 10

try {
    $response4 = Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" `
        -Method POST `
        -ContentType "application/json" `
        -Body $test4 `
        -ErrorAction Stop
    
    Write-Host "✅ Status: $($response4.status)" -ForegroundColor Green
    Write-Host "   Errors Found: $($response4.analysisResult.errorCount)" -ForegroundColor Green
    Write-Host "   Severity: $($response4.analysisResult.severity)" -ForegroundColor Green
    if ($response4.analysisResult.aiDiagnosis) {
        Write-Host "   AI Diagnosis: $($response4.analysisResult.aiDiagnosis.Substring(0, [Math]::Min(200, $response4.analysisResult.aiDiagnosis.Length)))..." -ForegroundColor Green
    }
    Write-Host ""
} catch {
    Write-Host "❌ Test 4 Failed: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

# Test 5: Complex Multi-Error Scenario (SVO-like)
Write-Host "Test 5: Complex Multi-Error Scenario (SVO-like)" -ForegroundColor Cyan
Write-Host "------------------------------------------------" -ForegroundColor Cyan

$test5 = @{
    logs = @"
2025-01-19 14:20:10.234 WARN  [KSU-Notification-Thread] com.amdocs.oss.ziggo.ksu.KSUHelper: 
Failed to send notification to KSU endpoint: Connection timeout after 30 seconds

2025-01-19 14:20:10.456 ERROR [KSU-Notification-Thread] com.amdocs.oss.common.core.error.CoreException: 
Failed to send request to https://ksu-service.example.com/notify
    at com.amdocs.oss.ziggo.ksu.KSUHelper.notifyKSU(KSUHelper.java:78)
    at com.amdocs.oss.ziggo.ksu.SendKSUService.execute(SendKSUService.java:105)
Caused by: java.net.SocketTimeoutException: Connection timed out
    at java.net.SocketInputStream.socketRead0(Native Method)
    at java.net.SocketInputStream.socketRead(SocketInputStream.java:116)
    at java.net.SocketInputStream.read(SocketInputStream.java:171)

2025-01-19 14:20:11.123 WARN  [Activity-Retry-Thread] com.amdocs.oss.ziggo.activity.SigmaKsuNotificationActivity: 
Retrying KSU notification for order: ORD-12345 (attempt 2/3)

2025-01-19 14:20:15.789 ERROR [Activity-Retry-Thread] com.amdocs.oss.ziggo.activity.ActivityException: 
Activity failed after 3 retry attempts
    at com.amdocs.oss.ziggo.activity.SigmaKsuNotificationActivity.retryImpl(SigmaKsuNotificationActivity.java:145)
"@
    serviceName = "SVO-OMS-Adapter"
    environment = "prod"
    includeAIDiagnosis = $true
} | ConvertTo-Json -Depth 10

try {
    $response5 = Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" `
        -Method POST `
        -ContentType "application/json" `
        -Body $test5 `
        -ErrorAction Stop
    
    Write-Host "✅ Status: $($response5.status)" -ForegroundColor Green
    Write-Host "   Errors Found: $($response5.analysisResult.errorCount)" -ForegroundColor Green
    Write-Host "   Warnings Found: $($response5.analysisResult.warningCount)" -ForegroundColor Green
    Write-Host "   Severity: $($response5.analysisResult.severity)" -ForegroundColor Green
    Write-Host "   Recommendations: $($response5.analysisResult.recommendations.Count)" -ForegroundColor Green
    if ($response5.analysisResult.aiDiagnosis) {
        Write-Host "   AI Diagnosis: $($response5.analysisResult.aiDiagnosis.Substring(0, [Math]::Min(300, $response5.analysisResult.aiDiagnosis.Length)))..." -ForegroundColor Green
    }
    Write-Host ""
} catch {
    Write-Host "❌ Test 5 Failed: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
}

# Summary
Write-Host "=== Test Summary ===" -ForegroundColor Green
Write-Host "All tests completed. Check results above." -ForegroundColor Green
Write-Host ""
Write-Host "To view full response, use:" -ForegroundColor Yellow
Write-Host '  $response = Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" -Method POST -ContentType "application/json" -Body $test1' -ForegroundColor Yellow
Write-Host '  $response | ConvertTo-Json -Depth 10' -ForegroundColor Yellow
Write-Host ""

