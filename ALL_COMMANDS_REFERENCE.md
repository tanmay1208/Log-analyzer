# All Commands Reference - Complete Guide

This document contains **all commands** you've asked for during the project setup, along with detailed explanations.

---

## Table of Contents

1. [Build & Run Commands](#build--run-commands)
2. [Testing Commands](#testing-commands)
3. [API Testing Commands](#api-testing-commands)
4. [Environment Setup Commands](#environment-setup-commands)
5. [SSL/Certificate Commands](#sslcertificate-commands)
6. [Application Management Commands](#application-management-commands)
7. [Validation Commands](#validation-commands)
8. [UI Access Commands](#ui-access-commands)

---

## Build & Run Commands

### 1. Build the Application

**Command:**
```powershell
mvn clean install
```

**Explanation:**
- `mvn` = Maven build tool
- `clean` = Removes previous build artifacts (target directory)
- `install` = Compiles code, runs tests, packages into JAR, installs to local Maven repository
- **Result:** Creates `target/log-diagnosis-tool-1.0.0.jar`

**When to use:** After making code changes, before running the application

---

### 2. Build Without Tests

**Command:**
```powershell
mvn clean install -DskipTests
```

**Explanation:**
- Same as above, but skips running unit tests
- `-DskipTests` = Skip test execution (faster build)
- **Use when:** You want to build quickly without running tests

---

### 3. Run the Application

**Command:**
```powershell
mvn spring-boot:run
```

**Explanation:**
- `spring-boot:run` = Maven plugin goal to run Spring Boot application
- Starts the application on port 8080 (default)
- **Result:** Application runs at `http://localhost:8080`
- **To stop:** Press `Ctrl+C` in the terminal

---

### 4. Stop Application (Kill Process on Port 8080)

**Command:**
```powershell
$port = 8080; $connections = Get-NetTCPConnection -LocalPort $port -ErrorAction SilentlyContinue; if ($connections) { $processIds = $connections | Select-Object -ExpandProperty OwningProcess -Unique; foreach ($processId in $processIds) { Stop-Process -Id $processId -Force -ErrorAction SilentlyContinue; Write-Host "Stopped process on port $port (PID: $processId)" -ForegroundColor Yellow } } else { Write-Host "No process found on port $port" -ForegroundColor Gray }; Start-Sleep -Seconds 2
```

**Explanation:**
- Finds any process using port 8080
- Kills that process
- **Use when:** Application is stuck or you need to restart it

**Simpler alternative:**
```powershell
Get-Process -Name java | Where-Object { $_.Path -like "*log-diagnosis*" } | Stop-Process -Force
```

---

## Testing Commands

### 5. Run All Test Scenarios

**Command:**
```powershell
powershell -ExecutionPolicy Bypass -File .\test-all-scenarios.ps1
```

**Explanation:**
- Runs comprehensive test suite (9 tests)
- Tests both AI and non-AI analysis
- Tests error handling, filtering, etc.
- **Result:** Shows test results for all scenarios

---

### 6. Health Check Test

**Command:**
```powershell
Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/health" -Method GET
```

**Explanation:**
- Checks if application is running
- **Expected response:** `"Log Diagnosis Tool is running"`
- **Use when:** Verifying application is up before testing

---

### 7. Basic Analysis Test (No AI)

**Command:**
```powershell
$body = @{
    logs = "2024-01-15 10:30:45 ERROR: NullPointerException occurred`n2024-01-15 10:30:46 WARN: Database connection slow"
    includeAIDiagnosis = $false
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" -Method POST -ContentType "application/json" -Body $body
```

**Explanation:**
- Tests rule-based analysis (no AI)
- `logs` = Error message/log content
- `includeAIDiagnosis = $false` = Disables AI analysis
- **Result:** Returns analysis with error counts, patterns, severity (no AI diagnosis)

---

### 8. Full Analysis Test (With AI)

**Command:**
```powershell
$body = @{
    logs = "2024-01-15 10:30:45 ERROR: OutOfMemoryError`nJava heap space exhausted"
    includeAIDiagnosis = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" -Method POST -ContentType "application/json" -Body $body
```

**Explanation:**
- Tests complete functionality including AI diagnosis
- `includeAIDiagnosis = $true` = Enables AI analysis
- **Result:** Returns analysis + AI diagnosis + code suggestions (if application path configured)

---

## API Testing Commands

### 9. Test Internal AI Framework API

**Command:**
```powershell
$headers = @{ "Content-Type" = "application/json"; "X-Effective-Caller" = "harjeesi@amdocs.com"; "API-Key" = "eae40b7b-6ea2-46b8-ae70-0d3d25da6eec" }; $body = @{ llm_model = "gpt-4.1"; messages = @(@{ role = "user"; content = "what is k8 " }) } | ConvertTo-Json -Depth 10; Invoke-RestMethod -Uri "https://ai-framework1:8085/api/v1/call_llm" -Method POST -Headers $headers -Body $body
```

**Explanation:**
- Tests the internal AI framework directly
- `llm_model` = Model to use (gpt-4.1)
- `messages` = Array of messages (role + content)
- **Result:** Returns AI response with message, tokens, cost, duration

---

### 10. Test Subscription API

**Command:**
```powershell
$headers = @{ "Content-Type" = "application/json"; "X-Effective-Caller" = "harjeesi@amdocs.com"; "API-Key" = "eae40b7b-6ea2-46b8-ae70-0d3d25da6eec" }; $body = @{ ntnetUser = "harjeesi@amdocs.com" } | ConvertTo-Json; Invoke-RestMethod -Uri "https://ai-framework1:8085/api/v1/subscriptions" -Method POST -Headers $headers -Body $body
```

**Explanation:**
- Tests subscription endpoint
- Uses API-Key header (not Bearer token)
- **Result:** Subscription response

---

## Environment Setup Commands

### 11. Check Java Version

**Command:**
```powershell
java -version
```

**Explanation:**
- Shows installed Java version
- **Required:** Java 11 or higher
- **Expected output:** Shows version like `java version "11.0.x"`

---

### 12. Check Maven Version

**Command:**
```powershell
mvn -version
```

**Explanation:**
- Shows installed Maven version
- Also shows Java version Maven is using
- **Required:** Maven 3.6 or higher

---

### 13. Set OpenAI API Key (Legacy - Not Used Anymore)

**Command:**
```powershell
$env:OPENAI_API_KEY="sk-your-key-here"
```

**Explanation:**
- Sets environment variable for OpenAI API key
- **Note:** This project now uses internal AI framework, so this is not needed
- **Use when:** Only if you want to test with OpenAI directly

---

### 14. Verify Environment Variable

**Command:**
```powershell
echo $env:OPENAI_API_KEY
```

**Explanation:**
- Displays the value of OPENAI_API_KEY environment variable
- **Use when:** Checking if API key is set

---

## SSL/Certificate Commands

### 15. List Certificates in Java Truststore

**Command:**
```powershell
keytool -list -keystore "$env:JAVA_HOME\lib\security\cacerts" -storepass changeit
```

**Explanation:**
- Lists all certificates in Java's default truststore
- `-keystore` = Path to truststore file
- `-storepass changeit` = Default password (changeit)
- **Use when:** Verifying certificates are imported

---

### 16. Import Certificate to Java Truststore

**Command:**
```powershell
keytool -import -alias metro-root -file "metro-root.crt" -keystore "$env:JAVA_HOME\lib\security\cacerts" -storepass changeit -noprompt
```

**Explanation:**
- Imports a certificate into Java truststore
- `-alias metro-root` = Name for the certificate
- `-file` = Path to certificate file (.crt)
- `-noprompt` = Don't ask for confirmation
- **Use when:** Adding corporate root certificate to fix SSL issues

---

### 17. Export Certificate from Browser

**Steps:**
1. Open website in browser
2. Click lock icon in address bar
3. Click "Certificate"
4. Go to "Details" tab
5. Click "Copy to File"
6. Save as .crt file

**Use when:** Need to export corporate certificate for import

---

## Application Management Commands

### 18. Stop and Restart Application

**Commands:**
```powershell
# Stop
$port = 8080; $connections = Get-NetTCPConnection -LocalPort $port -ErrorAction SilentlyContinue; if ($connections) { $processIds = $connections | Select-Object -ExpandProperty OwningProcess -Unique; foreach ($processId in $processIds) { Stop-Process -Id $processId -Force -ErrorAction SilentlyContinue } }; Start-Sleep -Seconds 2

# Build
mvn clean install -DskipTests

# Start
mvn spring-boot:run
```

**Explanation:**
- Complete restart sequence
- Stops old process, rebuilds, starts fresh
- **Use when:** After code changes or configuration updates

---

### 19. Check Application Logs

**Command:**
```powershell
# If running in terminal, logs appear in console
# Or check application logs if configured
```

**Explanation:**
- Application logs appear in the terminal where you ran `mvn spring-boot:run`
- Look for startup messages, errors, warnings
- **Use when:** Debugging issues

---

## Validation Commands

### 20. Validate AI Analysis is Working

**Command:**
```powershell
$body = @{
    logs = "ERROR: OutOfMemoryError`nJava heap space exhausted"
    includeAIDiagnosis = $true
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" -Method POST -ContentType "application/json" -Body $body

if ($response.analysisResult.aiDiagnosis) {
    Write-Host "✅ AI Analysis Working!" -ForegroundColor Green
    Write-Host "AI Diagnosis: $($response.analysisResult.aiDiagnosis.Substring(0, [Math]::Min(100, $response.analysisResult.aiDiagnosis.Length)))..." -ForegroundColor Gray
} else {
    Write-Host "❌ AI Analysis Not Working" -ForegroundColor Red
}
```

**Explanation:**
- Tests if AI diagnosis is being returned
- Checks if `aiDiagnosis` field is populated
- **Expected:** Should show AI diagnosis text

---

### 21. Validate Code Suggestions are Working

**Command:**
```powershell
$body = @{
    logs = "ERROR: NullPointerException at com.example.Service.process(Service.java:123)"
    includeAIDiagnosis = $true
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" -Method POST -ContentType "application/json" -Body $body

if ($response.analysisResult.codeSuggestions -and $response.analysisResult.codeSuggestions.Count -gt 0) {
    Write-Host "✅ Code Suggestions Working!" -ForegroundColor Green
    $response.analysisResult.codeSuggestions | ForEach-Object { Write-Host "  - $_" -ForegroundColor Gray }
} else {
    Write-Host "⚠️ No code suggestions returned" -ForegroundColor Yellow
}
```

**Explanation:**
- Tests if code suggestions are being extracted from AI response
- Checks `codeSuggestions` array
- **Expected:** Should show code-level suggestions

---

## UI Access Commands

### 22. Open UI in Browser

**Command:**
```powershell
Start-Process "http://localhost:8080/"
```

**Explanation:**
- Opens the web UI in default browser
- **Alternative:** Manually navigate to `http://localhost:8080/` in browser
- **Use when:** Want to use the graphical interface

---

### 23. Test UI API Call

**Command:**
```powershell
# This is what the UI does when you click "Analyze Error"
$body = @{
    logs = "ERROR: Your error message here"
    includeAIDiagnosis = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" -Method POST -ContentType "application/json" -Body $body
```

**Explanation:**
- Simulates what happens when you use the UI
- Same API call the UI makes
- **Use when:** Testing API directly without UI

---

## File System Commands

### 24. List Project Files

**Command:**
```powershell
Get-ChildItem -Path . -Recurse -Include *.java,*.properties,*.xml,*.md,.gitignore -Exclude target | Select-Object FullName
```

**Explanation:**
- Lists all Java, properties, XML, and Markdown files
- Excludes `target` directory (build artifacts)
- **Use when:** Finding specific files in project

---

### 25. Find Specific File

**Command:**
```powershell
Get-ChildItem -Path . -Recurse -Filter "AIDiagnosisService.java" | Select-Object FullName
```

**Explanation:**
- Finds a specific file by name
- Searches recursively in all subdirectories
- **Use when:** Locating a specific file

---

## Configuration Commands

### 26. View Application Configuration

**Command:**
```powershell
Get-Content src\main\resources\application.properties
```

**Explanation:**
- Displays application.properties file
- Shows all configuration settings
- **Use when:** Checking current configuration

---

### 27. Check Application Path Configuration

**Command:**
```powershell
Select-String -Path "src\main\resources\application.properties" -Pattern "application.path"
```

**Explanation:**
- Finds the application.path setting
- **Expected:** `application.path=C:\Users\tanmaykh\.vscode\customization`
- **Use when:** Verifying application path is configured

---

## Quick Reference - Most Used Commands

### Daily Development Workflow

```powershell
# 1. Stop old instance
$port = 8080; Get-NetTCPConnection -LocalPort $port -ErrorAction SilentlyContinue | ForEach-Object { Stop-Process -Id $_.OwningProcess -Force }

# 2. Build
mvn clean install -DskipTests

# 3. Run
mvn spring-boot:run

# 4. Test (in another terminal)
Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/health" -Method GET
```

### Quick Test

```powershell
$body = @{ logs = "ERROR: Test error"; includeAIDiagnosis = $true } | ConvertTo-Json
Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" -Method POST -ContentType "application/json" -Body $body
```

---

## Command Categories Summary

| Category | Commands | Purpose |
|----------|----------|---------|
| **Build** | `mvn clean install` | Compile and package |
| **Run** | `mvn spring-boot:run` | Start application |
| **Stop** | Port 8080 kill command | Stop application |
| **Test** | `test-all-scenarios.ps1` | Run all tests |
| **API Test** | `Invoke-RestMethod` | Test endpoints |
| **UI** | `http://localhost:8080/` | Web interface |
| **Config** | `Get-Content application.properties` | View settings |

---

## Notes

- All PowerShell commands assume you're in the project root directory
- Replace placeholder values (like API keys) with actual values
- Application runs on port 8080 by default
- Default application path: `C:\Users\tanmaykh\.vscode\customization`
- Internal AI Framework: `https://ai-framework1:8085/api/v1/call_llm`

---

**Last Updated:** $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")

