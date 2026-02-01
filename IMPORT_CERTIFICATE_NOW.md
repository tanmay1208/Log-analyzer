# Import Certificate - Ready to Execute

## ✅ Certificate Found!

**Certificate File:**
- Location: `C:\Users\tanmaykh\Downloads\Amdocs RSA Root CA.crt`
- Name: Amdocs RSA Root CA.crt

**Java Location:**
- JAVA_HOME: `C:\Program Files\Java\jdk-17`
- Truststore: `C:\Program Files\Java\jdk-17\lib\security\cacerts`

---

## 📋 Import Steps

### **Step 1: Open PowerShell as Administrator**

1. **Press `Win + X`**
2. **Select "Windows PowerShell (Admin)"** or **"Terminal (Admin)"**
3. **Click "Yes"** when prompted

**OR:**

1. **Right-click on PowerShell**
2. **Select "Run as Administrator"**

---

### **Step 2: Navigate to Java Security Directory**

```powershell
cd "C:\Program Files\Java\jdk-17\lib\security"
```

---

### **Step 3: Import the Certificate**

```powershell
keytool -import -alias amdocs-root-ca `
  -file "C:\Users\tanmaykh\Downloads\Amdocs RSA Root CA.crt" `
  -keystore cacerts `
  -storepass changeit
```

**What this does:**
- Imports the certificate with alias "amdocs-root-ca"
- From your Downloads folder
- Into Java's truststore (cacerts)
- Using default password "changeit"

**When prompted:**
```
Trust this certificate? [no]:
```

**Type:** `yes` and press Enter

**Expected output:**
```
Certificate was added to keystore
```

---

### **Step 4: Verify Certificate Was Added**

```powershell
keytool -list -keystore cacerts -storepass changeit | Select-String "amdocs"
```

**Expected output:**
```
amdocs-root-ca, Jan 16, 2026, trustedCertEntry,
Certificate fingerprint (SHA-256): ...
```

---

### **Step 5: Restart Your Application**

1. **Stop the application** (if running): Press `Ctrl+C`

2. **Restart:**
   ```powershell
   # Navigate to your project
   cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool
   
   # Set API key (if not already set)
   $env:OPENAI_API_KEY="sk-your-actual-key-here"
   
   # Restart application
   mvn spring-boot:run
   ```

---

### **Step 6: Test AI Analysis**

After the application starts, test in a new PowerShell window:

```powershell
$body = @{
    logContent = "ERROR: OutOfMemoryError`nJava heap space exhausted"
    includeAIDiagnosis = $true
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST -ContentType "application/json" -Body $body

if ($response.analysisResult.aiDiagnosis -notlike "*unavailable*" -and 
    $response.analysisResult.aiDiagnosis -notlike "*SSL*") {
    Write-Host "✅ SUCCESS! AI is working!" -ForegroundColor Green
    Write-Host $response.analysisResult.aiDiagnosis
} else {
    Write-Host "❌ Still not working" -ForegroundColor Red
    Write-Host $response.analysisResult.aiDiagnosis
}
```

---

## 📝 Complete Command Sequence (Copy-Paste)

**Run these commands in order (as Administrator):**

```powershell
# Step 1: Navigate to Java security
cd "C:\Program Files\Java\jdk-17\lib\security"

# Step 2: Import certificate
keytool -import -alias amdocs-root-ca `
  -file "C:\Users\tanmaykh\Downloads\Amdocs RSA Root CA.crt" `
  -keystore cacerts `
  -storepass changeit

# When asked "Trust this certificate? [no]:" type: yes

# Step 3: Verify
keytool -list -keystore cacerts -storepass changeit | Select-String "amdocs"

# Step 4: Restart application (in project directory)
cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool
$env:OPENAI_API_KEY="sk-your-actual-key-here"
mvn spring-boot:run
```

---

## ✅ Success Checklist

- [ ] Certificate file found ✅
- [ ] PowerShell opened as Administrator
- [ ] Navigated to Java security directory
- [ ] Certificate imported successfully
- [ ] Certificate verified in truststore
- [ ] Application restarted
- [ ] AI analysis tested
- [ ] AI diagnosis returns actual text (not SSL error)

---

## 🐛 Troubleshooting

### **Problem: "Access Denied"**

**Solution:** Make sure PowerShell is run as Administrator

### **Problem: "Certificate file not found"**

**Solution:** 
- Check the file path is correct
- File name has spaces, so make sure it's in quotes: `"Amdocs RSA Root CA.crt"`

### **Problem: "Certificate already exists"**

**Solution:**
```powershell
# Delete existing first
keytool -delete -alias amdocs-root-ca -keystore cacerts -storepass changeit

# Then import again
keytool -import -alias amdocs-root-ca `
  -file "C:\Users\tanmaykh\Downloads\Amdocs RSA Root CA.crt" `
  -keystore cacerts `
  -storepass changeit
```

---

**You're ready to import! Follow the steps above.** 🚀

