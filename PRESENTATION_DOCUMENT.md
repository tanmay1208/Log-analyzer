# Log Diagnosis Tool - Presentation Document

## 📋 Table of Contents
1. [Executive Summary](#executive-summary)
2. [What is Log Diagnosis Tool?](#what-is-log-diagnosis-tool)
3. [Key Features & Capabilities](#key-features--capabilities)
4. [Architecture Overview](#architecture-overview)
5. [How It Works - Technical Flow](#how-it-works---technical-flow)
6. [Code References & Implementation](#code-references--implementation)
7. [Use Cases & Benefits](#use-cases--benefits)
8. [Key Highlights & Differentiators](#key-highlights--differentiators)
9. [Technical Stack](#technical-stack)
10. [Demo Flow](#demo-flow)

---

## 🎯 Executive Summary

**Log Diagnosis Tool** is an AI-powered, domain-aware log analysis application that:
- **Automatically analyzes** application logs to identify errors, patterns, and root causes
- **Provides intelligent insights** using both rule-based and AI-powered analysis
- **Offers domain-specific understanding** for OSS/SOM/ODO systems with correlation grouping
- **Delivers actionable recommendations** with code-level suggestions
- **Tracks trends** over time to identify recurring issues

**Business Value:**
- ⏱️ **Reduces debugging time** from hours to minutes
- 🎯 **Improves accuracy** of root cause identification
- 📊 **Enables proactive monitoring** through trend analysis
- 🔧 **Provides actionable fixes** with code suggestions

---

## 🔍 What is Log Diagnosis Tool?

### Purpose
A Spring Boot web application that analyzes application logs to:
1. **Detect errors** and classify them by severity
2. **Identify patterns** in error occurrences
3. **Group related errors** by correlation IDs (orderId, activityId, etc.)
4. **Provide root cause analysis** using AI
5. **Suggest code-level fixes** for identified issues
6. **Track trends** over time for proactive monitoring

### Target Users
- **Developers**: Quick error diagnosis during development
- **DevOps Engineers**: Production issue investigation
- **Support Teams**: Customer issue troubleshooting
- **QA Teams**: Test failure analysis

---

## ✨ Key Features & Capabilities

### 1. **Multi-Level Analysis**
- **Basic Analysis**: Error counting, pattern matching, severity classification
- **Domain-Aware Analysis**: OSS/SOM/ODO-specific correlation grouping
- **AI-Powered Analysis**: Root cause analysis using internal AI framework

### 2. **Domain-Aware Intelligence**
- **Correlation Grouping**: Groups errors by orderId, activityId, correlationId
- **Retry Loop Detection**: Identifies repeated failures
- **Smart Filtering**: Filters expected values (e.g., primaryKey = -1)
- **External System Classification**: Identifies failures in external integrations
- **Dual Severity Assessment**: Technical vs Functional severity

### 3. **AI Integration**
- **Root Cause Analysis**: Deep analysis of error patterns
- **Code Suggestions**: Actionable code-level recommendations
- **Context-Aware**: Uses application path and Git branch for better suggestions

### 4. **Trend Analysis**
- **Historical Tracking**: Analyzes errors over time (configurable days)
- **Pattern Recognition**: Identifies recurring issues
- **Component Health**: Tracks health metrics per component
- **Time Distribution**: Shows when errors occur most frequently

### 5. **User-Friendly UI**
- **Modern Web Interface**: Clean, responsive design with dark mode
- **Tabbed Results**: Summary, Incident Analysis, AI Analysis, Code Suggestions
- **Highlighted Impact Assessment**: Visual sub-tile for impact metrics
- **Export Capabilities**: Export reports and copy results

---

## 🏗️ Architecture Overview

### High-Level Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    Web Browser (UI)                       │
│              http://localhost:8080                        │
└───────────────────────┬──────────────────────────────────┘
                        │
                        │ HTTP REST API
                        ▼
┌─────────────────────────────────────────────────────────┐
│         Spring Boot Application (Port 8080)              │
│                                                           │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐ │
│  │  Controllers │  │   Services   │  │   Analyzers  │ │
│  │              │  │              │  │              │ │
│  │ • LogAnalysis│  │ • LogAnalysis│  │ • DomainAware│ │
│  │ • UIController│ │ • AI Diagnosis│ │ • PatternMatch│ │
│  │ • Trend      │  │ • Trend      │  │              │ │
│  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘ │
│         │                  │                  │          │
│         └──────────────────┼──────────────────┘          │
│                            │                              │
│  ┌─────────────────────────▼──────────────────────────┐  │
│  │              Utilities & Formatters               │  │
│  │  • LogParser • IncidentReportFormatter            │  │
│  │  • GitUtil • SSLUtil                               │  │
│  └────────────────────────────────────────────────────┘  │
└───────────────────────┬──────────────────────────────────┘
                        │
                        │ HTTP Request
                        ▼
┌─────────────────────────────────────────────────────────┐
│         Internal AI Framework                            │
│    https://ai-framework1:8085/api/v1/call_llm           │
└─────────────────────────────────────────────────────────┘
                        │
                        │ Database
                        ▼
┌─────────────────────────────────────────────────────────┐
│              H2 Database (In-Memory)                     │
│  • AnalysisHistory • ErrorDetail                        │
│  • IncidentAnalysisHistory                              │
└─────────────────────────────────────────────────────────┘
```

### Component Layers

1. **Controller Layer** (`controller/`)
   - REST API endpoints
   - Request/Response handling
   - Error handling

2. **Service Layer** (`service/`)
   - Business logic orchestration
   - AI integration
   - Trend analysis

3. **Analyzer Layer** (`analyzer/`)
   - Domain-aware analysis
   - Pattern matching
   - Correlation grouping

4. **Utility Layer** (`util/`)
   - Log parsing
   - Report formatting
   - Git operations

5. **Data Layer** (`repository/`, `entity/`)
   - Database persistence
   - Analysis history

---

## 🔄 How It Works - Technical Flow

### Request Flow

```
1. User submits logs via UI or API
   ↓
2. LogAnalysisController receives request
   ↓
3. LogAnalysisService orchestrates analysis:
   a. Parse logs (LogParser)
   b. Count errors/warnings (basic analysis)
   c. Match patterns (LogPatternMatcher)
   d. Domain-aware analysis (DomainAwareAnalyzer)
   e. AI diagnosis (AIDiagnosisService) [optional]
   f. Format incident report (IncidentReportFormatter)
   ↓
4. Store analysis in database (AnalysisHistoryService)
   ↓
5. Return formatted response to UI
```

### Detailed Flow with Code References

#### Step 1: Request Reception
**Code Reference:**
```48:63:src/main/java/com/ziggo/diagnosis/controller/LogAnalysisController.java
@PostMapping("/analyze")
public ResponseEntity<LogAnalysisResponse> analyzeLogs(@Valid @RequestBody LogAnalysisRequest request) {
    log.info("Received log analysis request");
    try {
        LogAnalysisResponse response = logAnalysisService.analyzeLogs(request);
        return ResponseEntity.ok(response);
    } catch (Exception e) {
        log.error("Error analyzing logs", e);
        LogAnalysisResponse errorResponse = LogAnalysisResponse.builder()
                .status("ERROR")
                .message("Failed to analyze logs: " + e.getMessage())
                .error(e.getMessage())
                .build();
        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body(errorResponse);
    }
}
```

#### Step 2: Log Parsing & Basic Analysis
**Code Reference:**
```54:100:src/main/java/com/ziggo/diagnosis/service/LogAnalysisService.java
public LogAnalysisResponse analyzeLogs(LogAnalysisRequest request) {
    log.info("Starting log analysis");

    try {
        // Parse log lines
        List<String> logLines = logParser.parseLogLines(request.getLogContent());

        if (logLines.isEmpty()) {
            return LogAnalysisResponse.builder()
                    .status("ERROR")
                    .message("No log content provided or log is empty")
                    .build();
        }

        // Filter by log level if specified
        if (request.getLogLevel() != null && !request.getLogLevel().trim().isEmpty()) {
            logLines = logParser.filterByLevel(logLines, request.getLogLevel());
        }

        // Build diagnosis result
        DiagnosisResult.DiagnosisResultBuilder resultBuilder = DiagnosisResult.builder()
                .totalLines(logLines.size())
                .analyzedAt(LocalDateTime.now());

        // Count log levels
        int errorCount = 0;
        int warningCount = 0;
        int infoCount = 0;
        int debugCount = 0;
        List<String> errorPatterns = new ArrayList<>();
        List<String> criticalErrors = new ArrayList<>();
        List<String> errorMessages = new ArrayList<>(); // All error messages

        for (String line : logLines) {
            String level = logParser.extractLogLevel(line);
            boolean isError = false;
            boolean isWarning = false;
            
            if (level != null) {
                switch (level) {
                    case "ERROR":
                    case "FATAL":
                        errorCount++;
                        isError = true;
                        String errorPattern = patternMatcher.matchErrorPattern(line);
                        if (errorPattern != null && !errorPatterns.contains(errorPattern)) {
                            errorPatterns.add(errorPattern);
                        }
```

#### Step 3: Domain-Aware Analysis
**Code Reference:**
```67:80:src/main/java/com/ziggo/diagnosis/analyzer/DomainAwareAnalyzer.java
/**
 * Analyze logs with domain awareness
 */
public List<IncidentAnalysis> analyzeDomainAware(List<String> logLines) {
    // Step 1: Extract correlation groups
    Map<String, List<LogEntry>> correlationGroups = groupByCorrelation(logLines);
    
    // Step 2: Analyze each correlation group
    List<IncidentAnalysis> incidents = new ArrayList<>();
    for (Map.Entry<String, List<LogEntry>> entry : correlationGroups.entrySet()) {
        IncidentAnalysis incident = analyzeCorrelationGroup(entry.getKey(), entry.getValue());
        if (incident != null) {
            incidents.add(incident);
        }
    }
    
    return incidents;
```

**Key Domain-Aware Features:**
1. **Correlation Grouping**: Groups errors by orderId, activityId, correlationId
2. **Retry Loop Detection**: Identifies repeated failures within time threshold
3. **Smart Filtering**: Filters expected placeholder values (primaryKey = -1)
4. **External System Classification**: Detects failures in external integrations
5. **Dual Severity**: Technical severity (system impact) vs Functional severity (business impact)

#### Step 4: AI-Powered Diagnosis
**Code Reference:**
```AIDiagnosisService.java``` (Service that calls internal AI framework)

**Process:**
1. Constructs prompt with log content, application path, Git branch
2. Calls internal AI framework: `https://ai-framework1:8085/api/v1/call_llm`
3. Extracts code suggestions from AI response
4. Returns formatted diagnosis

#### Step 5: Report Formatting
**Code Reference:**
```20:88:src/main/java/com/ziggo/diagnosis/util/IncidentReportFormatter.java
public String formatIncidentReport(IncidentAnalysis incident) {
    if (incident == null) {
        return "No incident analysis available.";
    }
    
    StringBuilder report = new StringBuilder();
    
    // Header
    report.append("🧾 Incident Analysis Summary\n\n");
    
    // Correlation information (only show if we have actual correlation data)
    boolean hasCorrelationInfo = (incident.getCorrelationId() != null && !incident.getCorrelationId().isEmpty()) ||
                                 (incident.getActivityName() != null && !incident.getActivityName().isEmpty()) ||
                                 (incident.getActivityId() != null && !incident.getActivityId().isEmpty()) ||
                                 (incident.getPrimaryComponent() != null && !incident.getPrimaryComponent().isEmpty());
    
    if (hasCorrelationInfo) {
        report.append("**Correlation Information:**\n");
        if (incident.getCorrelationId() != null && !incident.getCorrelationId().isEmpty()) {
            report.append("- Correlation ID: ").append(incident.getCorrelationId()).append("\n");
        }
        // ... more correlation info ...
    }
    
    // Impact assessment - marked with special tag for frontend formatting
    report.append("🎯 **Impact Assessment**\n\n");
    report.append("<!-- IMPACT_ASSESSMENT_START -->\n");
    report.append("- Functional Impact: ").append(incident.getFunctionalImpact() != null ? incident.getFunctionalImpact() : "Unknown").append("\n");
    report.append("- Technical Impact: ").append(incident.getTechnicalImpact() != null ? incident.getTechnicalImpact() : "Unknown").append("\n");
    report.append("- Blast Radius: ").append(incident.getBlastRadius() != null ? incident.getBlastRadius() : "Unknown").append("\n");
    report.append("- Technical Severity: ").append(incident.getTechnicalSeverity() != null ? incident.getTechnicalSeverity() : "Unknown").append("\n");
    report.append("- Functional Severity: ").append(incident.getFunctionalSeverity() != null ? incident.getFunctionalSeverity() : "Unknown").append("\n");
    report.append("<!-- IMPACT_ASSESSMENT_END -->\n");
```

---

## 💻 Code References & Implementation

### Key Components

#### 1. **REST API Controller**
**File:** `src/main/java/com/ziggo/diagnosis/controller/LogAnalysisController.java`

**Key Endpoints:**
- `POST /api/diagnosis/analyze` - Main analysis endpoint
- `GET /api/diagnosis/health` - Health check
- `GET /api/diagnosis/branch` - Git branch detection
- `GET /api/diagnosis/branches` - List all Git branches
- `GET /api/diagnosis/trends` - Trend analysis

#### 2. **Service Layer**
**File:** `src/main/java/com/ziggo/diagnosis/service/LogAnalysisService.java`

**Responsibilities:**
- Orchestrates the entire analysis flow
- Coordinates between parsers, analyzers, and AI service
- Formats and returns results

#### 3. **Domain-Aware Analyzer**
**File:** `src/main/java/com/ziggo/diagnosis/analyzer/DomainAwareAnalyzer.java`

**Key Methods:**
- `analyzeDomainAware()` - Main entry point
- `groupByCorrelation()` - Groups logs by correlation IDs
- `analyzeCorrelationGroup()` - Analyzes each group
- `classifyFailure()` - Classifies failure type
- `assessTechnicalSeverity()` - Technical impact assessment
- `assessFunctionalSeverity()` - Business impact assessment
- `detectRetryLoop()` - Retry pattern detection

#### 4. **AI Diagnosis Service**
**File:** `src/main/java/com/ziggo/diagnosis/service/AIDiagnosisService.java`

**Responsibilities:**
- Constructs prompts for AI framework
- Calls internal AI framework API
- Extracts code suggestions from response
- Handles errors and timeouts

#### 5. **UI Controller**
**File:** `src/main/java/com/ziggo/diagnosis/controller/UIController.java`

**Endpoints:**
- `GET /` - Main UI page
- `GET /trends` - Trends dashboard

#### 6. **Frontend**
**File:** `src/main/resources/static/index-enhanced.html`

**Key Features:**
- Modern, responsive UI with dark mode
- Tabbed results display
- Impact Assessment highlighted sub-tile
- Real-time analysis progress
- Export and copy functionality

**JavaScript Functions:**
- `formatIncidentReport()` - Formats incident report with Impact Assessment tile
- `formatImpactAssessment()` - Creates highlighted sub-tile
- `formatAIDiagnosis()` - Formats AI diagnosis with command boxes
- `analyzeError()` - Main analysis function

---

## 🎯 Use Cases & Benefits

### Use Case 1: Production Issue Investigation
**Scenario:** Production error logs need immediate analysis

**How Tool Helps:**
1. Paste logs into UI
2. Get instant error classification and severity
3. See grouped incidents by correlation ID
4. Receive AI-powered root cause analysis
5. Get actionable code suggestions

**Benefit:** Reduces investigation time from hours to minutes

### Use Case 2: Development Debugging
**Scenario:** Developer encounters error during development

**How Tool Helps:**
1. Copy error logs from IDE
2. Analyze with Git branch context
3. Get code-level suggestions
4. Understand impact and severity

**Benefit:** Faster debugging and learning

### Use Case 3: Trend Analysis
**Scenario:** Identify recurring issues over time

**How Tool Helps:**
1. Access trends dashboard
2. View error frequency over days/weeks
3. Identify top error types
4. Track component health

**Benefit:** Proactive issue identification

### Use Case 4: Support Ticket Analysis
**Scenario:** Support team needs to understand customer issue

**How Tool Helps:**
1. Analyze customer-provided logs
2. Get structured incident report
3. Understand business impact
4. Share actionable recommendations

**Benefit:** Faster ticket resolution

---

## 🌟 Key Highlights & Differentiators

### 1. **Domain-Aware Intelligence**
- **Not just pattern matching**: Understands OSS/SOM/ODO domain
- **Correlation grouping**: Groups related errors automatically
- **Smart filtering**: Ignores expected values (e.g., primaryKey = -1)
- **Retry detection**: Identifies retry loops automatically

### 2. **Dual Analysis Approach**
- **Rule-based**: Fast, deterministic analysis
- **AI-powered**: Deep, contextual analysis
- **Combined**: Best of both worlds

### 3. **Actionable Output**
- **Code suggestions**: Not just diagnosis, but fixes too
- **Impact assessment**: Understand business vs technical impact
- **Recommended actions**: WHO should do WHAT

### 4. **Modern UI/UX**
- **Responsive design**: Works on all devices
- **Dark mode**: Comfortable for extended use
- **Visual highlights**: Impact Assessment sub-tile
- **Export capabilities**: Share results easily

### 5. **Trend Tracking**
- **Historical analysis**: Track errors over time
- **Pattern recognition**: Identify recurring issues
- **Component health**: Monitor system health

### 6. **Git Integration**
- **Branch detection**: Context-aware suggestions
- **Code-aware**: Better AI recommendations

---

## 🛠️ Technical Stack

### Backend
- **Framework**: Spring Boot 2.7.14
- **Language**: Java 11
- **Build Tool**: Maven
- **Database**: H2 (in-memory/file-based)
- **ORM**: Spring Data JPA

### Frontend
- **HTML5/CSS3**: Modern, responsive design
- **JavaScript**: Vanilla JS (no frameworks)
- **Chart.js**: For trend visualization

### Integration
- **AI Framework**: Internal AI framework (`https://ai-framework1:8085/api/v1/call_llm`)
- **HTTP Client**: OkHttp 4.11.0
- **JSON Processing**: Jackson

### Utilities
- **Lombok**: Code generation
- **Apache Commons Lang**: String utilities
- **SLF4J**: Logging

---

## 🎬 Demo Flow

### Step 1: Access Application
- Open browser: `http://localhost:8080`
- See modern UI with input textarea

### Step 2: Submit Logs
- Paste error logs (or use "Load Sample")
- Optionally select Git branch
- Click "Analyze Error"

### Step 3: View Results
**Summary Tab:**
- Total lines, errors, warnings
- Severity badge
- Error patterns

**Incident Analysis Tab:**
- Correlation information
- Observed behaviors
- Failure classification
- **🎯 Impact Assessment** (highlighted sub-tile)
- Possible causes with confidence
- Recommended actions

**AI Analysis Tab:**
- Root cause analysis
- Detailed explanation
- Command boxes (if applicable)

**Code Suggestions Tab:**
- Actionable code fixes
- Copy-to-clipboard functionality

**Actions Tab:**
- Recommended actions list

### Step 4: Export/Share
- Export report
- Copy results
- Analyze again

### Step 5: View Trends
- Navigate to Trends dashboard
- View error frequency charts
- Analyze component health

---

## 📊 Key Metrics & Statistics

### Analysis Capabilities
- ✅ **Multi-format support**: JSON logs, plain text logs
- ✅ **Pattern detection**: 20+ error patterns
- ✅ **Correlation grouping**: Automatic grouping by IDs
- ✅ **AI integration**: Internal AI framework
- ✅ **Trend analysis**: Configurable time periods (1-365 days)

### Performance
- ⚡ **Fast analysis**: Rule-based analysis in milliseconds
- 🤖 **AI analysis**: Typically 2-5 seconds
- 💾 **History tracking**: All analyses stored in database

### UI Features
- 🎨 **Dark mode**: Eye-friendly for extended use
- 📱 **Responsive**: Works on mobile, tablet, desktop
- 🎯 **Visual highlights**: Impact Assessment sub-tile
- 📋 **Export**: Multiple export formats

---

## 🎯 Conclusion

**Log Diagnosis Tool** is a comprehensive solution for:
- ✅ **Fast error diagnosis** - From hours to minutes
- ✅ **Intelligent analysis** - Domain-aware + AI-powered
- ✅ **Actionable insights** - Code suggestions and recommendations
- ✅ **Proactive monitoring** - Trend analysis and pattern recognition
- ✅ **User-friendly** - Modern UI with visual highlights

**Ready for production use** with:
- Robust error handling
- Comprehensive logging
- Database persistence
- RESTful API
- Modern web interface

---

## 📞 Questions & Discussion

**Key Points to Emphasize:**
1. **Domain-aware intelligence** sets it apart from generic log analyzers
2. **Dual analysis** (rule-based + AI) provides both speed and depth
3. **Actionable output** with code suggestions
4. **Modern UI** with visual highlights (Impact Assessment tile)
5. **Trend tracking** for proactive monitoring

**Potential Enhancements:**
- Real-time log streaming
- Alert integration
- Multi-tenant support
- Advanced visualization
- Machine learning for pattern recognition

---

**Document Version:** 1.0  
**Last Updated:** January 2025  
**Application Version:** 1.0.0

