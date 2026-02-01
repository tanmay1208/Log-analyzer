# Step-by-Step Guide - From API Key to Running Application

## 🎯 You're at Step 3: Setting Up and Running

Since you have your API key, let's get everything running!

---

## **Step 1: Set Your OpenAI API Key** 🔑

### Option A: Temporary (Quick Test - Recommended First)

Open PowerShell in your project directory and run:

```powershell
$env:OPENAI_API_KEY="sk-paste-your-actual-key-here"
```

**Important:** Replace `sk-paste-your-actual-key-here` with your actual key!

**Example:**
```powershell
$env:OPENAI_API_KEY="sk-proj-abc123xyz789def456ghi012jkl345mno678pqr901stu234vwx567"
```

### Verify It's Set:

```powershell
echo $env:OPENAI_API_KEY
```

**Expected output:** Your API key (should start with `sk-`)

**If you see nothing or empty:** The key wasn't set correctly. Try again.

---

## **Step 2: Build the Project** 🔨

This downloads all dependencies and compiles your code.

### Run the Build Command:

```powershell
mvn clean install
```

### What Happens:

1. **Downloads dependencies** (Spring Boot, OpenAI client, etc.)
   - First time: Takes 2-5 minutes (downloading libraries)
   - Subsequent builds: Faster (30 seconds - 2 minutes)

2. **Compiles Java files** (converts .java to .class)

3. **Runs tests** (if any exist)

4. **Creates JAR file** in `target/` folder

### Expected Output:

```
[INFO] Scanning for projects...
[INFO] 
[INFO] -----------------< com.ziggo:log-diagnosis-tool >-----------------
[INFO] Building Log Diagnosis Tool 1.0.0
[INFO] --------------------------------[ jar ]---------------------------------
...
[INFO] BUILD SUCCESS
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  XX.XXX s
[INFO] Finished at: YYYY-MM-DD HH:MM:SS
```

### If You See Errors:

**Error: "JAVA_HOME not set"**
- Solution: Your Java is fine (we checked earlier), but try:
  ```powershell
  $env:JAVA_HOME="C:\Program Files\Java\jdk-17"
  mvn clean install
  ```

**Error: "Could not resolve dependencies"**
- Solution: Check internet connection
- Try: `mvn clean install -U` (force update)

**Error: Network/Certificate issues**
- Solution: This is a corporate network issue. The build should still work, but might take longer.

**If build succeeds:** You're ready for the next step! ✅

---

## **Step 3: Run the Application** ▶️

### Start the Application:

```powershell
mvn spring-boot:run
```

### What Happens:

1. **Starts Spring Boot application**
2. **Downloads Spring Boot** (if first time)
3. **Initializes components**
4. **Starts web server** on port 8080

### Expected Output:

```
  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::                (v2.7.14)

... (more startup messages)

2024-01-15 10:30:45 INFO  com.ziggo.diagnosis.LogDiagnosisApplication - Starting LogDiagnosisApplication
...
2024-01-15 10:30:47 INFO  com.ziggo.diagnosis.LogDiagnosisApplication - Started LogDiagnosisApplication in X.XXX seconds (JVM running for X.XXX)
```

### Key Indicators of Success:

✅ You see: `Started LogDiagnosisApplication`  
✅ No error messages  
✅ Application keeps running (doesn't exit)  
✅ Last line shows "Started" with time

### Keep This Terminal Open!

**Important:** The application runs in this terminal window. Don't close it!  
If you close it, the application stops.

### If You See Errors:

**Error: "Port 8080 already in use"**
- Solution: Another application is using port 8080
- Option 1: Stop the other application
- Option 2: Change port in `application.properties`:
  ```
  server.port=8081
  ```
  Then restart

**Error: "OPENAI_API_KEY not found"**
- Solution: Make sure you set it in Step 1
- Verify: `echo $env:OPENAI_API_KEY`
- If empty, set it again and restart the app

**Error: Application crashes immediately**
- Check the error message in the terminal
- Common issues: Missing dependencies, port conflicts

---

## **Step 4: Test the Application** 🧪

### Open a NEW PowerShell Window

**Important:** Keep the application running in the first terminal.  
Open a **second** PowerShell window for testing.

### Test 1: Health Check (Simple)

```powershell
curl http://localhost:8080/api/logs/health
```

**Expected response:**
```
Log Diagnosis Tool is running
```

**If you see this:** ✅ Your application is working!

**If you see connection error:**
- Make sure the app is running in the first terminal
- Check if port 8080 is correct
- Wait a few seconds for app to fully start

---

### Test 2: Analyze Logs (Without AI - Quick Test)

```powershell
curl -X POST http://localhost:8080/api/logs/analyze `
  -H "Content-Type: application/json" `
  -d '{\"logContent\": \"2024-01-15 10:30:45 ERROR: Application crashed\nNullPointerException at line 123\", \"includeAIDiagnosis\": false}'
```

**Expected response:** JSON with analysis results (no AI diagnosis)

**What you should see:**
```json
{
  "status": "SUCCESS",
  "message": "Log analysis completed successfully",
  "analysisResult": {
    "totalLines": 2,
    "errorCount": 1,
    "errorPatterns": ["NullPointerException"],
    "severity": "MEDIUM",
    ...
  }
}
```

**If this works:** ✅ Basic functionality is working!

---

### Test 3: Analyze with AI (Full Feature Test)

```powershell
curl -X POST http://localhost:8080/api/logs/analyze `
  -H "Content-Type: application/json" `
  -d '{\"logContent\": \"2024-01-15 10:30:45 ERROR: OutOfMemoryError\nJava heap space exhausted\", \"includeAIDiagnosis\": true}'
```

**Expected response:** JSON with AI diagnosis included

**What you should see:**
```json
{
  "status": "SUCCESS",
  "analysisResult": {
    ...
    "aiDiagnosis": "The application is experiencing an OutOfMemoryError...",
    ...
  }
}
```

**If you see `"aiDiagnosis": "..."` with actual text:** ✅ AI is working!

**If you see `"aiDiagnosis": "AI diagnosis unavailable..."`:**
- API key might not be set correctly
- Check: `echo $env:OPENAI_API_KEY` in the terminal where you started the app
- Restart the application after setting the key

---

## **Step 5: Test with Real Log File** 📄

### Create a Test Log File:

Create a file called `test-log.txt` in your project directory:

```powershell
@"
2024-01-15 10:30:45 ERROR com.example.Service - NullPointerException occurred
	at com.example.Service.process(Service.java:123)
	at com.example.Controller.handle(Controller.java:45)
2024-01-15 10:30:46 WARN com.example.Service - Database connection slow
2024-01-15 10:30:47 INFO com.example.Service - Processing request ID: 12345
2024-01-15 10:30:48 ERROR com.example.Service - SQLException: Connection timeout
	at com.example.Database.connect(Database.java:67)
2024-01-15 10:30:49 INFO com.example.Service - Request completed
"@ | Out-File -FilePath test-log.txt -Encoding utf8
```

### Send Log File for Analysis:

```powershell
$logContent = Get-Content test-log.txt -Raw
$body = @{
    logContent = $logContent
    includeAIDiagnosis = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri "http://localhost:8080/api/logs/analyze" `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

**Expected:** Detailed analysis with AI diagnosis of your log file!

---

## **Step 6: Test Using Postman (Optional but Recommended)** 🌐

### Download Postman:

1. Go to: https://www.postman.com/downloads/
2. Download and install Postman
3. Open Postman

### Create Request:

1. **Click "New"** → **"HTTP Request"**

2. **Set Method:** `POST`

3. **Set URL:** `http://localhost:8080/api/logs/analyze`

4. **Go to Headers tab:**
   - Key: `Content-Type`
   - Value: `application/json`

5. **Go to Body tab:**
   - Select **"raw"**
   - Select **"JSON"** from dropdown
   - Paste this:
   ```json
   {
     "logContent": "2024-01-15 10:30:45 ERROR: Database connection failed\n2024-01-15 10:30:46 WARN: Retrying connection\n2024-01-15 10:30:47 INFO: Connection established",
     "includeAIDiagnosis": true
   }
   ```

6. **Click "Send"**

7. **See the response** with full analysis!

---

## 📋 Complete Command Sequence (Copy-Paste Ready)

Here's everything in order:

### Terminal 1 (Main - Keep Open):

```powershell
# 1. Navigate to project (if not already there)
cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool

# 2. Set API key (replace with your actual key)
$env:OPENAI_API_KEY="sk-your-actual-key-here"

# 3. Build project
mvn clean install

# 4. Run application (keep this running)
mvn spring-boot:run
```

### Terminal 2 (Testing - New Window):

```powershell
# 1. Health check
curl http://localhost:8080/api/logs/health

# 2. Test without AI
curl -X POST http://localhost:8080/api/logs/analyze `
  -H "Content-Type: application/json" `
  -d '{\"logContent\": \"ERROR: Test error\", \"includeAIDiagnosis\": false}'

# 3. Test with AI
curl -X POST http://localhost:8080/api/logs/analyze `
  -H "Content-Type: application/json" `
  -d '{\"logContent\": \"ERROR: OutOfMemoryError\", \"includeAIDiagnosis\": true}'
```

---

## ✅ Success Checklist

After following all steps, you should have:

- [ ] API key set and verified
- [ ] Project built successfully (`mvn clean install` shows BUILD SUCCESS)
- [ ] Application running (`mvn spring-boot:run` shows "Started LogDiagnosisApplication")
- [ ] Health check works (returns "Log Diagnosis Tool is running")
- [ ] Log analysis works (returns JSON with results)
- [ ] AI diagnosis works (returns JSON with "aiDiagnosis" field populated)

---

## 🐛 Troubleshooting

### Problem: "Port 8080 already in use"

**Solution:**
```powershell
# Change port in application.properties
# Find: server.port=8080
# Change to: server.port=8081
# Then use: http://localhost:8081 in your tests
```

### Problem: API key not working

**Check:**
1. Verify key is set: `echo $env:OPENAI_API_KEY`
2. Make sure you set it BEFORE running `mvn spring-boot:run`
3. Restart the application after setting the key
4. Check for typos in the key

### Problem: Build fails

**Try:**
```powershell
# Force update dependencies
mvn clean install -U

# Or skip tests
mvn clean install -DskipTests
```

### Problem: Application won't start

**Check:**
- Java version: `java -version` (should be 11+)
- Port availability
- Error messages in terminal
- Check if another instance is running

---

## 🎉 You're Done!

Once all tests pass, your log analyzer is fully functional!

**Next steps:**
- Try with your own log files
- Customize error patterns
- Deploy to a server (optional)
- Integrate with other tools (optional)

**Congratulations! Your log analyzer is ready to use!** 🚀

