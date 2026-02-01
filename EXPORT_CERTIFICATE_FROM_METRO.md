# Export Certificate from Metro Website

## ✅ Yes, You Can Use That Website!

The website you provided:
```
https://metro/contentview/DOS/280880150#TEFPeruUSMtoONIMigration-LinktoReferencedocumentsfromOtherAccountsandProduct
```

This is perfect because:
- ✅ It's an HTTPS site (has SSL certificate)
- ✅ It's from your corporate network
- ✅ It will have the corporate root certificate

---

## 📋 Step-by-Step: Export Certificate from Metro Website

### **Using Chrome/Edge:**

1. **Open Chrome or Edge browser**

2. **Navigate to the Metro website:**
   ```
   https://metro/contentview/DOS/280880150#TEFPeruUSMtoONIMigration-LinktoReferencedocumentsfromOtherAccountsandProduct
   ```

3. **Wait for the page to load**

4. **Click the lock icon** 🔒 in the address bar (left side, before the URL)

5. **Click "Connection is secure"** or **"Certificate"**

6. **Certificate window opens** - You'll see certificate details

7. **Go to "Details" tab**

8. **Look at the certificate hierarchy:**
   - You'll see a tree structure showing certificate chain
   - Example:
     ```
     └─ Metro Site Certificate
        └─ Intermediate CA
           └─ Company Root CA  ← This is what you need!
     ```

9. **Select the ROOT certificate:**
   - Click on the topmost certificate in the hierarchy
   - It's usually named something like:
     - "Company Root CA"
     - "Corporate Root Certificate Authority"
     - "Your Company Root CA"
     - Or similar

10. **Click "Copy to File..." button**

11. **Certificate Export Wizard:**
    - Click **"Next"**
    - Select **"Base-64 encoded X.509 (.CER)"**
    - Click **"Next"**
    - **Browse** to save location
      - Create folder: `C:\certificates\` (if it doesn't exist)
    - **File name:** `corporate-cert.cer`
    - Click **"Save"**
    - Click **"Next"**
    - Click **"Finish"**

12. **Success message:** "The export was successful"

13. **Verify file exists:**
    ```powershell
    Test-Path "C:\certificates\corporate-cert.cer"
    ```
    Should return `True`

---

## 📋 Alternative: Export All Certificates in Chain

If you're not sure which one is the root, you can export multiple:

1. **Follow steps 1-7 above**

2. **In the certificate hierarchy, export each certificate:**
   - Export the **ROOT certificate** (topmost)
   - Export any **Intermediate certificates** (middle ones)
   - You can skip the **site certificate** (bottom one)

3. **Save them as:**
   - `corporate-root.cer` (root certificate)
   - `corporate-intermediate.cer` (if needed)

4. **Import all of them** (start with root, then intermediate if needed)

---

## 🔍 How to Identify the Root Certificate

**Root Certificate Characteristics:**
- ✅ Usually at the **top** of the certificate hierarchy
- ✅ **Issuer** and **Subject** are the **same** (self-signed)
- ✅ Name often contains: "Root", "CA", "Certificate Authority"
- ✅ Valid for a **long time** (10+ years typically)
- ✅ **Trusted** by your organization

**Example:**
```
Issuer: CN=Company Root CA, OU=IT Department, O=Your Company
Subject: CN=Company Root CA, OU=IT Department, O=Your Company
```

---

## 📝 After Exporting: Import to Java

Once you have the certificate file:

1. **Open PowerShell as Administrator**

2. **Navigate to Java security:**
   ```powershell
   cd "C:\Program Files\Java\jdk-17\lib\security"
   ```

3. **Import certificate:**
   ```powershell
   keytool -import -alias corporate-cert `
     -file "C:\certificates\corporate-cert.cer" `
     -keystore cacerts `
     -storepass changeit
   ```

4. **When asked "Trust this certificate? [no]:"** type `yes`

5. **Verify:**
   ```powershell
   keytool -list -keystore cacerts -storepass changeit | Select-String "corporate-cert"
   ```

6. **Restart your application**

---

## ✅ Quick Checklist

- [ ] Navigate to Metro website
- [ ] Click lock icon
- [ ] Open certificate details
- [ ] Go to Details tab
- [ ] Select ROOT certificate
- [ ] Export as .CER file
- [ ] Save to C:\certificates\corporate-cert.cer
- [ ] Verify file exists
- [ ] Import to Java truststore
- [ ] Restart application
- [ ] Test AI analysis

---

## 🎯 Why This Website is Good

1. **Internal corporate site** - Uses your company's SSL certificate
2. **Accessible** - You can already access it
3. **Reliable** - It's your own infrastructure
4. **Correct certificate** - Will have the corporate root CA

---

**Use this Metro website to export your corporate certificate - it's perfect for this purpose!** 🚀

