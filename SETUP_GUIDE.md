# Setup Guide - Getting Your Log Analyzer Running

## 🚀 Step-by-Step Setup Instructions

Follow these steps in order to get your log analyzer up and running.

---

## **Step 1: Verify Prerequisites** ✅

### Check Java Version
```powershell
java -version
```
**Expected:** Should show Java 11 or higher (e.g., `java version "11.0.x"` or `java version "17.0.x"`)

**If Java is not installed:**
- Download from: https://adoptium.net/
- Install Java 11 or higher
- Restart your terminal/PowerShell

### Check Maven Version
```powershell
mvn -version
```
**Expected:** Should show Maven 3.6 or higher (e.g., `Apache Maven 3.8.x`)

**If Maven is not installed:**
- Download from: https://maven.apache.org/download.cgi
- Extract and add to PATH
- Or use: `choco install maven` (if you have Chocolatey)

---

## **Step 2: Get OpenAI API Key** 🔑

### Option A: If you already have an OpenAI account
1. Go to: https://platform.openai.com/api-keys
2. Click "Create new secret key"
3. Copy the key (it starts with `sk-...`)
4. **Important:** Save it somewhere safe - you won't see it again!

### Option B: If you don't have an OpenAI account
1. Go to: https://platform.openai.com/signup
2. Create an account
3. Add payment method (OpenAI charges per API call, but very cheap)
4. Go to API keys section
5. Create a new key

**Note:** You can test without OpenAI API key, but AI diagnosis won't work. The rest of the application will still function.

---

## **Step 3: Set OpenAI API Key** 🔐

### **Method 1: Environment Variable (Recommended - More Secure)**

#### For Current PowerShell Session:
```powershell
$env:OPENAI_API_KEY="sk-your-actual-api-key-here"
```

#### For Permanent Setup (Windows):
1. Open System Properties:
   - Press `Win + R`
   - Type: `sysdm.cpl`
   - Press Enter
2. Click "Environment Variables"
3. Under "User variables", click "New"
4. Variable name: `OPENAI_API_KEY`
5. Variable value: `sk-your-actual-api-key-here`
6. Click OK on all dialogs
7. **Restart your terminal/PowerShell** for changes to take effect

#### Verify it's set:
```powershell
echo $env:OPENAI_API_KEY
```
Should show your API key.

### **Method 2: application.properties (Less Secure - Not Recommended)**
Only use if environment variable doesn't work.

1. Open: `src/main/resources/application.properties`
2. Find the line: `openai.api.key=${OPENAI_API_KEY:}`
3. Replace with: `openai.api.key=sk-your-actual-api-key-here`
4. **Warning:** Don't commit this file to Git if you do this!

---

## **Step 4: Build the Project** 🔨

Open PowerShell in the project directory and run:

```powershell
mvn clean install
```

**What this does:**
- Downloads all dependencies (Spring Boot, OpenAI client, etc.)
- Compiles all Java files
- Runs tests (if any)
- Creates a JAR file in `target/` folder

**Expected output:**
```
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
```

**If you see errors:**
- **"JAVA_HOME not set"**: Set JAVA_HOME environment variable to your Java installation
- **"Maven not found"**: Make sure Maven is in your PATH
- **Network errors**: Check your internet connection (Maven downloads dependencies)

**First time build takes longer** (2-5 minutes) because it downloads all libraries.

---

## **Step 5: Run the Application** ▶️

### Option A: Using Maven (Recommended for Development)
```powershell
mvn spring-boot:run
```

**Expected output:**
```
  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::                (v2.7.14)

... (more Spring Boot startup messages)

Started LogDiagnosisApplication in X.XXX seconds
```

**You'll know it's running when you see:**
- `Started LogDiagnosisApplication`
- No errors
- Application is listening on port 8080

**Keep this terminal open** - the application runs in this window.

### Option B: Using JAR File (For Production)
```powershell
java -jar target\log-diagnosis-tool-1.0.0.jar
```

---

## **Step 6: Test the Application** 🧪

### Test 1: Health Check

Open a **NEW PowerShell window** (keep the running app in the first window) and run:

```powershell
curl http://localhost:8080/api/logs/health
```

**Expected response:**
```
Log Diagnosis Tool is running
```

### Test 2: Analyze Logs (Simple)

```powershell
curl -X POST http://localhost:8080/api/logs/analyze `
  -H "Content-Type: application/json" `
  -d '{\"logContent\": \"2024-01-15 10:30:45 ERROR: Application crashed\nNullPointerException at line 123\", \"includeAIDiagnosis\": false}'
```

**Note:** Using `includeAIDiagnosis: false` to test without OpenAI first.

**Expected response:** JSON with analysis results.

### Test 3: Analyze with AI (Full Feature)

```powershell
curl -X POST http://localhost:8080/api/logs/analyze `
  -H "Content-Type: application/json" `
  -d '{\"logContent\": \"2024-01-15 10:30:45 ERROR: OutOfMemoryError\nJava heap space exhausted\", \"includeAIDiagnosis\": true}'
```

**Expected response:** JSON with AI diagnosis included.

---

## **Step 7: Test Using Browser or Postman** 🌐

### Using Browser:
You can't directly POST from browser, but you can check health:
- Open: http://localhost:8080/api/logs/health

### Using Postman (Recommended):

1. **Download Postman:** https://www.postman.com/downloads/

2. **Create New Request:**
   - Method: `POST`
   - URL: `http://localhost:8080/api/logs/analyze`
   - Headers: 
     - Key: `Content-Type`
     - Value: `application/json`
   - Body (select "raw" and "JSON"):
   ```json
   {
     "logContent": "2024-01-15 10:30:45 ERROR: Database connection failed\n2024-01-15 10:30:46 WARN: Retrying connection\n2024-01-15 10:30:47 INFO: Connection established",
     "includeAIDiagnosis": true
   }
   ```

3. **Click Send**

4. **Expected Response:**
   ```json
   {
     "status": "SUCCESS",
     "message": "Log analysis completed successfully",
     "timestamp": "2024-01-15T10:30:50",
     "analysisResult": {
       "totalLines": 3,
       "errorCount": 1,
       "warningCount": 1,
       "infoCount": 1,
       "errorPatterns": ["Database connection failed"],
       "severity": "MEDIUM",
       "aiDiagnosis": "...",
       "recommendations": [...]
     }
   }
   ```

---

## **Step 8: Test with Real Log File** 📄

### Create a Test Log File:

Create `test-log.txt`:
```
2024-01-15 10:30:45 ERROR com.example.Service - NullPointerException occurred
	at com.example.Service.process(Service.java:123)
	at com.example.Controller.handle(Controller.java:45)
2024-01-15 10:30:46 WARN com.example.Service - Database connection slow
2024-01-15 10:30:47 INFO com.example.Service - Processing request ID: 12345
2024-01-15 10:30:48 ERROR com.example.Service - SQLException: Connection timeout
	at com.example.Database.connect(Database.java:67)
2024-01-15 10:30:49 INFO com.example.Service - Request completed
```

### Read and Send Log File:

```powershell
$logContent = Get-Content test-log.txt -Raw
$body = @{
    logContent = $logContent
    includeAIDiagnosis = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/logs/analyze" `
  -Method POST `
  -ContentType "application/json" `
  -Body $body
```

---

## 🛠️ Troubleshooting

### Problem: "Port 8080 already in use"
**Solution:**
- Change port in `application.properties`: `server.port=8081`
- Or stop the application using port 8080

### Problem: "OPENAI_API_KEY not found"
**Solution:**
- Verify environment variable: `echo $env:OPENAI_API_KEY`
- Restart terminal after setting environment variable
- Or add directly to `application.properties` (less secure)

### Problem: "Maven build fails"
**Solution:**
- Check internet connection
- Try: `mvn clean install -U` (force update)
- Check Java version: `java -version`

### Problem: "Application won't start"
**Solution:**
- Check logs in the terminal for error messages
- Verify Java 11+ is installed
- Check if port 8080 is available

### Problem: "AI diagnosis not working"
**Solution:**
- Verify API key is set correctly
- Check OpenAI account has credits
- Check application logs for OpenAI errors
- Try with `includeAIDiagnosis: false` first to test other features

---

## 📋 Quick Reference Commands

```powershell
# Set API key (current session)
$env:OPENAI_API_KEY="sk-your-key-here"

# Build project
mvn clean install

# Run application
mvn spring-boot:run

# Test health (in new terminal)
curl http://localhost:8080/api/logs/health

# Test analysis (in new terminal)
curl -X POST http://localhost:8080/api/logs/analyze `
  -H "Content-Type: application/json" `
  -d '{\"logContent\": \"ERROR: Test error\", \"includeAIDiagnosis\": false}'
```

---

## ✅ Success Checklist

- [ ] Java 11+ installed and verified
- [ ] Maven installed and verified
- [ ] OpenAI API key obtained
- [ ] API key set as environment variable
- [ ] Project builds successfully (`mvn clean install`)
- [ ] Application starts (`mvn spring-boot:run`)
- [ ] Health check works (`/api/logs/health`)
- [ ] Log analysis works (`/api/logs/analyze`)
- [ ] AI diagnosis works (if API key is set)

---

## 🎯 Next Steps After Setup

1. **Try with your own log files** - Test with real application logs
2. **Customize patterns** - Add more error patterns in `LogPatternMatcher.java`
3. **Adjust AI prompts** - Modify prompts in `AIDiagnosisService.java`
4. **Add more endpoints** - Extend `LogAnalysisController.java`
5. **Deploy** - Deploy to a server for production use

---

## 📞 Need Help?

If you encounter issues:
1. Check the error messages in the terminal
2. Review the logs
3. Verify all prerequisites are met
4. Check the `README.md` for more details

**You're all set! Happy log analyzing!** 🎉

