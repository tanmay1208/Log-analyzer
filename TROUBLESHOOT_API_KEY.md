# Troubleshooting API Key Issues

## 🔍 Possible Reasons Application Not Fetching API Key Correctly

Even if your API key value is correct, there are several reasons why the application might not be reading it:

---

## **Issue 1: API Key Not Set in Application's Terminal**

**Most Common Problem!**

The application reads the environment variable from the **terminal where it's running**.

### **Check:**
1. **Find the terminal where `mvn spring-boot:run` is executing**
2. **In that SAME terminal, check:**
   ```powershell
   echo $env:OPENAI_API_KEY
   ```

### **Fix:**
If it's empty or wrong:
```powershell
# In the SAME terminal where app is running
$env:OPENAI_API_KEY="sk-your-actual-key-here"

# Then restart the application
mvn spring-boot:run
```

---

## **Issue 2: Application Started Before Setting Key**

If you set the key AFTER starting the application, it won't pick it up.

### **Fix:**
1. **Stop the application** (Ctrl+C)
2. **Set the key:**
   ```powershell
   $env:OPENAI_API_KEY="sk-your-actual-key-here"
   ```
3. **Then start the application:**
   ```powershell
   mvn spring-boot:run
   ```

**Order matters:** Set key → Then start app

---

## **Issue 3: Environment Variable Name Mismatch**

The application looks for: `OPENAI_API_KEY`

### **Check:**
```powershell
# Check if it's set with correct name
Get-ChildItem Env: | Where-Object { $_.Name -like "*OPENAI*" }
```

Should show: `OPENAI_API_KEY`

### **Common Mistakes:**
- ❌ `OPENAI_API_KEY_` (extra underscore)
- ❌ `OPENAIKEY` (missing underscores)
- ❌ `OPEN_AI_API_KEY` (wrong format)
- ✅ `OPENAI_API_KEY` (correct)

---

## **Issue 4: Extra Spaces or Characters**

The key might have hidden spaces or characters.

### **Check:**
```powershell
$key = $env:OPENAI_API_KEY
Write-Host "Length: $($key.Length)"
Write-Host "Starts with: $($key.Substring(0, 3))"
Write-Host "Ends with: $($key.Substring($key.Length-3))"
```

### **Fix:**
```powershell
# Remove any spaces
$env:OPENAI_API_KEY = $env:OPENAI_API_KEY.Trim()

# Or set it fresh
$env:OPENAI_API_KEY="sk-your-actual-key-here"
```

---

## **Issue 5: Application.properties Override**

Check if `application.properties` has a hardcoded value overriding the environment variable.

### **Check:**
```powershell
Get-Content src/main/resources/application.properties | Select-String "openai"
```

Should show:
```properties
openai.api.key=${OPENAI_API_KEY:}
```

If it shows:
```properties
openai.api.key=sk-something-here
```

That's overriding the environment variable!

### **Fix:**
Make sure `application.properties` has:
```properties
openai.api.key=${OPENAI_API_KEY:}
```

NOT:
```properties
openai.api.key=sk-hardcoded-key
```

---

## **Issue 6: Spring Boot Not Reading Environment Variable**

Spring Boot should read environment variables, but sometimes it doesn't.

### **Check Application Logs:**

When the application starts, look for:
```
OpenAI API key is not configured. AI diagnosis will not be available.
```

OR

```
OpenAI service initialized successfully
```

### **Debug:**
Add temporary logging to see what value is being read:

In `AIDiagnosisService.java`, the `init()` method should log if key is missing.

---

## **Issue 7: Multiple Java Processes**

If you have multiple Java processes, the wrong one might be running.

### **Check:**
```powershell
Get-Process java | Select-Object Id, ProcessName, StartTime
```

### **Fix:**
Kill all Java processes and restart:
```powershell
Stop-Process -Name java -Force
mvn spring-boot:run
```

---

## **Issue 8: API Key Set in Different User Context**

If you set it as one user but run app as another.

### **Check:**
```powershell
# Check current user
whoami

# Check if key is set for current user
echo $env:OPENAI_API_KEY
```

---

## 🔧 Complete Diagnostic Script

Run this to check everything:

```powershell
Write-Host "=== API Key Diagnostic ===" -ForegroundColor Cyan

# Check 1: Is key set?
Write-Host "`n1. Environment Variable Check:" -ForegroundColor Yellow
$key = $env:OPENAI_API_KEY
if ($key) {
    Write-Host "   ✅ OPENAI_API_KEY is set" -ForegroundColor Green
    Write-Host "   Length: $($key.Length) characters" -ForegroundColor White
    Write-Host "   Starts with: $($key.Substring(0, [Math]::Min(10, $key.Length)))" -ForegroundColor White
    if ($key -notmatch "^sk-") {
        Write-Host "   ⚠️ Warning: Key doesn't start with 'sk-'" -ForegroundColor Yellow
    }
    if ($key -match "\s") {
        Write-Host "   ⚠️ Warning: Key contains spaces" -ForegroundColor Yellow
    }
} else {
    Write-Host "   ❌ OPENAI_API_KEY is NOT set" -ForegroundColor Red
    Write-Host "   Set it with: `$env:OPENAI_API_KEY='sk-your-key'" -ForegroundColor Yellow
}

# Check 2: Application properties
Write-Host "`n2. Application Properties Check:" -ForegroundColor Yellow
$props = Get-Content src/main/resources/application.properties -ErrorAction SilentlyContinue
if ($props) {
    $keyLine = $props | Select-String "openai.api.key"
    if ($keyLine) {
        Write-Host "   Found: $keyLine" -ForegroundColor White
        if ($keyLine -match "openai.api.key=\$\{OPENAI_API_KEY") {
            Write-Host "   ✅ Correctly configured to use environment variable" -ForegroundColor Green
        } elseif ($keyLine -match "openai.api.key=sk-") {
            Write-Host "   ⚠️ Warning: Hardcoded key in properties file!" -ForegroundColor Yellow
            Write-Host "   This will override environment variable" -ForegroundColor Yellow
        }
    }
} else {
    Write-Host "   ⚠️ Cannot read application.properties" -ForegroundColor Yellow
}

# Check 3: Application running?
Write-Host "`n3. Application Status:" -ForegroundColor Yellow
try {
    $health = Invoke-RestMethod -Uri http://localhost:8080/api/logs/health -Method GET -TimeoutSec 3
    Write-Host "   ✅ Application is running" -ForegroundColor Green
} catch {
    Write-Host "   ❌ Application is not running" -ForegroundColor Red
    Write-Host "   Start it with: mvn spring-boot:run" -ForegroundColor Yellow
}

# Check 4: Test API key with actual request
Write-Host "`n4. Testing API Key with Request:" -ForegroundColor Yellow
if ($key) {
    try {
        $body = @{logContent="ERROR: Test"; includeAIDiagnosis=$true} | ConvertTo-Json
        $response = Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze -Method POST -ContentType "application/json" -Body $body -TimeoutSec 30
        if ($response.analysisResult.aiDiagnosis -like "*API key*" -or $response.analysisResult.aiDiagnosis -like "*Incorrect*") {
            Write-Host "   ❌ API Key Error Detected" -ForegroundColor Red
            Write-Host "   Error: $($response.analysisResult.aiDiagnosis)" -ForegroundColor Yellow
        } elseif ($response.analysisResult.aiDiagnosis -and $response.analysisResult.aiDiagnosis.Length -gt 50) {
            Write-Host "   ✅ API Key is working!" -ForegroundColor Green
        }
    } catch {
        Write-Host "   ⚠️ Could not test (application might not be running)" -ForegroundColor Yellow
    }
}

Write-Host "`n=== Diagnostic Complete ===" -ForegroundColor Cyan
```

---

## ✅ Quick Fix Checklist

1. **✅ Key is set in the SAME terminal where app runs**
2. **✅ Key is set BEFORE starting the application**
3. **✅ Key has no extra spaces** (use `.Trim()` if needed)
4. **✅ Key starts with `sk-`**
5. **✅ Application.properties uses `${OPENAI_API_KEY:}` not hardcoded value**
6. **✅ Application was restarted after setting key**
7. **✅ No typos in environment variable name: `OPENAI_API_KEY`**

---

## 🎯 Most Likely Issues (In Order)

1. **Key not set in the terminal where app is running** (90% of cases)
2. **Application started before setting the key** (5% of cases)
3. **Hardcoded key in application.properties** (3% of cases)
4. **Extra spaces in key** (2% of cases)

---

## 🔧 Recommended Fix Sequence

```powershell
# 1. Stop application (Ctrl+C)

# 2. Set key in the SAME terminal
$env:OPENAI_API_KEY="sk-your-actual-key-here"

# 3. Verify (should show your key)
echo $env:OPENAI_API_KEY

# 4. Check for spaces (should be false)
$env:OPENAI_API_KEY -match "\s"

# 5. Start application
mvn spring-boot:run

# 6. Check application logs for:
#    "OpenAI service initialized successfully"
#    NOT "OpenAI API key is not configured"
```

---

**Run the diagnostic script above to identify the exact issue!** 🔍

