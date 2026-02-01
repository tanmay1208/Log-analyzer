# Simple Commands for Log Diagnosis Tool

## 🚀 Quick Start Commands

### Start Application
```powershell
.\START_APPLICATION.ps1
```
**Or manually:**
```powershell
cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool
$env:JAVA_HOME\bin\java.exe -jar target\log-diagnosis-tool-1.0.0.jar
```

### Stop Application
```powershell
.\STOP_APPLICATION.ps1
```
**Or manually:**
```powershell
Get-Process -Name java | Where-Object { (Get-CimInstance Win32_Process -Filter "ProcessId = $($_.Id)").CommandLine -like "*log-diagnosis-tool*" } | Stop-Process -Force
```

### Check Status
```powershell
.\CHECK_STATUS.ps1
```
**Or manually:**
```powershell
Invoke-RestMethod -Uri "http://localhost:8080/api/diagnosis/health" -Method GET
```

---

## 🔨 Build Commands

### Clean Build
```powershell
cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool
mvn clean install -DskipTests
```

### Quick Build (without tests)
```powershell
mvn clean package -DskipTests
```

### Run with Maven (alternative)
```powershell
mvn spring-boot:run
```
*Note: This uses default Java in PATH, may need Java 11+*

---

## 🌐 Access URLs

- **Main UI**: http://localhost:8080
- **Trends Dashboard**: http://localhost:8080/trends
- **Health API**: http://localhost:8080/api/diagnosis/health
- **Trend API**: http://localhost:8080/api/diagnosis/trends?days=7
- **H2 Console**: http://localhost:8080/h2-console

---

## 🔍 Troubleshooting

### Check if application is running
```powershell
Get-NetTCPConnection -LocalPort 8080
```

### Check Java version
```powershell
java -version
$env:JAVA_HOME\bin\java.exe -version
```

### View application logs
```powershell
Get-Content startup-output.log -Tail 50
Get-Content startup-error.log -Tail 50
```

### Find application process
```powershell
Get-Process -Name java | Where-Object { (Get-CimInstance Win32_Process -Filter "ProcessId = $($_.Id)").CommandLine -like "*log-diagnosis-tool*" }
```

---

## 📝 Notes

- **Java Version**: Application requires Java 11 or higher (currently using Java 17 from JAVA_HOME)
- **Port**: Application runs on port 8080 by default
- **Database**: H2 database file is stored in `./data/log-diagnosis-db`
- **Startup Time**: Application takes 30-40 seconds to start

