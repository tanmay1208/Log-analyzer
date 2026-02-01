# Test Script Explanation

## Overview
The `test-all-scenarios.ps1` script runs **9 comprehensive tests** to validate your log diagnosis application. It tests both **AI and non-AI** analysis scenarios.

---

## What Each Test Does

### **TEST 1: Health Check**
- **Endpoint:** `GET http://localhost:8080/api/diagnosis/health`
- **Purpose:** Verify the application is running
- **Expected Result:** Returns "Log Diagnosis Tool is running"
- **Why Important:** Confirms the server is up before running other tests

---

### **TEST 2: Basic Analysis (No AI)**
- **Endpoint:** `POST http://localhost:8080/api/diagnosis/analyze`
- **Request:**
  ```json
  {
    "logs": "ERROR: NullPointerException\nWARN: Database slow\nINFO: Processing",
    "includeAIDiagnosis": false
  }
  ```
- **Purpose:** Test rule-based analysis (no AI)
- **What It Validates:**
  - ✅ Log parsing works
  - ✅ Error counting (1 error detected)
  - ✅ Warning counting (1 warning detected)
  - ✅ Severity calculation
  - ✅ Pattern matching
  - ✅ Recommendations generation
  - ✅ AI diagnosis is NOT included (as expected)

---

### **TEST 3: Full Analysis (With AI)**
- **Endpoint:** `POST http://localhost:8080/api/diagnosis/analyze`
- **Request:**
  ```json
  {
    "logs": "ERROR: OutOfMemoryError\nJava heap space exhausted",
    "includeAIDiagnosis": true
  }
  ```
- **Purpose:** Test complete functionality including AI diagnosis
- **What It Validates:**
  - ✅ All basic features work
  - ✅ **Internal AI framework integration works**
  - ✅ AI diagnosis is returned from `https://ai-framework1:8085/api/v1/call_llm`
  - ✅ AI response contains detailed analysis
  - ✅ Shows preview of AI diagnosis (first 100 characters)

**This is the KEY test for your new internal AI framework integration!**

---

### **TEST 4: Multiple Errors (With AI)**
- **Request:**
  ```json
  {
    "logs": "ERROR: NullPointerException\nERROR: SQLException\nERROR: FileNotFoundException",
    "includeAIDiagnosis": true
  }
  ```
- **Purpose:** Test handling of multiple different errors
- **What It Validates:**
  - ✅ Multiple error detection
  - ✅ Different error pattern recognition
  - ✅ Severity calculation for multiple errors (should be HIGH)
  - ✅ AI diagnosis for complex scenarios

---

### **TEST 5: Database Error (With AI)**
- **Request:**
  ```json
  {
    "logs": "ERROR: SQLException: Connection refused\nDatabase server not responding",
    "includeAIDiagnosis": true
  }
  ```
- **Purpose:** Test specific database error scenarios
- **What It Validates:**
  - ✅ SQLException pattern detection
  - ✅ Database-specific error recognition
  - ✅ AI diagnosis for database issues

---

### **TEST 6: Clean Logs (No Errors)**
- **Request:**
  ```json
  {
    "logs": "INFO: Application started\nINFO: Database connected\nINFO: Request completed",
    "includeAIDiagnosis": false
  }
  ```
- **Purpose:** Test handling of logs with no errors
- **What It Validates:**
  - ✅ Application doesn't crash on clean logs
  - ✅ Severity should be "INFO" (lowest)
  - ✅ Error count should be 0
  - ✅ Proper handling of success scenarios

---

### **TEST 7: Error Handling - Empty Logs**
- **Request:**
  ```json
  {
    "logs": "",
    "includeAIDiagnosis": false
  }
  ```
- **Purpose:** Test input validation
- **What It Validates:**
  - ✅ Application correctly rejects empty logs
  - ✅ Returns proper error message
  - ✅ Doesn't crash on invalid input

---

### **TEST 8: Filter by Log Level**
- **Request:**
  ```json
  {
    "logs": "ERROR: Critical\nWARN: Warning\nINFO: Info\nERROR: Another error",
    "logLevel": "ERROR",
    "includeAIDiagnosis": false
  }
  ```
- **Purpose:** Test log level filtering feature
- **What It Validates:**
  - ✅ Only ERROR lines are analyzed (not WARN or INFO)
  - ✅ Filtering works correctly
  - ✅ Total lines count reflects filtered results

---

### **TEST 9: Complex Log with Stack Trace (With AI)**
- **Request:**
  ```json
  {
    "logs": "ERROR: NullPointerException\n\tat Service.process(Service.java:123)\n\tat Controller.handle(Controller.java:45)",
    "includeAIDiagnosis": true
  }
  ```
- **Purpose:** Test handling of complex logs with stack traces
- **What It Validates:**
  - ✅ Stack trace parsing
  - ✅ Exception type extraction
  - ✅ AI diagnosis for complex error scenarios
  - ✅ Multi-line log handling

---

## What the Script Outputs

For each test, the script shows:
- ✅ **Success indicators** (green checkmarks)
- ❌ **Error indicators** (red X marks)
- **Detailed results:**
  - Status (SUCCESS/ERROR)
  - Total log lines analyzed
  - Error count
  - Warning count
  - Severity level
  - AI diagnosis status (Present/Not included)
  - Number of recommendations
  - Error patterns detected
  - Exception types found

---

## What This Tests Overall

### **Core Functionality:**
1. ✅ Application is running
2. ✅ API endpoints work
3. ✅ Log parsing works
4. ✅ Error detection works
5. ✅ Pattern matching works
6. ✅ Severity calculation works
7. ✅ Recommendations generation works

### **AI Integration:**
8. ✅ **Internal AI framework connection works**
9. ✅ **AI diagnosis is returned correctly**
10. ✅ **AI handles different error types**
11. ✅ **AI works with complex logs**

### **Error Handling:**
12. ✅ Input validation works
13. ✅ Empty logs are rejected
14. ✅ Invalid inputs don't crash the app

### **Advanced Features:**
15. ✅ Log level filtering works
16. ✅ Stack trace parsing works
17. ✅ Multiple error handling works

---

## Expected Results Summary

| Test | AI Used? | Expected Status | Key Validation |
|------|----------|----------------|----------------|
| 1. Health Check | No | SUCCESS | App is running |
| 2. Basic Analysis | No | SUCCESS | Rule-based analysis works |
| 3. Full Analysis | **Yes** | SUCCESS | **AI framework integration works** |
| 4. Multiple Errors | **Yes** | SUCCESS | Multiple error handling + AI |
| 5. Database Error | **Yes** | SUCCESS | Database error + AI |
| 6. Clean Logs | No | SUCCESS | No errors scenario |
| 7. Empty Logs | No | ERROR | Input validation works |
| 8. Filter by Level | No | SUCCESS | Log filtering works |
| 9. Stack Trace | **Yes** | SUCCESS | Complex logs + AI |

---

## How to Run

```powershell
powershell -ExecutionPolicy Bypass -File .\test-all-scenarios.ps1
```

Or simply:
```powershell
.\test-all-scenarios.ps1
```

---

## What to Look For

### ✅ **Success Indicators:**
- All tests show ✅ green checkmarks
- Test 3 shows "AI Diagnosis: Present" with character count
- No red ❌ error messages
- All statuses are "SUCCESS" (except Test 7 which should be "ERROR")

### ⚠️ **Warning Signs:**
- Test 3 shows "AI Diagnosis: Not included or failed" - means internal AI framework isn't working
- Any test shows ❌ red X - means that specific feature has an issue
- Application crashes or hangs - means there's a code issue

---

## Time to Complete

- **Total Time:** ~30-60 seconds
- **Test 3 (AI):** Takes longest (~3-5 seconds) because it calls the internal AI framework
- **Other Tests:** Usually < 1 second each

---

## Summary

This script comprehensively tests:
- ✅ **Basic functionality** (no AI)
- ✅ **AI integration** (with internal framework)
- ✅ **Error handling**
- ✅ **Edge cases**
- ✅ **Advanced features**

**The most important test is TEST 3** - it validates that your internal AI framework integration is working correctly!

