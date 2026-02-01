# Curl Testing Commands - Explained

## 🎯 Command-by-Command Explanation

---

## **Test 1: Health Check (Simplest)**

### **Command:**
```powershell
Invoke-RestMethod -Uri http://localhost:8080/api/logs/health -Method GET
```

### **Breaking It Down:**

- `Invoke-RestMethod` = PowerShell command to send HTTP requests (like curl)
- `-Uri http://localhost:8080/api/logs/health` = The URL to call
  - `http://localhost:8080` = Your application
  - `/api/logs/health` = Health check endpoint
- `-Method GET` = Just retrieve information (no data sent)

### **What It Does:**
- Sends a simple GET request
- Application responds with a text message
- No data needed, just checks if app is running

### **Expected Response:**
```
Log Diagnosis Tool is running
```

### **What This Tests:**
✅ Application is running  
✅ Server is accessible  
✅ Basic connectivity works  

---

## **Test 2: Basic Log Analysis (Without AI)**

### **Command:**
```powershell
$body = @{
    logContent = "2024-01-15 10:30:45 ERROR: Application crashed`nNullPointerException at line 123`n2024-01-15 10:30:46 WARN: Database connection slow"
    includeAIDiagnosis = $false
} | ConvertTo-Json

Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

### **Breaking It Down:**

**Part 1: Creating the Request Body**
```powershell
$body = @{
    logContent = "..."  # The actual log text to analyze
    includeAIDiagnosis = $false  # Don't use AI (faster, no cost)
} | ConvertTo-Json
```

- `$body = @{...}` = Creates a PowerShell hashtable (like a dictionary)
- `logContent` = The log text you want analyzed
  - Contains: ERROR message and NullPointerException
  - `n` = New line (separates log lines)
- `includeAIDiagnosis = $false` = Skip AI diagnosis
- `| ConvertTo-Json` = Converts to JSON format (required by API)

**Part 2: Sending the Request**
```powershell
Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

- `-Uri http://localhost:8080/api/logs/analyze` = Analysis endpoint
- `-Method POST` = Sending data (not just retrieving)
- `-ContentType "application/json"` = Telling server we're sending JSON
- `-Body $body` = The data we created above
- `| ConvertTo-Json -Depth 10` = Formats the response nicely

### **What It Does:**
1. Creates a JSON request with log content
2. Sends it to the analysis endpoint
3. Server parses and analyzes the log
4. Returns JSON with results
5. Displays formatted response

### **Expected Response:**
```json
{
  "status": "SUCCESS",
  "message": "Log analysis completed successfully",
  "timestamp": "2024-01-15T10:30:50",
  "analysisResult": {
    "totalLines": 2,
    "errorCount": 1,
    "warningCount": 1,
    "infoCount": 0,
    "debugCount": 0,
    "errorPatterns": ["NullPointerException"],
    "exceptionTypes": ["NullPointerException"],
    "criticalErrors": [],
    "severity": "MEDIUM",
    "aiDiagnosis": null,
    "recommendations": [
      "NullPointerException detected: Review code for null checks and defensive programming."
    ],
    "analyzedAt": "2024-01-15T10:30:50",
    "summary": "Analyzed 2 log lines. Found 1 error(s). Found 1 warning(s)."
  }
}
```

### **What This Tests:**
✅ Log parsing works  
✅ Error detection works  
✅ Pattern matching works  
✅ Statistics calculation works  
✅ Response formatting works  

---

## **Test 3: Full Analysis with AI (Complete Feature)**

### **Command:**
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

### **Breaking It Down:**

**Key Differences from Test 2:**
- `logContent` = Different error (OutOfMemoryError)
- `includeAIDiagnosis = $true` = **Use AI diagnosis** (this is the key difference!)

### **What It Does:**
1. Same as Test 2 (parsing, detection, etc.)
2. **Plus:** Sends log to OpenAI API
3. **Plus:** Waits for AI response (2-5 seconds)
4. **Plus:** Includes AI diagnosis in response

### **Expected Response:**
```json
{
  "status": "SUCCESS",
  "message": "Log analysis completed successfully",
  "timestamp": "2024-01-15T10:30:50",
  "analysisResult": {
    "totalLines": 3,
    "errorCount": 1,
    "warningCount": 1,
    "errorPatterns": ["OutOfMemoryError"],
    "severity": "MEDIUM",
    "aiDiagnosis": "The application is experiencing an OutOfMemoryError, which indicates that the Java Virtual Machine (JVM) has run out of heap space. This typically occurs when:\n\n1. The application is processing too much data at once\n2. Memory leaks are present in the code\n3. The heap size is configured too small for the workload\n\nRoot cause analysis:\n- The error suggests the application needs more memory allocation\n- There may be objects not being garbage collected properly\n\nRecommended actions:\n1. Increase JVM heap size using -Xmx parameter\n2. Review code for memory leaks\n3. Use memory profiling tools",
    "recommendations": [
      "OutOfMemoryError detected: Consider increasing JVM heap size or investigating memory leaks."
    ],
    "summary": "Analyzed 3 log lines. Found 1 error(s). Found 1 warning(s)."
  }
}
```

### **Key Difference:**
- `"aiDiagnosis"` contains detailed AI explanation (not `null`)

### **What This Tests:**
✅ All basic features work  
✅ OpenAI integration works  
✅ API key is valid  
✅ AI diagnosis is generated  
✅ Complete end-to-end flow works  

**Note:** This test requires:
- API key to be set
- Internet connection
- OpenAI API credits

---

## **Test 4: Testing Error Handling**

### **Command (Empty Log):**
```powershell
$body = @{
    logContent = ""
    includeAIDiagnosis = $false
} | ConvertTo-Json

Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

### **What It Does:**
- Sends empty log content
- Tests if validation works

### **Expected Response:**
```json
{
  "status": "ERROR",
  "message": "Validation failed",
  "error": "logContent: Log content cannot be blank",
  "timestamp": "2024-01-15T10:30:50"
}
```

### **What This Tests:**
✅ Input validation works  
✅ Error messages are clear  
✅ Application doesn't crash on invalid input  

---

## **Test 5: Testing with Multiple Errors**

### **Command:**
```powershell
$body = @{
    logContent = "2024-01-15 10:30:45 ERROR: NullPointerException`n2024-01-15 10:30:46 ERROR: SQLException: Connection failed`n2024-01-15 10:30:47 WARN: Timeout warning`n2024-01-15 10:30:48 INFO: Processing request"
    includeAIDiagnosis = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

### **What It Does:**
- Tests with multiple error types
- Tests with different log levels (ERROR, WARN, INFO)

### **Expected Response:**
```json
{
  "status": "SUCCESS",
  "analysisResult": {
    "totalLines": 4,
    "errorCount": 2,
    "warningCount": 1,
    "infoCount": 1,
    "errorPatterns": ["NullPointerException", "SQLException"],
    "exceptionTypes": ["NullPointerException", "SQLException"],
    "severity": "HIGH",
    ...
  }
}
```

### **What This Tests:**
✅ Multiple error detection  
✅ Different log level counting  
✅ Multiple pattern matching  
✅ Severity calculation (HIGH because 2 errors)  

---

## 📋 Quick Reference - All Commands

### **Test 1: Health Check**
```powershell
Invoke-RestMethod -Uri http://localhost:8080/api/logs/health -Method GET
```

### **Test 2: Basic Analysis (No AI)**
```powershell
$body = @{
    logContent = "2024-01-15 10:30:45 ERROR: Application crashed`nNullPointerException at line 123"
    includeAIDiagnosis = $false
} | ConvertTo-Json

Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

### **Test 3: Full Analysis (With AI)**
```powershell
$body = @{
    logContent = "2024-01-15 10:30:45 ERROR: OutOfMemoryError`nJava heap space exhausted"
    includeAIDiagnosis = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

### **Test 4: Error Handling**
```powershell
$body = @{
    logContent = ""
    includeAIDiagnosis = $false
} | ConvertTo-Json

Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

### **Test 5: Multiple Errors**
```powershell
$body = @{
    logContent = "2024-01-15 ERROR: NullPointerException`n2024-01-15 ERROR: SQLException`n2024-01-15 WARN: Timeout"
    includeAIDiagnosis = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

---

## 🎯 Testing Sequence Recommendation

1. **Start with Test 1** (Health Check) - Verify app is running
2. **Then Test 2** (Basic Analysis) - Test core features
3. **Then Test 3** (With AI) - Test complete functionality
4. **Then Test 4** (Error Handling) - Test validation
5. **Then Test 5** (Multiple Errors) - Test complex scenarios

---

## 💡 Tips

- **Copy-paste commands** one at a time
- **Wait for response** before running next test
- **Check the output** to understand what happened
- **If Test 3 fails**, check API key is set
- **Use `-Depth 10`** to see full JSON response

---

## ✅ What to Look For

**Success Indicators:**
- `"status": "SUCCESS"` in response
- `"errorCount"` matches expected number
- `"errorPatterns"` contains detected errors
- `"aiDiagnosis"` has text (if AI enabled)

**Error Indicators:**
- `"status": "ERROR"` in response
- Error messages explaining what went wrong
- Connection errors (app might not be running)

---

**Ready to test?** Start with Test 1 and work your way through! 🚀

