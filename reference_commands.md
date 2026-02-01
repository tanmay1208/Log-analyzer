# Reference Commands for Log Diagnosis Tool

This file contains all commands used during setup, build, and operation of the log diagnosis tool, along with their explanations.

---

## 🔍 Java and Keystore Commands

### Find Java Installation
```powershell
where.exe java
```
**Explanation:** Locates all Java executables in the system PATH. Shows multiple Java installations if present.

**Output Example:**
```
C:\Program Files (x86)\Java\jre1.8.0_202\bin\java.exe
C:\Program Files\Common Files\Oracle\Java\javapath\java.exe
C:\Program Files\Java\jdk-17\bin\java.exe
```

---

### Check JAVA_HOME Environment Variable
```powershell
echo $env:JAVA_HOME
```
**Explanation:** Displays the JAVA_HOME environment variable, which points to the JDK installation directory.

**Output Example:**
```
C:\Program Files\Java\jdk-17
```

---

### List Certificates in Java Keystore
```powershell
cd "C:\Program Files\Java\jdk-17\lib\security"
keytool -list -keystore cacerts -storepass changeit
```
**Explanation:**
- `cd`: Changes directory to Java security folder where `cacerts` (default truststore) is located
- `keytool -list`: Lists all certificates in the keystore
- `-keystore cacerts`: Specifies the default Java truststore file
- `-storepass changeit`: Provides the default password for cacerts (may need to be changed in production)

**Note:** The `cacerts` file contains trusted root CA certificates that Java uses to verify SSL/TLS connections.

---

### Search for Specific Certificates in Keystore
```powershell
cd "C:\Program Files\Java\jdk-17\lib\security"
keytool -list -keystore cacerts -storepass changeit | Select-String -Pattern "openai|corporate|root|ca" -CaseSensitive:$false
```
**Explanation:**
- `keytool -list`: Lists certificates
- `| Select-String`: PowerShell pipe to filter output
- `-Pattern "openai|corporate|root|ca"`: Searches for certificates containing these keywords
- `-CaseSensitive:$false`: Case-insensitive search

**Use Case:** Verify if corporate or specific root certificates are installed.

**Example - Search for Amdocs Certificates:**
```powershell
cd "C:\Program Files\Java\jdk-17\lib\security"
keytool -list -keystore cacerts -storepass changeit | Select-String -Pattern "amdocs" -CaseSensitive:$false
```
**Output Example:**
```
amdocs-root-ca, Jan 16, 2026, trustedCertEntry
amdocs_root_ca.root, Aug 12, 2025, trustedCertEntry
amdocs ca certificate, Aug 12, 2025, trustedCertEntry
amdocs neo certificate, Aug 12, 2025, trustedCertEntry
```

---

### Count Total Certificates in Keystore
```powershell
cd "C:\Program Files\Java\jdk-17\lib\security"
keytool -list -keystore cacerts -storepass changeit | Measure-Object -Line
```
**Explanation:**
- `keytool -list`: Lists all certificates
- `| Measure-Object -Line`: Counts the number of lines in output (approximate certificate count)

---

## 🔨 Maven Build Commands

### Clean and Build Project
```powershell
cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool
mvn clean install -DskipTests
```
**Explanation:**
- `cd`: Navigate to project directory
- `mvn clean`: Removes previous build artifacts (target directory)
- `mvn install`: Compiles code, runs tests, packages JAR, and installs to local Maven repository
- `-DskipTests`: Skips running unit tests (faster build, use when tests are not ready)

**Output:** Creates `target/log-diagnosis-tool-1.0.0.jar`

**Build Success Output:**
```
[INFO] BUILD SUCCESS
[INFO] Total time:  12.589 s
[INFO] Finished at: 2026-01-19T14:08:59+05:30
```

**Note:** If you see compilation errors, check that all required fields are present in model classes (use `@Data` from Lombok for automatic getters/setters).

---

### Build Without Tests (Faster)
```powershell
mvn clean package -DskipTests
```
**Explanation:**
- `mvn package`: Similar to install but doesn't install to local repository
- Faster for quick builds

---

### Run Spring Boot Application
```powershell
mvn spring-boot:run
```
**Explanation:**
- `spring-boot:run`: Maven plugin goal that compiles and runs the Spring Boot application
- Application starts on port 8080 by default (configurable in `application.properties`)

**Note:** Application runs in foreground. Press `Ctrl+C` to stop.

---

## 🔑 Environment Variable Commands

### Set OpenAI API Key (PowerShell)
```powershell
$env:OPENAI_API_KEY="sk-your-actual-api-key-here"
```
**Explanation:**
- `$env:VARIABLE_NAME`: Sets an environment variable in current PowerShell session
- Variable is only available in the current terminal session
- Restart terminal or set again after closing

### Check OpenAI API Key Value
```powershell
echo $env:OPENAI_API_KEY
```
**Explanation:**
- `echo`: Displays the value of the environment variable
- Shows the API key if set, or empty if not set

**Alternative Methods:**
```powershell
# Method 1: Using Write-Host
Write-Host $env:OPENAI_API_KEY

# Method 2: Check if it's set (returns True/False)
if ($env:OPENAI_API_KEY) {
    Write-Host "API Key is set: $($env:OPENAI_API_KEY.Substring(0, 7))..." -ForegroundColor Green
} else {
    Write-Host "API Key is NOT set" -ForegroundColor Red
}

# Method 3: List all OpenAI-related environment variables
Get-ChildItem Env: | Where-Object { $_.Name -like "*OPENAI*" }

# Method 4: Check length (to verify it's not empty)
Write-Host "API Key length: $($env:OPENAI_API_KEY.Length)"
```

---

### Set OpenAI API Key (Persistent - User Level)
```powershell
[System.Environment]::SetEnvironmentVariable("OPENAI_API_KEY", "sk-your-key", "User")
```
**Explanation:**
- Sets environment variable at user level (persists across sessions)
- Requires restart of terminal/application to take effect
- `"User"`: Scope - available to current user only

---

### List All Environment Variables
```powershell
Get-ChildItem Env:
```
**Explanation:** Lists all environment variables in current session.

**Filter for OpenAI:**
```powershell
Get-ChildItem Env: | Where-Object { $_.Name -like "*OPENAI*" }
```

---

## 🧪 Testing Commands

### Health Check Endpoint
```powershell
curl -X GET http://localhost:8080/api/diagnosis/health
```
**Explanation:**
- `curl`: Command-line tool for making HTTP requests
- `-X GET`: Specifies HTTP GET method
- Tests if application is running and responding

**Alternative (PowerShell):**
```powershell
Invoke-WebRequest -Uri "http://localhost:8080/api/diagnosis/health" -Method GET
```

### Run AI Analysis Test Suite
```powershell
cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool
.\test-ai-analysis.ps1
```
**Explanation:**
- Runs comprehensive test suite with 5 different error scenarios
- Tests BeanCreationException, NullPointerException, Database errors, OutOfMemoryError, and complex multi-error scenarios
- Each test includes AI diagnosis if API key is configured

**Quick Single Test:**
```powershell
.\test-ai-analysis-simple.ps1
```
**Explanation:**
- Quick single test case for fast verification
- Tests basic error analysis with AI diagnosis

---

### Test Log Analysis Endpoint (Basic)
```powershell
curl -X POST http://localhost:8080/api/diagnosis/analyze `
  -H "Content-Type: application/json" `
  -d '{\"logs\": \"ERROR: BeanCreationException: Error creating bean\"}'
```
**Explanation:**
- `-X POST`: HTTP POST method
- `-H "Content-Type: application/json"`: Sets request header
- `-d`: Request body (data)
- `` ` ``: PowerShell line continuation character

**PowerShell Alternative:**
```powershell
$body = @{
    logs = "ERROR: BeanCreationException: Error creating bean"
} | ConvertTo-Json

Invoke-WebRequest -Uri "http://localhost:8080/api/diagnosis/analyze" `
  -Method POST `
  -ContentType "application/json" `
  -Body $body
```

### Test AI Log Analysis (With AI Diagnosis)
```powershell
$body = @{
    logs = @"
ERROR: BeanCreationException: Error creating bean with name 'userService'
Caused by: org.springframework.beans.factory.NoSuchBeanDefinitionException: 
No qualifying bean of type [com.example.UserRepository] found
"@
    serviceName = "user-service"
    environment = "dev"
    includeAIDiagnosis = $true
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/analyze" `
    -Method POST `
    -ContentType "application/json" `
    -Body $body

# Display results
Write-Host "Status: $($response.status)"
Write-Host "Errors: $($response.analysisResult.errorCount)"
Write-Host "Severity: $($response.analysisResult.severity)"
Write-Host "AI Diagnosis: $($response.analysisResult.aiDiagnosis)"
```
**Explanation:**
- `includeAIDiagnosis = $true`: Enables AI-powered diagnosis (requires OPENAI_API_KEY)
- `Invoke-RestMethod`: PowerShell cmdlet that automatically parses JSON response
- Response includes both rule-based analysis and AI diagnosis

**View Full Response:**
```powershell
$response | ConvertTo-Json -Depth 10
```

---

## 📁 File and Directory Commands

### Create Directory Structure
```powershell
New-Item -ItemType Directory -Force -Path src\main\java\com\ziggo\diagnosis\controller
```
**Explanation:**
- `New-Item`: Creates new files or directories
- `-ItemType Directory`: Specifies directory creation
- `-Force`: Creates parent directories if they don't exist
- `-Path`: Target path

**Create Multiple Directories:**
```powershell
New-Item -ItemType Directory -Force -Path src\main\java\com\ziggo\diagnosis\controller, src\main\java\com\ziggo\diagnosis\service
```

---

### List Directory Contents
```powershell
Get-ChildItem -Path "C:\Users\tanmaykh\.vscode\log-diagnosis-tool"
```
**Explanation:**
- `Get-ChildItem`: Lists files and directories (alias: `ls`, `dir`)
- `-Path`: Target directory

**Recursive (all subdirectories):**
```powershell
Get-ChildItem -Recurse
```

---

### Check if File Exists
```powershell
Test-Path "C:\Users\tanmaykh\.vscode\log-diagnosis-tool\pom.xml"
```
**Explanation:**
- `Test-Path`: Returns `True` if file/directory exists, `False` otherwise

---

## 🔐 SSL Certificate Management Commands

### Import Certificate into Keystore
```powershell
cd "C:\Program Files\Java\jdk-17\lib\security"
keytool -import -alias corporate-cert -file "C:\path\to\certificate.cer" -keystore cacerts -storepass changeit
```
**Explanation:**
- `keytool -import`: Imports a certificate into keystore
- `-alias corporate-cert`: Friendly name for the certificate
- `-file`: Path to certificate file (.cer, .crt, .pem)
- `-keystore cacerts`: Target keystore
- `-storepass changeit`: Keystore password

**Note:** You'll be prompted to trust the certificate (type `yes`).

---

### Verify Certificate Import
```powershell
keytool -list -keystore cacerts -storepass changeit | findstr corporate-cert
```
**Explanation:**
- `findstr`: Windows command to search for text in output
- Verifies the certificate was successfully added

---

### Export Certificate from Keystore
```powershell
keytool -export -alias corporate-cert -keystore cacerts -storepass changeit -file exported-cert.cer
```
**Explanation:**
- `keytool -export`: Exports certificate from keystore
- `-file`: Output file path

---

## 🚀 Application Startup Commands

### Start Application with API Key
```powershell
cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool
$env:OPENAI_API_KEY="sk-your-key-here"
mvn spring-boot:run
```
**Explanation:**
- Sets API key for current session
- Starts Spring Boot application
- Application will use the API key from environment variable

**Note:** Replace `sk-your-key-here` with your actual OpenAI API key. If you don't have one, the application will still work but AI diagnosis will be unavailable.

**⚠️ IMPORTANT:** The API key must be set BEFORE starting the application. If you set it after the application starts, you need to restart the application for it to take effect.

**Quick Setup Script:**
```powershell
.\SET_API_KEY_AND_RESTART.ps1
```
**Explanation:**
- Interactive script that prompts for API key
- Stops any running application
- Starts application with API key set
- Opens in new window

**Start in Background:**
```powershell
cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool
$env:OPENAI_API_KEY="sk-your-key-here"
Start-Job -ScriptBlock { cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool; mvn spring-boot:run }
```

---

### Start Application in Background (PowerShell)
```powershell
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool; `$env:OPENAI_API_KEY='sk-key'; mvn spring-boot:run"
```
**Explanation:**
- `Start-Process`: Runs process in new window
- `-NoExit`: Keeps window open after command
- Runs application in separate terminal window

### Stop Running Application
```powershell
# Find process using port 8080
netstat -ano | findstr :8080

# Stop the process (replace PID with actual process ID)
Get-Process -Id <PID> | Stop-Process -Force
```
**Explanation:**
- `netstat -ano`: Shows network connections with process IDs
- `findstr :8080`: Filters for port 8080
- `Get-Process -Id <PID>`: Gets process by ID
- `Stop-Process -Force`: Forcefully stops the process

**One-liner to stop application on port 8080:**
```powershell
$pid = (Get-NetTCPConnection -LocalPort 8080 -ErrorAction SilentlyContinue).OwningProcess; if($pid){Stop-Process -Id $pid -Force; Write-Host "Application stopped"}
```

---

## 📊 Monitoring Commands

### Check if Port is in Use
```powershell
netstat -ano | findstr :8080
```
**Explanation:**
- `netstat -ano`: Shows network connections and listening ports
- `findstr :8080`: Filters for port 8080
- Shows PID (Process ID) of application using the port

---

### Check Java Process
```powershell
Get-Process java
```
**Explanation:**
- Lists all running Java processes
- Shows memory usage, CPU, etc.

**Kill Java Process:**
```powershell
Stop-Process -Id <PID> -Force
```

---

## 🔍 Search and Find Commands

### Search for Text in Files (PowerShell)
```powershell
Select-String -Path "*.java" -Pattern "SSL" -Recurse
```
**Explanation:**
- `Select-String`: Searches for text patterns in files
- `-Path`: File pattern or directory
- `-Pattern`: Text to search for (regex supported)
- `-Recurse`: Search in subdirectories

---

### Find Files by Name
```powershell
Get-ChildItem -Recurse -Filter "*.java" | Where-Object { $_.Name -like "*Service*" }
```
**Explanation:**
- `-Recurse`: Search recursively
- `-Filter`: File pattern
- `Where-Object`: Filters results by condition

---

## 📝 Notes

### Command Line Continuation in PowerShell
- Use backtick `` ` `` at end of line for multi-line commands
- Example:
```powershell
curl -X POST http://localhost:8080/api/diagnosis/analyze `
  -H "Content-Type: application/json" `
  -d '{"logs": "error"}'
```

### PowerShell vs CMD
- Most commands shown are PowerShell-specific
- For CMD, use `set VARIABLE=value` instead of `$env:VARIABLE="value"`
- Use `&&` for command chaining in CMD (not PowerShell)

### Path Separators
- Windows: Use backslash `\` or forward slash `/`
- PowerShell accepts both, but backslash is standard

---

## 🔄 Common Workflows

### Complete Setup and Start Workflow
```powershell
# 1. Navigate to project
cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool

# 2. Set API key
$env:OPENAI_API_KEY="sk-your-key-here"

# 3. Build project
mvn clean install -DskipTests

# 4. Start application
mvn spring-boot:run
```

### Test Application Workflow
```powershell
# 1. Check health
curl http://localhost:8080/api/diagnosis/health

# 2. Test analysis
$body = @{ logs = "ERROR: Test error message" } | ConvertTo-Json
Invoke-WebRequest -Uri "http://localhost:8080/api/diagnosis/analyze" -Method POST -ContentType "application/json" -Body $body
```

---

## 📚 Additional Resources

- **Maven Documentation:** https://maven.apache.org/
- **Spring Boot Documentation:** https://spring.io/projects/spring-boot
- **Java Keytool Guide:** https://docs.oracle.com/javase/8/docs/technotes/tools/unix/keytool.html
- **PowerShell Documentation:** https://docs.microsoft.com/powershell/

---

**Last Updated:** 2025-01-16
**Maintained By:** Development Team

