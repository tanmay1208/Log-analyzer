# How to Get and Import SSL Certificate

## 📋 Part 1: Getting the Certificate

---

## **Method 1: Get from IT Department (Easiest)**

### Steps:
1. **Contact your IT department**
2. **Ask for:** "Corporate root certificate file for Java applications"
3. **Specify:** You need it in `.cer` or `.crt` format
4. **They should provide:** A certificate file (usually `corporate-root.cer` or similar)
5. **Save it** to a location like: `C:\certificates\corporate-cert.cer`

**Advantages:**
- ✅ Most reliable
- ✅ Usually the correct certificate
- ✅ No guesswork

---

## **Method 2: Export from Browser (If IT can't provide)**

### **Using Chrome/Edge:**

1. **Open Chrome or Edge browser**
2. **Navigate to:** https://platform.openai.com
   - (Or any HTTPS site that works in your corporate network)
3. **Click the lock icon** 🔒 in the address bar (left side)
4. **Click "Connection is secure"** or **"Certificate"**
5. **Certificate window opens** - Go to **"Details" tab**
6. **Look for the certificate hierarchy:**
   - You'll see a tree structure
   - Find the **ROOT certificate** (usually at the top)
   - It might be named like "Company Root CA" or "Corporate CA"
7. **Select the ROOT certificate** (click on it)
8. **Click "Copy to File..."** button
9. **Certificate Export Wizard opens:**
   - Click **"Next"**
   - Select **"Base-64 encoded X.509 (.CER)"**
   - Click **"Next"**
   - **Browse** to save location (e.g., `C:\certificates\`)
   - **File name:** `corporate-cert.cer`
   - Click **"Save"**
   - Click **"Next"**
   - Click **"Finish"**
10. **You should see:** "The export was successful"

### **Using Firefox:**

1. **Open Firefox**
2. **Navigate to:** https://platform.openai.com
3. **Click the lock icon** 🔒 in address bar
4. **Click "Connection secure"** → **"More information"**
5. **Click "View Certificate"**
6. **Go to "Details" tab**
7. **Select the ROOT certificate** from the hierarchy
8. **Click "Export..."**
9. **Save as:** `corporate-cert.cer` (choose "X.509 Certificate (DER)" or "X.509 Certificate (PEM)")
10. **Save to:** `C:\certificates\`

---

## **Method 3: Export Using PowerShell (Advanced)**

```powershell
# Connect to the site and get certificate
$request = [System.Net.ServicePointManager]::ServerCertificateValidationCallback = {$true}
$webRequest = [System.Net.WebRequest]::Create("https://platform.openai.com")
$webRequest.GetResponse() | Out-Null
$cert = $webRequest.ServicePoint.Certificate

# Export certificate
$bytes = $cert.Export([System.Security.Cryptography.X509Certificates.X509ContentType]::Cert)
[System.IO.File]::WriteAllBytes("C:\certificates\corporate-cert.cer", $bytes)

Write-Host "Certificate saved to C:\certificates\corporate-cert.cer"
```

---

## 📋 Part 2: Importing the Certificate

---

## **Step 1: Open PowerShell as Administrator**

1. **Press `Win + X`**
2. **Select "Windows PowerShell (Admin)"** or **"Terminal (Admin)"**
3. **Click "Yes"** when prompted by UAC

**OR:**

1. **Right-click on PowerShell icon**
2. **Select "Run as Administrator"**
3. **Click "Yes"**

---

## **Step 2: Find Your Java Installation**

### **Check JAVA_HOME:**

```powershell
echo $env:JAVA_HOME
```

**Expected output:** Something like `C:\Program Files\Java\jdk-17`

### **If JAVA_HOME is not set, find Java manually:**

```powershell
where.exe java
```

This shows where Java is installed.

### **Common Java Locations:**

- `C:\Program Files\Java\jdk-17\lib\security\cacerts`
- `C:\Program Files\Java\jdk-11\lib\security\cacerts`
- `C:\Program Files\Java\jre-17\lib\security\cacerts`

---

## **Step 3: Navigate to Java Security Directory**

```powershell
cd "C:\Program Files\Java\jdk-17\lib\security"
```

**Replace `jdk-17` with your actual Java version.**

**Verify you're in the right place:**
```powershell
ls cacerts
```

Should show the `cacerts` file.

---

## **Step 4: Import the Certificate**

### **Basic Command:**

```powershell
keytool -import -alias corporate-cert `
  -file "C:\certificates\corporate-cert.cer" `
  -keystore cacerts `
  -storepass changeit
```

**Replace:**
- `corporate-cert` = Any name you want (alias for the certificate)
- `C:\certificates\corporate-cert.cer` = Path to YOUR certificate file
- `changeit` = Default password (may be different on your system)

### **What Happens:**

1. **You'll see:** Certificate information displayed
2. **You'll be asked:** `Trust this certificate? [no]:`
3. **Type:** `yes` and press Enter
4. **You'll see:** `Certificate was added to keystore`

**Example Output:**
```
Owner: CN=Company Root CA, OU=IT Department, O=Your Company, C=US
Issuer: CN=Company Root CA, OU=IT Department, O=Your Company, C=US
Serial number: 1234567890abcdef
Valid from: Mon Jan 01 00:00:00 UTC 2024 until: Mon Jan 01 00:00:00 UTC 2034
Certificate fingerprints:
         SHA1: AB:CD:EF:12:34:56:78:90:AB:CD:EF:12:34:56:78:90:AB:CD:EF:12
         SHA256: 12:34:56:78:90:AB:CD:EF:12:34:56:78:90:AB:CD:EF:12:34:56:78:90:AB:CD:EF:12:34:56:78:90:AB:CD:EF
Trust this certificate? [no]: yes
Certificate was added to keystore
```

---

## **Step 5: Verify Certificate Was Added**

```powershell
keytool -list -keystore cacerts -storepass changeit | Select-String "corporate-cert"
```

**Expected output:**
```
corporate-cert, Jan 16, 2026, trustedCertEntry,
Certificate fingerprint (SHA-256): 12:34:56:78:...
```

**Or list all certificates:**
```powershell
keytool -list -keystore cacerts -storepass changeit
```

Look for `corporate-cert` in the list.

---

## **Step 6: Restart Your Application**

1. **Stop the application** (if running): Press `Ctrl+C`
2. **Restart:**
   ```powershell
   # Set API key
   $env:OPENAI_API_KEY="sk-your-actual-key-here"
   
   # Restart
   mvn spring-boot:run
   ```

---

## **Step 7: Test if It Works**

```powershell
$body = @{
    logContent = "ERROR: OutOfMemoryError`nJava heap space exhausted"
    includeAIDiagnosis = $true
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST -ContentType "application/json" -Body $body

if ($response.analysisResult.aiDiagnosis -notlike "*unavailable*" -and 
    $response.analysisResult.aiDiagnosis -notlike "*SSL*") {
    Write-Host "✅ SUCCESS! Certificate import worked!" -ForegroundColor Green
    Write-Host $response.analysisResult.aiDiagnosis
} else {
    Write-Host "❌ Still not working" -ForegroundColor Red
    Write-Host $response.analysisResult.aiDiagnosis
}
```

---

## 🐛 Troubleshooting

### **Problem: "Certificate file not found"**

**Check:**
```powershell
Test-Path "C:\certificates\corporate-cert.cer"
```

**If False:**
- Verify the file path is correct
- Check if file exists in that location
- Use full absolute path

### **Problem: "Access Denied"**

**Solution:**
- Run PowerShell as Administrator
- Right-click PowerShell → "Run as Administrator"

### **Problem: "Keystore was tampered with"**

**Solution:**
- Default password is `changeit`
- If changed, use the correct password
- Or restore from backup if you have one

### **Problem: "Certificate already exists"**

**Solution:**
- Delete existing first:
  ```powershell
  keytool -delete -alias corporate-cert -keystore cacerts -storepass changeit
  ```
- Then import again

### **Problem: Still getting SSL errors**

**Possible causes:**
1. **Wrong certificate** - You might need a different certificate
2. **Certificate chain** - You might need to import multiple certificates
3. **Wrong Java version** - Make sure you added to the Java version your app uses
4. **Need to restart** - Application must be restarted after adding certificate

**Try:**
- Import to JRE instead of JDK
- Contact IT for the correct certificate
- Check if you need intermediate certificates too

---

## 📝 Complete Step-by-Step (Copy-Paste Ready)

### **1. Get Certificate:**
- Contact IT, OR
- Export from browser (lock icon → Certificate → Details → Copy to File)
- Save as: `C:\certificates\corporate-cert.cer`

### **2. Open PowerShell as Administrator**

### **3. Find Java:**
```powershell
echo $env:JAVA_HOME
# Or
where.exe java
```

### **4. Navigate to Security Directory:**
```powershell
cd "C:\Program Files\Java\jdk-17\lib\security"
```

### **5. Import Certificate:**
```powershell
keytool -import -alias corporate-cert `
  -file "C:\certificates\corporate-cert.cer" `
  -keystore cacerts `
  -storepass changeit
```
**When asked "Trust this certificate? [no]:" type `yes`**

### **6. Verify:**
```powershell
keytool -list -keystore cacerts -storepass changeit | Select-String "corporate-cert"
```

### **7. Restart Application:**
```powershell
$env:OPENAI_API_KEY="sk-your-actual-key-here"
mvn spring-boot:run
```

### **8. Test:**
```powershell
$body = @{logContent="ERROR: Test"; includeAIDiagnosis=$true} | ConvertTo-Json
$r = Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze -Method POST -ContentType "application/json" -Body $body
if($r.analysisResult.aiDiagnosis -notlike "*SSL*"){"✅ Working!"}else{"❌ Still blocked"}
```

---

## ✅ Success Indicators

After importing:
- ✅ Certificate appears in truststore list
- ✅ No errors when importing
- ✅ Application starts without SSL warnings
- ✅ AI analysis returns actual text (not SSL error)

---

**Follow these steps to get and import your corporate certificate!** 🚀

