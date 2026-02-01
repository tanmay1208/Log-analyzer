# Simple UI Setup Guide

## ✅ UI Created Successfully!

A simple, modern web UI has been created for your Log Diagnosis Tool.

---

## 📍 How to Access

1. **Make sure your Spring Boot application is running:**
   ```powershell
   mvn spring-boot:run
   ```

2. **Open your web browser and navigate to:**
   ```
   http://localhost:8080/
   ```

   Spring Boot automatically serves the `index.html` file from `src/main/resources/static/`

---

## 🎨 UI Features

### **Input Section:**
- Large text area for entering error messages or log content
- Placeholder text with example
- Supports multi-line input

### **Options:**
- **Checkbox:** Enable/disable AI diagnosis (RCA & Recommendations)
- **Analyze Button:** Submit the error for analysis

### **Results Display:**
- **Summary Box:** Shows total lines, errors, warnings, and severity at a glance
- **Summary:** Brief overview of the analysis
- **AI Root Cause Analysis (RCA):** Detailed AI-powered diagnosis (if enabled)
- **Recommended Actions:** List of actionable recommendations
- **Error Patterns:** Detected error patterns
- **Exception Types:** Identified exception types

### **Design:**
- Modern, gradient design
- Color-coded severity levels (CRITICAL, HIGH, MEDIUM, LOW, INFO)
- Responsive layout
- Loading spinner during analysis
- Error handling with clear messages

---

## 🚀 How to Use

1. **Enter Error Message:**
   - Paste or type your error message/log content in the text area
   - Example:
     ```
     ERROR: NullPointerException occurred
     at com.example.Service.process(Service.java:123)
     WARN: Database connection slow
     ```

2. **Choose Options:**
   - ✅ Check "Include AI Diagnosis" for RCA and recommendations (recommended)
   - Or uncheck for basic analysis only

3. **Click "Analyze Error":**
   - Wait a few seconds for analysis
   - Results will appear below

4. **Review Results:**
   - Check the summary box for quick stats
   - Read the AI Root Cause Analysis for detailed diagnosis
   - Follow the Recommended Actions to resolve issues

---

## 📁 File Location

The UI file is located at:
```
src/main/resources/static/index.html
```

Spring Boot automatically serves files from `src/main/resources/static/` at the root URL (`/`).

---

## 🔧 Technical Details

- **Frontend:** Pure HTML, CSS, and JavaScript (no frameworks needed)
- **API Endpoint:** Calls `http://localhost:8080/api/diagnosis/analyze`
- **CORS:** Not needed (same origin - localhost:8080)
- **No Build Required:** Just refresh the page after code changes

---

## 🎯 Example Usage

### Example 1: Simple Error
```
ERROR: Connection timeout
```

### Example 2: Stack Trace
```
ERROR: NullPointerException occurred
	at com.example.Service.process(Service.java:123)
	at com.example.Controller.handle(Controller.java:45)
```

### Example 3: Multiple Errors
```
ERROR: OutOfMemoryError
Java heap space exhausted
WARN: Retrying connection
ERROR: SQLException: Connection refused
```

---

## 🐛 Troubleshooting

### UI Not Loading?
- Check if application is running: `http://localhost:8080/api/diagnosis/health`
- Make sure you're accessing: `http://localhost:8080/` (not `/index.html`)
- Check browser console for errors (F12)

### API Not Working?
- Verify application is running on port 8080
- Check browser console (F12) for API errors
- Verify the API endpoint: `http://localhost:8080/api/diagnosis/analyze`

### AI Diagnosis Not Showing?
- Make sure "Include AI Diagnosis" checkbox is checked
- Check application logs for AI framework connection issues
- Verify AI framework configuration in `application.properties`

---

## ✨ Features Summary

✅ Simple, clean interface  
✅ Real-time error analysis  
✅ AI-powered Root Cause Analysis  
✅ Actionable recommendations  
✅ Error pattern detection  
✅ Severity classification  
✅ No installation required (just open in browser)  
✅ Works on localhost only (as requested)  

---

## 🎉 Ready to Use!

Your UI is ready! Just:
1. Start the application: `mvn spring-boot:run`
2. Open browser: `http://localhost:8080/`
3. Start analyzing errors!

Enjoy your new Log Diagnosis Tool UI! 🚀

