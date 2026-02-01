# Fix API Key Error

## 🎉 Good News: SSL Issue is FIXED!

The error changed from SSL to API key, which means:
- ✅ Certificate import worked!
- ✅ Connection to OpenAI is successful!
- ❌ API key needs to be fixed

---

## 🔧 Step-by-Step Fix

### **Step 1: Check Current API Key**

```powershell
echo $env:OPENAI_API_KEY
```

**If empty or shows wrong key:** You need to set it.

---

### **Step 2: Get Your Correct API Key**

1. **Go to:** https://platform.openai.com/api-keys
2. **Check your API keys:**
   - Make sure the key is active
   - Copy the full key (starts with `sk-`)
3. **If you don't have one or it's invalid:**
   - Create a new API key
   - Copy it immediately (you won't see it again)

---

### **Step 3: Set the API Key**

**In the terminal where your application is running:**

1. **Stop the application** (if running): Press `Ctrl+C`

2. **Set the API key:**
   ```powershell
   $env:OPENAI_API_KEY="sk-your-actual-key-here"
   ```
   
   **Replace `sk-your-actual-key-here` with your actual key!**

3. **Verify it's set:**
   ```powershell
   echo $env:OPENAI_API_KEY
   ```
   
   Should show your key (starts with `sk-`)

4. **Restart the application:**
   ```powershell
   mvn spring-boot:run
   ```

---

### **Step 4: Test Again**

After restarting, test AI analysis:

```powershell
$body = @{
    logContent = "ERROR: OutOfMemoryError`nJava heap space exhausted"
    includeAIDiagnosis = $true
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST -ContentType "application/json" -Body $body

if ($response.analysisResult.aiDiagnosis -notlike "*unavailable*" -and 
    $response.analysisResult.aiDiagnosis -notlike "*SSL*" -and
    $response.analysisResult.aiDiagnosis -notlike "*API key*" -and
    $response.analysisResult.aiDiagnosis.Length -gt 50) {
    Write-Host "✅✅✅ SUCCESS! AI is working!" -ForegroundColor Green
    Write-Host $response.analysisResult.aiDiagnosis
} else {
    Write-Host "❌ Still not working" -ForegroundColor Red
    Write-Host $response.analysisResult.aiDiagnosis
}
```

---

## 🐛 Common API Key Issues

### **Issue 1: API Key Not Set**

**Error:** "OpenAI API key is not configured"

**Fix:**
```powershell
$env:OPENAI_API_KEY="sk-your-actual-key-here"
```

---

### **Issue 2: Incorrect API Key**

**Error:** "Incorrect API key provided"

**Fixes:**
1. **Verify the key is correct:**
   - Go to https://platform.openai.com/api-keys
   - Check if key is active
   - Copy the full key (make sure no spaces)

2. **Check for typos:**
   - Make sure key starts with `sk-`
   - No extra spaces before/after
   - Full key copied (very long string)

3. **Create new key if needed:**
   - Old key might be revoked
   - Create a new one
   - Copy it immediately

---

### **Issue 3: API Key Set in Wrong Terminal**

**Problem:** Key is set in one terminal, but app runs in another

**Fix:**
- Set the key in the **same terminal** where you run `mvn spring-boot:run`
- Or set it permanently (see below)

---

### **Issue 4: API Key Expired or Revoked**

**Error:** "Incorrect API key provided" even with correct key

**Fix:**
1. Go to https://platform.openai.com/api-keys
2. Check if key is still active
3. Create a new key if old one was revoked
4. Update the key in your terminal

---

## 📝 Complete Fix Sequence

```powershell
# Step 1: Stop application (Ctrl+C if running)

# Step 2: Set correct API key
$env:OPENAI_API_KEY="sk-your-actual-key-here"

# Step 3: Verify
echo $env:OPENAI_API_KEY

# Step 4: Restart application
mvn spring-boot:run

# Step 5: Test (in new terminal)
$body = @{logContent="ERROR: Test"; includeAIDiagnosis=$true} | ConvertTo-Json
$r = Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze -Method POST -ContentType "application/json" -Body $body
if($r.analysisResult.aiDiagnosis -notlike "*API key*" -and $r.analysisResult.aiDiagnosis -notlike "*unavailable*"){"✅ Working!"}else{"❌ Check API key"}
```

---

## ✅ Set API Key Permanently (Optional)

If you want to avoid setting it every time:

1. **Press `Win + R`**
2. **Type:** `sysdm.cpl`
3. **Click "Environment Variables"**
4. **Under "User variables", click "New"**
5. **Variable name:** `OPENAI_API_KEY`
6. **Variable value:** `sk-your-actual-key-here`
7. **Click OK**
8. **Restart terminal** for changes to take effect

---

## 🎯 Quick Checklist

- [ ] API key obtained from https://platform.openai.com/api-keys
- [ ] Key starts with `sk-`
- [ ] Key is set in terminal: `$env:OPENAI_API_KEY="sk-..."`
- [ ] Key verified: `echo $env:OPENAI_API_KEY` shows the key
- [ ] Application restarted after setting key
- [ ] Test shows AI working (not API key error)

---

## 🎉 Success Indicators

**When API key is correct:**
- ✅ No "Incorrect API key" error
- ✅ No "API key not configured" error
- ✅ AI diagnosis contains actual AI-generated text
- ✅ Response includes detailed analysis from OpenAI

---

**Fix the API key and you're all set! SSL is already working!** 🚀

