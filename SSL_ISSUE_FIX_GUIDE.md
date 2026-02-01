# Fixing SSL Certificate Issue for AI Analysis

## 🔍 Understanding the Problem

**Error Message:**
```
SSLHandshakeException: PKIX path building failed: 
unable to find valid certification path to requested target
```

**What This Means:**
- Java cannot verify OpenAI's SSL certificate
- Usually happens in corporate networks with:
  - Corporate proxy intercepting SSL
  - Custom certificates
  - Firewall restrictions

---

## 🛠️ Solution 1: Add Corporate Certificate to Java Truststore (Recommended for Corporate Networks)

### Step 1: Export Corporate Certificate

**Option A: From Browser**
1. Open browser and go to: https://platform.openai.com
2. Click the **lock icon** in address bar
3. Click **"Certificate"** or **"Connection is secure"**
4. Go to **"Details"** tab
5. Click **"Copy to File"**
6. Choose **"Base-64 encoded X.509 (.CER)"**
7. Save as `corporate-cert.cer`

**Option B: From Corporate Proxy**
- Ask your IT department for the corporate root certificate
- Usually a `.cer` or `.crt` file

### Step 2: Find Java's Truststore Location

```powershell
# Find Java home
echo $env:JAVA_HOME

# Or check where Java is installed
where.exe java
```

**Typical locations:**
- `C:\Program Files\Java\jdk-17\lib\security\cacerts`
- `C:\Program Files\Java\jre-17\lib\security\cacerts`

### Step 3: Add Certificate to Truststore

```powershell
# Navigate to Java security directory
cd "C:\Program Files\Java\jdk-17\lib\security"

# Add certificate (replace paths as needed)
keytool -import -alias corporate-cert -file "C:\path\to\corporate-cert.cer" -keystore cacerts -storepass changeit
```

**Note:** Default password is `changeit` (you may need to change this)

**Verify it was added:**
```powershell
keytool -list -keystore cacerts -storepass changeit | findstr corporate-cert
```

### Step 4: Restart Application

Restart your Spring Boot application for changes to take effect.

---

## 🛠️ Solution 2: Configure Proxy Settings (If Behind Corporate Proxy)

### Step 1: Find Proxy Settings

**In Windows:**
1. Open **Settings** → **Network & Internet** → **Proxy**
2. Note the proxy address and port
3. Or check: `netsh winhttp show proxy`

### Step 2: Set Proxy Environment Variables

```powershell
# Set proxy (replace with your actual proxy)
$env:HTTP_PROXY="http://proxy.company.com:8080"
$env:HTTPS_PROXY="http://proxy.company.com:8080"
$env:NO_PROXY="localhost,127.0.0.1"

# For authenticated proxy
$env:HTTP_PROXY="http://username:password@proxy.company.com:8080"
$env:HTTPS_PROXY="http://username:password@proxy.company.com:8080"
```

### Step 3: Configure in application.properties

Add to `src/main/resources/application.properties`:

```properties
# Proxy configuration
http.proxyHost=proxy.company.com
http.proxyPort=8080
https.proxyHost=proxy.company.com
https.proxyPort=8080

# If proxy requires authentication
http.proxyUser=your-username
http.proxyPassword=your-password
```

### Step 4: Update AIDiagnosisService to Use Proxy

Modify `AIDiagnosisService.java`:

```java
@PostConstruct
public void init() {
    if (apiKey == null || apiKey.trim().isEmpty()) {
        log.warn("OpenAI API key is not configured. AI diagnosis will not be available.");
        return;
    }
    try {
        // Configure proxy if needed
        System.setProperty("http.proxyHost", "proxy.company.com");
        System.setProperty("http.proxyPort", "8080");
        System.setProperty("https.proxyHost", "proxy.company.com");
        System.setProperty("https.proxyPort", "8080");
        
        this.openAiService = new OpenAiService(apiKey, Duration.ofSeconds(30));
        log.info("OpenAI service initialized successfully");
    } catch (Exception e) {
        log.error("Failed to initialize OpenAI service", e);
    }
}
```

---

## 🛠️ Solution 3: Disable SSL Verification (Development Only - NOT Recommended for Production)

⚠️ **WARNING:** This disables SSL certificate verification. Only use for development/testing!

### Option A: Java System Properties

Add to `application.properties`:
```properties
# Disable SSL verification (DEVELOPMENT ONLY)
javax.net.ssl.trustStore=
javax.net.ssl.trustStorePassword=
```

### Option B: Custom SSL Context (More Secure)

Create a new file: `src/main/java/com/ziggo/diagnosis/util/SSLUtil.java`

```java
package com.ziggo.diagnosis.util;

import javax.net.ssl.*;
import java.security.cert.X509Certificate;

public class SSLUtil {
    public static void disableSSLVerification() {
        try {
            // Create a trust manager that does not validate certificate chains
            TrustManager[] trustAllCerts = new TrustManager[] {
                new X509TrustManager() {
                    public X509Certificate[] getAcceptedIssuers() {
                        return null;
                    }
                    public void checkClientTrusted(X509Certificate[] certs, String authType) {
                    }
                    public void checkServerTrusted(X509Certificate[] certs, String authType) {
                    }
                }
            };

            // Install the all-trusting trust manager
            SSLContext sc = SSLContext.getInstance("SSL");
            sc.init(null, trustAllCerts, new java.security.SecureRandom());
            HttpsURLConnection.setDefaultSSLSocketFactory(sc.getSocketFactory());

            // Create all-trusting host name verifier
            HostnameVerifier allHostsValid = (hostname, session) -> true;
            HttpsURLConnection.setDefaultHostnameVerifier(allHostsValid);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
```

Then call it in `AIDiagnosisService.java`:

```java
@PostConstruct
public void init() {
    // ONLY FOR DEVELOPMENT - Remove in production!
    SSLUtil.disableSSLVerification();
    
    if (apiKey == null || apiKey.trim().isEmpty()) {
        log.warn("OpenAI API key is not configured. AI diagnosis will not be available.");
        return;
    }
    try {
        this.openAiService = new OpenAiService(apiKey, Duration.ofSeconds(30));
        log.info("OpenAI service initialized successfully");
    } catch (Exception e) {
        log.error("Failed to initialize OpenAI service", e);
    }
}
```

---

## 🛠️ Solution 4: Use OkHttp with Custom SSL (Recommended for Production)

### Step 1: Add OkHttp Dependency to pom.xml

```xml
<dependency>
    <groupId>com.squareup.okhttp3</groupId>
    <artifactId>okhttp</artifactId>
    <version>4.11.0</version>
</dependency>
```

### Step 2: Create Custom SSL Configuration

Modify `AIDiagnosisService.java` to use OkHttp with custom SSL:

```java
import okhttp3.OkHttpClient;
import okhttp3.logging.HttpLoggingInterceptor;
import com.theokanning.openai.service.OpenAiService;

// In init() method:
OkHttpClient client = new OkHttpClient.Builder()
    .connectTimeout(30, TimeUnit.SECONDS)
    .readTimeout(30, TimeUnit.SECONDS)
    .writeTimeout(30, TimeUnit.SECONDS)
    // Add custom SSL configuration here if needed
    .build();

Retrofit retrofit = new Retrofit.Builder()
    .baseUrl("https://api.openai.com")
    .client(client)
    .build();

this.openAiService = new OpenAiService(apiKey, Duration.ofSeconds(30), client);
```

---

## 🛠️ Solution 5: Contact IT Department

**For Corporate Environments:**

1. **Request Access:**
   - Ask IT to whitelist `api.openai.com`
   - Request corporate root certificate
   - Ask for proxy configuration details

2. **Provide Information:**
   - Application needs to connect to OpenAI API
   - Domain: `api.openai.com`
   - Port: `443` (HTTPS)
   - Purpose: AI-powered log analysis

3. **Alternative:**
   - Use VPN to bypass corporate restrictions
   - Test from personal network (if allowed)

---

## 🛠️ Solution 6: Use Alternative Network (Quick Test)

### Test from Different Network:

1. **Personal Network:**
   - Connect to mobile hotspot
   - Test if AI works (confirms it's network issue)

2. **VPN:**
   - Connect to VPN
   - Test if AI works

3. **Home Network:**
   - Test from home (if working remotely)

---

## 📋 Step-by-Step: Recommended Approach

### For Corporate Networks:

1. **First, try Solution 1** (Add certificate to truststore)
   - Most common fix for corporate networks
   - Secure and proper solution

2. **If that doesn't work, try Solution 2** (Configure proxy)
   - If behind corporate proxy
   - Need proxy credentials

3. **For quick testing, use Solution 3** (Disable SSL - dev only)
   - Only for development
   - Remove before production

4. **Contact IT** if above don't work
   - May need network/firewall changes
   - May need corporate certificate

---

## 🧪 Testing After Fix

After applying a solution, test with:

```powershell
$body = @{
    logContent = "ERROR: OutOfMemoryError"
    includeAIDiagnosis = $true
} | ConvertTo-Json

Invoke-RestMethod -Uri http://localhost:8080/api/logs/analyze `
  -Method POST `
  -ContentType "application/json" `
  -Body $body | ConvertTo-Json -Depth 10
```

**Success indicators:**
- `"aiDiagnosis"` contains actual AI text (not error message)
- No SSL errors in response
- Response includes detailed AI analysis

---

## 🔍 Troubleshooting

### Problem: Certificate still not trusted

**Solution:**
- Verify certificate was added: `keytool -list -keystore cacerts`
- Check you're using the correct Java version
- Restart application after adding certificate

### Problem: Proxy authentication fails

**Solution:**
- Verify proxy credentials
- Check if proxy requires domain: `domain\username`
- Try without authentication first

### Problem: Still getting SSL errors

**Solution:**
- Check application logs for detailed error
- Verify network connectivity: `ping api.openai.com`
- Try Solution 3 (disable SSL) to confirm it's SSL issue
- Contact IT department

---

## ⚠️ Security Notes

1. **Never disable SSL in production** - Only for development
2. **Keep certificates secure** - Don't commit to Git
3. **Use proper certificates** - Solution 1 is best practice
4. **Document changes** - Note which solution you used

---

## 📝 Quick Reference

### Most Common Fix (Corporate Network):
```powershell
# 1. Get corporate certificate
# 2. Add to truststore
keytool -import -alias corporate-cert -file cert.cer -keystore "C:\Program Files\Java\jdk-17\lib\security\cacerts" -storepass changeit

# 3. Restart application
```

### Quick Test (Development Only):
```java
// Add SSLUtil.java and call in AIDiagnosisService.init()
SSLUtil.disableSSLVerification();
```

### Proxy Configuration:
```properties
# In application.properties
http.proxyHost=proxy.company.com
http.proxyPort=8080
```

---

## ✅ Success Checklist

After applying fix:
- [ ] Application starts without SSL errors
- [ ] AI diagnosis returns actual text (not error)
- [ ] No SSL exceptions in logs
- [ ] Test with `includeAIDiagnosis: true` works
- [ ] Response includes `"aiDiagnosis"` with content

---

**Start with Solution 1 (certificate truststore) - it's the most common fix for corporate networks!** 🚀

