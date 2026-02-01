# Solution 1: Add Corporate Certificate to Java Truststore

## 📋 Step-by-Step Guide

---

## **Step 1: Get Your Corporate Root Certificate**

### **Option A: Get from IT Department (Recommended)**

1. Contact your IT department
2. Request: "Corporate root certificate file for Java applications"
3. They should provide a `.cer` or `.crt` file
4. Save it to a location like: `C:\certificates\corporate-cert.cer`

### **Option B: Export from Browser**

1. **Open your browser** (Chrome, Edge, Firefox)
2. **Navigate to:** https://platform.openai.com (or any HTTPS site that works)
3. **Click the lock icon** in the address bar
4. **Click "Connection is secure"** or **"Certificate"**
5. **Go to "Details" tab**
6. **Select the root certificate** (usually the top one in the hierarchy)
7. **Click "Copy to File"**
8. **Click "Next"**
9. **Select "Base-64 encoded X.509 (.CER)"**
10. **Click "Next"**
11. **Save as:** `corporate-cert.cer` (save to `C:\certificates\` or your project folder)
12. **Click "Finish"**

**Note:** You might need to export multiple certificates. Start with the root certificate.

---

## **Step 2: Find Java Installation Location**

### **Check Java Home:**

```powershell
echo $env:JAVA_HOME
```

**Expected output:** Something like `C:\Program Files\Java\jdk-17`

### **Or find Java manually:**

```powershell
where.exe java
```

This shows where Java is installed.

### **Typical Locations:**

- `C:\Program Files\Java\jdk-17\lib\security\cacerts`
- `C:\Program Files\Java\jre-17\lib\security\cacerts`
- `C:\Program Files\Java\jdk-11\lib\security\cacerts`

---

## **Step 3: Locate the Truststore File**

The truststore file is called `cacerts` and is located at:

```
[JAVA_HOME]\lib\security\cacerts
```

**Example:**
```
C:\Program Files\Java\jdk-17\lib\security\cacerts
```

**Verify it exists:**
```powershell
Test-Path "C:\Program Files\Java\jdk-17\lib\security\cacerts"
```

Should return `True`.

---

## **Step 4: Add Certificate to Truststore**

### **Open PowerShell as Administrator:**

1. Right-click on PowerShell
2. Select **"Run as Administrator"**
3. Click **"Yes"** when prompted

### **Navigate to Java Security Directory:**

```powershell
cd "C:\Program Files\Java\jdk-17\lib\security"
```

(Replace with your actual Java path)

### **Import the Certificate:**

```powershell
keytool -import -alias corporate-cert `
  -file "C:\certificates\corporate-cert.cer" `
  -keystore cacerts `
  -storepass changeit
```

**Replace:**
- `C:\certificates\corporate-cert.cer` with your actual certificate file path
- `corporate-cert` with any alias name you prefer
- `changeit` is the default password (you may need to change this)

**When prompted:**
```
Trust this certificate? [no]: 
```

Type: `yes` and press Enter

**Expected output:**
```
Certificate was added to keystore
```

---

## **Step 5: Verify Certificate Was Added**

```powershell
keytool -list -keystore cacerts -storepass changeit | Select-String "corporate-cert"
```

Should show your certificate alias.

**Or list all certificates:**
```powershell
keytool -list -keystore cacerts -storepass changeit
```

Look for your `corporate-cert` in the list.

---

## **Step 6: Restart Your Application**

1. **Stop the application** (if running): Press `Ctrl+C` in the terminal
2. **Restart:**
   ```powershell
   # Make sure API key is set
   $env:OPENAI_API_KEY="sk-your-actual-key-here"
   
   # Restart application
   mvn spring-boot:run
   ```

---

## **Step 7: Test AI Analysis**

After restarting, test if AI works:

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

## 🐛 Troubleshooting

### **Problem: "Access Denied" when running keytool**

**Solution:**
- Run PowerShell as Administrator
- Right-click PowerShell → "Run as Administrator"

### **Problem: "Certificate file not found"**

**Solution:**
- Check the file path is correct
- Use full path: `C:\full\path\to\certificate.cer`
- Verify file exists: `Test-Path "C:\path\to\certificate.cer"`

### **Problem: "Keystore was tampered with, or password was incorrect"**

**Solution:**
- Default password is `changeit`
- If changed, use the correct password
- Or reset: You may need to restore the original `cacerts` file

### **Problem: "Certificate already exists"**

**Solution:**
- Delete existing certificate first:
  ```powershell
  keytool -delete -alias corporate-cert -keystore cacerts -storepass changeit
  ```
- Then import again

### **Problem: Still getting SSL errors after adding certificate**

**Solutions:**
1. **Verify correct Java version:**
   - Make sure you added to the same Java version your app uses
   - Check: `java -version` and `echo $env:JAVA_HOME`

2. **Try adding to JRE instead of JDK:**
   ```powershell
   cd "C:\Program Files\Java\jre-17\lib\security"
   keytool -import -alias corporate-cert -file "C:\certificates\corporate-cert.cer" -keystore cacerts -storepass changeit
   ```

3. **Restart application** after adding certificate

4. **Check if you need multiple certificates:**
   - Some corporate networks use certificate chains
   - You may need to add intermediate certificates too

---

## 📝 Complete Command Sequence

**Copy-paste this (replace paths as needed):**

```powershell
# Step 1: Navigate to Java security directory
cd "C:\Program Files\Java\jdk-17\lib\security"

# Step 2: Import certificate (replace path to your certificate file)
keytool -import -alias corporate-cert `
  -file "C:\certificates\corporate-cert.cer" `
  -keystore cacerts `
  -storepass changeit

# When prompted "Trust this certificate? [no]:" type: yes

# Step 3: Verify it was added
keytool -list -keystore cacerts -storepass changeit | Select-String "corporate-cert"

# Step 4: Restart your application
# (In your project directory)
$env:OPENAI_API_KEY="sk-your-actual-key-here"
mvn spring-boot:run
```

---

## ✅ Success Checklist

After completing all steps:
- [ ] Corporate certificate obtained
- [ ] Certificate added to Java truststore
- [ ] Certificate verified in truststore
- [ ] Application restarted
- [ ] AI analysis tested
- [ ] AI diagnosis returns actual text (not SSL error)

---

## 🔒 Security Notes

1. **Backup original cacerts:**
   ```powershell
   Copy-Item "C:\Program Files\Java\jdk-17\lib\security\cacerts" `
     -Destination "C:\Program Files\Java\jdk-17\lib\security\cacerts.backup"
   ```

2. **Default password:** `changeit` is the default. Consider changing it for production.

3. **Certificate validity:** Corporate certificates may expire. You may need to update them periodically.

---

## 📞 Need Help?

If you encounter issues:
1. Verify certificate file format (should be `.cer` or `.crt`)
2. Check Java version matches
3. Ensure PowerShell is run as Administrator
4. Contact IT if you can't get the certificate

---

**Follow these steps carefully, and your AI analysis should work!** 🚀

