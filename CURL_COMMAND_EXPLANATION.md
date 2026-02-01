# Curl Command Explanation

## 📋 Command Breakdown

```bash
curl -X POST "https://ai-framework1:8086/subscriptions" \
  -H "Authorization: Bearer eyJ0eXAiOiJKV1QiLCJhbGc..." \
  -H "accept: application/json" \
  -H "Content-Type: application/json" \
  -d "{\"ntnetUser\":\"jdoe@amdocs.com\"}"
```

---

## 🔍 Part-by-Part Explanation

### **1. `curl`**
- **What it is:** Command-line tool to send HTTP requests
- **Purpose:** Makes network requests from terminal/command line
- **Alternative:** PowerShell's `Invoke-RestMethod` or `Invoke-WebRequest`

---

### **2. `-X POST`**
- **What it means:** HTTP method to use
- **POST** = Send data to the server (create/update something)
- **Other methods:** GET (retrieve), PUT (update), DELETE (remove)

---

### **3. `"https://ai-framework1:8086/subscriptions"`**
- **What it is:** The URL/endpoint to call
- **Breaking it down:**
  - `https://` = Secure HTTP protocol
  - `ai-framework1` = Server hostname (internal server name)
  - `:8086` = Port number (8086)
  - `/subscriptions` = API endpoint path (resource you're accessing)

**Full meaning:** Send request to the "subscriptions" endpoint on server "ai-framework1" using port 8086

---

### **4. `-H "Authorization: Bearer eyJ0eXAiOiJKV1QiLCJhbGc..."`**
- **What it is:** HTTP header for authentication
- **`-H`** = Add a header
- **`Authorization: Bearer ...`** = Authentication token
- **`Bearer`** = Token-based authentication type
- **`eyJ0eXAiOiJKV1QiLCJhbGc...`** = JWT (JSON Web Token) - your authentication token

**Purpose:** Tells the server "I'm authorized to make this request" using the provided token

**Note:** The token is truncated (`...`) - full token would be much longer

---

### **5. `-H "accept: application/json"`**
- **What it is:** HTTP header telling server what response format you want
- **`accept: application/json`** = "I want the response in JSON format"

**Purpose:** Server will return data as JSON

---

### **6. `-H "Content-Type: application/json"`**
- **What it is:** HTTP header telling server what format you're sending
- **`Content-Type: application/json`** = "The data I'm sending is in JSON format"

**Purpose:** Server knows how to parse your request data

---

### **7. `-d "{\"ntnetUser\":\"jdoe@amdocs.com\"}"`**
- **What it is:** The data/body being sent with the request
- **`-d`** = Data/body of the request
- **`{\"ntnetUser\":\"jdoe@amdocs.com\"}`** = JSON data
  - `ntnetUser` = Field name
  - `jdoe@amdocs.com` = Value (email address)

**In readable JSON:**
```json
{
  "ntnetUser": "jdoe@amdocs.com"
}
```

**Purpose:** Sending user email to subscribe to something

---

## 🎯 What This Command Does (Overall)

**In Simple Terms:**
"Send a POST request to the subscriptions API on the ai-framework1 server, authenticate using the Bearer token, and subscribe the user jdoe@amdocs.com"

**Step-by-Step:**
1. Connects to `https://ai-framework1:8086`
2. Authenticates using the Bearer token
3. Sends a POST request to `/subscriptions` endpoint
4. Includes JSON data with user email: `jdoe@amdocs.com`
5. Requests JSON response format
6. Server processes the subscription request

---

## 🔄 Equivalent in PowerShell

**Same command in PowerShell:**

```powershell
$headers = @{
    "Authorization" = "Bearer eyJ0eXAiOiJKV1QiLCJhbGc..."
    "accept" = "application/json"
    "Content-Type" = "application/json"
}

$body = @{
    ntnetUser = "jdoe@amdocs.com"
} | ConvertTo-Json

Invoke-RestMethod -Uri "https://ai-framework1:8086/subscriptions" `
  -Method POST `
  -Headers $headers `
  -Body $body
```

---

## 📊 Request Flow

```
Your Computer
    ↓
curl command
    ↓
HTTPS Request
    ├─ URL: https://ai-framework1:8086/subscriptions
    ├─ Method: POST
    ├─ Headers:
    │   ├─ Authorization: Bearer token...
    │   ├─ accept: application/json
    │   └─ Content-Type: application/json
    └─ Body: {"ntnetUser":"jdoe@amdocs.com"}
    ↓
ai-framework1 Server (Port 8086)
    ↓
/subscriptions endpoint
    ↓
Processes subscription
    ↓
Returns response (JSON)
```

---

## 🔑 Key Components Summary

| Component | Purpose | Example |
|-----------|---------|---------|
| `curl` | Tool to send HTTP requests | `curl` |
| `-X POST` | HTTP method | `POST` (create/update) |
| URL | Where to send request | `https://ai-framework1:8086/subscriptions` |
| `-H` | Add header | `Authorization`, `Content-Type` |
| `Authorization: Bearer` | Authentication | Token for access |
| `-d` | Request body/data | JSON with user info |

---

## 💡 Real-World Analogy

**Think of it like:**
- **curl** = Your mail carrier
- **POST** = Sending a package (not just reading)
- **URL** = Address to send to
- **Authorization** = Your ID badge (proves you're allowed)
- **Headers** = Instructions on the package (format, etc.)
- **Body (-d)** = The actual package contents (user email)

---

## 🎯 Use Cases

This type of command is typically used for:
- **API integration** - Calling external/internal APIs
- **Subscription management** - Subscribing users to services
- **Authentication** - Using tokens to access protected resources
- **Data submission** - Sending data to servers

---

## ⚠️ Security Notes

1. **Bearer Token:** Should be kept secret (like a password)
2. **HTTPS:** Ensures encrypted communication
3. **Token Expiry:** JWT tokens usually expire after some time
4. **Don't share:** Never commit tokens to version control

---

**This command subscribes a user to a service using an authenticated API call!** 🚀

