# OpenAI API Key Setup - Detailed Explanation

## 🔑 What is an OpenAI API Key?

An **API key** is like a password that allows your application to communicate with OpenAI's servers. It's a unique string that:
- Identifies your account
- Tracks your usage
- Controls access to OpenAI's AI models (like GPT-3.5, GPT-4)

**Format:** Starts with `sk-` followed by a long string of characters
**Example:** `sk-proj-abc123xyz789...` (much longer in reality)

---

## 🎯 Why Do You Need It?

Your log analyzer uses OpenAI's AI to provide intelligent diagnosis of log errors. Without the API key:
- ✅ The application will still work
- ✅ Log parsing and pattern matching will work
- ✅ Error counting and statistics will work
- ❌ **AI diagnosis will NOT work** (you'll get an error message instead)

**Think of it like:** Your car works fine, but the GPS navigation feature needs a subscription.

---

## 📝 Step-by-Step: Getting Your API Key

### Step 1: Create/Login to OpenAI Account

1. Go to: **https://platform.openai.com/**
2. Click **"Sign up"** (if new) or **"Log in"** (if existing)
3. Complete the registration/login process

### Step 2: Navigate to API Keys Section

1. Once logged in, click on your **profile icon** (top right)
2. Select **"API keys"** from the dropdown
   - Or go directly to: **https://platform.openai.com/api-keys**

### Step 3: Create a New Secret Key

1. Click the **"+ Create new secret key"** button
2. Give it a name (optional, e.g., "Log Analyzer Project")
3. Click **"Create secret key"**

### Step 4: Copy the Key

⚠️ **IMPORTANT:** 
- The key will be shown **ONCE** - copy it immediately!
- It looks like: `sk-proj-abc123xyz789def456ghi012jkl345mno678pqr901stu234vwx567`
- If you lose it, you'll need to create a new one
- **Never share it publicly** (don't commit to Git, don't post online)

### Step 5: Add Payment Method (Required)

OpenAI charges per API call (very cheap - typically $0.001-0.01 per analysis):
1. Go to: **https://platform.openai.com/account/billing**
2. Click **"Add payment method"**
3. Add your credit card
4. Set a usage limit if desired (optional, for safety)

**Note:** You get some free credits when you first sign up, but you'll need to add a payment method for continued use.

---

## 💻 Setting the API Key in Windows PowerShell

### Method 1: Temporary (Current Session Only) ⏱️

**Command:**
```powershell
$env:OPENAI_API_KEY="sk-your-actual-key-here"
```

**What this does:**
- Sets an environment variable for the current PowerShell window
- Only lasts until you close the terminal
- Good for testing

**Example:**
```powershell
$env:OPENAI_API_KEY="sk-proj-abc123xyz789def456ghi012jkl345mno678pqr901stu234vwx567"
```

**Verify it's set:**
```powershell
echo $env:OPENAI_API_KEY
```
Should show your key.

**When to use:** Quick testing, temporary setup

---

### Method 2: Permanent (System-Wide) 🔒

This sets it permanently so you don't have to set it every time.

#### Option A: Using Windows GUI (Easiest)

1. **Open System Properties:**
   - Press `Win + R` (Windows key + R)
   - Type: `sysdm.cpl`
   - Press Enter

2. **Go to Environment Variables:**
   - Click the **"Environment Variables..."** button
   - (Usually at the bottom of the "Advanced" tab)

3. **Add User Variable:**
   - Under **"User variables"** section, click **"New..."**
   - **Variable name:** `OPENAI_API_KEY`
   - **Variable value:** `sk-your-actual-key-here` (paste your key)
   - Click **"OK"**

4. **Apply Changes:**
   - Click **"OK"** on all open dialogs

5. **Restart Terminal:**
   - Close your current PowerShell/terminal
   - Open a new one for changes to take effect

6. **Verify:**
   ```powershell
   echo $env:OPENAI_API_KEY
   ```

#### Option B: Using PowerShell (Advanced)

```powershell
# Set permanently for current user
[System.Environment]::SetEnvironmentVariable('OPENAI_API_KEY', 'sk-your-actual-key-here', 'User')

# Restart terminal, then verify
echo $env:OPENAI_API_KEY
```

**When to use:** Production setup, when you want it to persist

---

### Method 3: In application.properties (Less Secure) ⚠️

**Only use if environment variable doesn't work!**

1. Open: `src/main/resources/application.properties`
2. Find the line: `openai.api.key=${OPENAI_API_KEY:}`
3. Replace with: `openai.api.key=sk-your-actual-key-here`

**⚠️ WARNING:**
- This stores the key in a file
- If you commit to Git, your key will be exposed
- Make sure `.gitignore` excludes this file (it should already)

**When to use:** Last resort, local development only

---

## 🧪 Testing if the Key Works

### Test 1: Verify Environment Variable

```powershell
echo $env:OPENAI_API_KEY
```

**Expected:** Shows your API key (starts with `sk-`)

**If empty:** The key is not set - use one of the methods above

### Test 2: Test with Your Application

1. **Start your application:**
   ```powershell
   mvn spring-boot:run
   ```

2. **In another terminal, test with AI:**
   ```powershell
   curl -X POST http://localhost:8080/api/logs/analyze `
     -H "Content-Type: application/json" `
     -d '{\"logContent\": \"ERROR: Test error\", \"includeAIDiagnosis\": true}'
   ```

3. **Check the response:**
   - ✅ If you see `"aiDiagnosis": "..."` with actual text → **Key works!**
   - ❌ If you see `"aiDiagnosis": "AI diagnosis unavailable..."` → Key not set or invalid

---

## 🔍 Understanding the Command Breakdown

Let's break down the command:

```powershell
$env:OPENAI_API_KEY="sk-your-key-here"
```

- `$env:` - PowerShell prefix for environment variables
- `OPENAI_API_KEY` - The variable name (must match exactly)
- `=` - Assignment operator
- `"sk-your-key-here"` - Your actual API key (in quotes)

**Why quotes?** Because the key contains special characters and spaces would break it.

---

## 🛡️ Security Best Practices

### ✅ DO:
- Store key as environment variable (Method 1 or 2)
- Use temporary variable for testing
- Add to `.gitignore` if storing in files
- Rotate keys periodically
- Use different keys for different projects

### ❌ DON'T:
- Commit API keys to Git
- Share keys in chat/email
- Post keys online or in screenshots
- Use production keys for testing
- Store keys in code files

---

## 🐛 Troubleshooting

### Problem: "Key not found" error

**Symptoms:**
- Application says: "OpenAI service is not initialized"
- AI diagnosis returns: "AI diagnosis unavailable"

**Solutions:**
1. Verify key is set: `echo $env:OPENAI_API_KEY`
2. Restart terminal after setting environment variable
3. Check for typos in the key
4. Make sure key starts with `sk-`

### Problem: "Invalid API key" error

**Symptoms:**
- OpenAI API returns authentication error
- Application logs show 401 Unauthorized

**Solutions:**
1. Verify key is correct (copy-paste again)
2. Check if key was revoked (create new one)
3. Ensure no extra spaces before/after key
4. Check OpenAI account has credits

### Problem: "Insufficient credits" error

**Symptoms:**
- API calls fail with billing error

**Solutions:**
1. Add payment method to OpenAI account
2. Check billing limits
3. Verify account has available credits

---

## 📊 How Your Application Uses the Key

Here's what happens behind the scenes:

```
1. Application starts
   ↓
2. AIDiagnosisService.java reads: ${OPENAI_API_KEY}
   ↓
3. Looks for environment variable: OPENAI_API_KEY
   ↓
4. If found → Connects to OpenAI API
   If not found → Logs warning, AI feature disabled
   ↓
5. When user requests AI diagnosis:
   - Takes log content
   - Sends to OpenAI with your API key
   - Gets AI response
   - Returns to user
```

**File that uses it:** `src/main/java/com/ziggo/diagnosis/service/AIDiagnosisService.java`

---

## 💡 Quick Reference

### Set for Current Session:
```powershell
$env:OPENAI_API_KEY="sk-your-key-here"
```

### Verify it's Set:
```powershell
echo $env:OPENAI_API_KEY
```

### Test if Working:
```powershell
# Start app, then in another terminal:
curl -X POST http://localhost:8080/api/logs/analyze `
  -H "Content-Type: application/json" `
  -d '{\"logContent\": \"ERROR: Test\", \"includeAIDiagnosis\": true}'
```

---

## ✅ Checklist

- [ ] Created OpenAI account
- [ ] Generated API key
- [ ] Copied key (saved somewhere safe)
- [ ] Added payment method (if needed)
- [ ] Set environment variable
- [ ] Verified with `echo $env:OPENAI_API_KEY`
- [ ] Tested with application

---

## 🎯 Summary

**The command `$env:OPENAI_API_KEY="sk-your-key-here"` does this:**

1. **Creates a temporary variable** in your current PowerShell session
2. **Stores your OpenAI API key** so the application can find it
3. **Allows your app** to authenticate with OpenAI's servers
4. **Enables AI diagnosis** feature in your log analyzer

**Think of it like:** Giving your app the password to use OpenAI's AI service.

**Next step:** After setting the key, build and run your application, and the AI diagnosis will work!

---

**Need help?** Check the main `SETUP_GUIDE.md` for complete setup instructions.

