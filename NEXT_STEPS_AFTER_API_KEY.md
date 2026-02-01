# Next Steps After Setting OpenAI API Key

## ✅ Step 1: Verify API Key is Set

Run this command to verify:

```powershell
echo $env:OPENAI_API_KEY
```

**Expected:** Should show your API key (starts with `sk-`)

**If empty:** Set it again:
```powershell
$env:OPENAI_API_KEY="sk-your-actual-key-here"
```

---

## ✅ Step 2: Restart the Application

**Important:** The application needs to be restarted to:
- Pick up the SSL fix we just applied
- Read the API key from environment variable

### If Application is Running:
1. Go to the terminal where application is running
2. Press `Ctrl + C` to stop it
3. Restart with: `mvn spring-boot:run`

### If Application is Not Running:
```powershell
mvn spring-boot:run
```

### What to Look For:
When the application starts, you should see:
```
DISABLING SSL VERIFICATION - This should ONLY be used in development!
SSL verification disabled - connections will not verify certificates
OpenAI service initialized successfully
Started LogDiagnosisApplication
```

**Keep this terminal open** - the application runs here.

---

## ✅ Step 3: Test Health Check (New Terminal)

Open a **NEW PowerShell window** and test:

```powershell
Invoke-RestMethod -Uri http://localhost:8080/api/logs/health -Method GET
```

**Expected:** `Log Diagnosis Tool is running`

---

## ✅ Step 4: Test AI Analysis (The Big Test!)

In the same new terminal, run:

```powershell
$body = @{
    logContent = "2024-01-15 10:30:45 ERROR: OutOfMemoryError`nJava heap space exhausted`n2024-01-15 10:30:46 WARN: Retrying connection"
    includeAIDiagnosis = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

### What to Look For:

**✅ Success Indicators:**
- `"status": "SUCCESS"`
- `"aiDiagnosis"` contains actual AI-generated text (not error message)
- No SSL errors in the response
- Detailed AI analysis about the error

**❌ If Still Failing:**
- Check if API key is set in the terminal where app is running
- Check application logs for errors
- Verify internet connection
- Check OpenAI account has credits

---

## ✅ Step 5: Test with Different Log Content

Try with a different error:

```powershell
$body = @{
    logContent = "2024-01-15 10:30:45 ERROR: NullPointerException`nat com.example.Service.process(Service.java:123)`n2024-01-15 10:30:46 WARN: Database connection timeout"
    includeAIDiagnosis = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

---

## 📋 Complete Command Sequence

### Terminal 1 (Application - Keep Running):
```powershell
# Make sure API key is set
$env:OPENAI_API_KEY="sk-your-actual-key-here"

# Start application
mvn spring-boot:run
```

### Terminal 2 (Testing):
```powershell
# 1. Health check
Invoke-RestMethod -Uri http://localhost:8080/api/logs/health -Method GET

# 2. Test AI analysis
$body = @{
    logContent = "ERROR: OutOfMemoryError`nJava heap space exhausted"
    includeAIDiagnosis = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

---

## 🎯 Expected Success Response

```json
{
  "status": "SUCCESS",
  "message": "Log analysis completed successfully",
  "analysisResult": {
    "errorCount": 1,
    "errorPatterns": ["OutOfMemoryError"],
    "severity": "CRITICAL",
    "aiDiagnosis": "The application is experiencing an OutOfMemoryError, which indicates that the Java Virtual Machine (JVM) has run out of heap space. This typically occurs when:\n\n1. The application is processing too much data at once\n2. Memory leaks are present in the code\n3. The heap size is configured too small for the workload\n\nRoot cause analysis:\n- The error suggests the application needs more memory allocation\n- There may be objects not being garbage collected properly\n\nRecommended actions:\n1. Increase JVM heap size using -Xmx parameter\n2. Review code for memory leaks\n3. Use memory profiling tools",
    "recommendations": [
      "Immediate action required: Critical errors detected...",
      "OutOfMemoryError detected: Consider increasing JVM heap size..."
    ]
  }
}
```

---

## 🐛 Troubleshooting

### Problem: API key not found
**Solution:** Make sure you set it in the same terminal where you run `mvn spring-boot:run`

### Problem: Still getting SSL errors
**Solution:** 
- Verify SSL fix is applied (check logs for "SSL verification disabled")
- Make sure you rebuilt after uncommenting the SSL line
- Restart the application

### Problem: AI diagnosis still unavailable
**Solution:**
- Check OpenAI account has credits
- Verify internet connection
- Check application logs for detailed errors
- Test API key works: Try calling OpenAI API directly

### Problem: Application won't start
**Solution:**
- Check Java version
- Check port 8080 is available
- Review error messages in terminal

---

## ✅ Success Checklist

After completing all steps:
- [ ] API key is set and verified
- [ ] Application restarted with SSL fix
- [ ] Health check works
- [ ] AI analysis returns actual diagnosis (not error)
- [ ] No SSL errors in response
- [ ] AI provides meaningful analysis

---

**You're all set! Follow these steps and your AI analysis should work!** 🚀

