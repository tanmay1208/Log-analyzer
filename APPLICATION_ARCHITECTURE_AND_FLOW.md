# Log Diagnosis Tool - Application Architecture and Flow

## Table of Contents
1. [Application Overview](#application-overview)
2. [Architecture](#architecture)
3. [Component Structure](#component-structure)
4. [Request Flow](#request-flow)
5. [Domain-Aware Analysis Flow](#domain-aware-analysis-flow)
6. [Data Models](#data-models)
7. [Flow Diagrams](#flow-diagrams)

---

## Application Overview

The **Log Diagnosis Tool** is a Spring Boot application that analyzes application logs to provide:
- **Error Detection**: Identifies errors, warnings, and exceptions
- **Pattern Matching**: Detects common error patterns
- **Domain-Aware Analysis**: OSS/SOM/ODO-specific analysis with correlation grouping
- **AI-Powered Diagnosis**: Root cause analysis using internal AI framework
- **Code Suggestions**: Actionable code-level recommendations
- **Web UI**: User-friendly interface for log analysis

---

## Architecture

### High-Level Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    Client (Web Browser)                      │
│                  http://localhost:8080/                       │
└───────────────────────────┬─────────────────────────────────┘
                            │
                            │ HTTP Requests
                            ▼
┌─────────────────────────────────────────────────────────────┐
│              Spring Boot Application (Port 8080)             │
│                                                               │
│  ┌──────────────────────────────────────────────────────┐  │
│  │              Controllers Layer                        │  │
│  │  • LogAnalysisController (REST API)                  │  │
│  │  • UIController (Static Resources)                   │  │
│  │  • GlobalExceptionHandler (Error Handling)           │  │
│  └───────────────────┬──────────────────────────────────┘  │
│                      │                                       │
│  ┌───────────────────▼──────────────────────────────────┐  │
│  │              Services Layer                           │  │
│  │  • LogAnalysisService (Orchestration)                │  │
│  │  • AIDiagnosisService (AI Integration)                │  │
│  └───────────────────┬──────────────────────────────────┘  │
│                      │                                       │
│  ┌───────────────────▼──────────────────────────────────┐  │
│  │              Analyzers & Utilities                    │  │
│  │  • DomainAwareAnalyzer (Domain Analysis)              │  │
│  │  • LogParser (Log Parsing)                            │  │
│  │  • LogPatternMatcher (Pattern Matching)               │  │
│  │  • IncidentReportFormatter (Report Formatting)         │  │
│  └───────────────────┬──────────────────────────────────┘  │
│                      │                                       │
│  ┌───────────────────▼──────────────────────────────────┐  │
│  │              Models (DTOs)                           │  │
│  │  • LogAnalysisRequest/Response                       │  │
│  │  • DiagnosisResult                                   │  │
│  │  • IncidentAnalysis                                  │  │
│  └──────────────────────────────────────────────────────┘  │
└───────────────────────────┬─────────────────────────────────┘
                            │
                            │ HTTP/HTTPS
                            ▼
┌─────────────────────────────────────────────────────────────┐
│         Internal AI Framework (External Service)            │
│    https://ai-framework1:8085/api/v1/call_llm              │
└─────────────────────────────────────────────────────────────┘
```

---

## Component Structure

### 1. Controllers Layer

#### `LogAnalysisController`
- **Purpose**: REST API endpoint for log analysis
- **Endpoint**: `POST /api/diagnosis/analyze`
- **Responsibilities**:
  - Receives log analysis requests
  - Validates input
  - Delegates to `LogAnalysisService`
  - Returns analysis results

#### `UIController`
- **Purpose**: Serves static HTML/JS files
- **Endpoints**:
  - `GET /` → Redirects to `/enhanced`
  - `GET /enhanced` → Serves `index-enhanced.html`
- **Responsibilities**:
  - Serves web UI
  - Handles root redirect

#### `GlobalExceptionHandler`
- **Purpose**: Centralized error handling
- **Responsibilities**:
  - Catches exceptions
  - Returns structured error responses
  - Logs errors

### 2. Services Layer

#### `LogAnalysisService`
- **Purpose**: Orchestrates log analysis
- **Responsibilities**:
  - Parses log lines
  - Counts errors/warnings
  - Detects patterns
  - Calls domain-aware analyzer
  - Calls AI diagnosis service (if requested)
  - Generates recommendations
  - Builds response

#### `AIDiagnosisService`
- **Purpose**: Integrates with internal AI framework
- **Responsibilities**:
  - Formats prompts for AI
  - Calls internal AI framework API
  - Extracts code suggestions
  - Removes code suggestions from diagnosis text

### 3. Analyzers & Utilities

#### `DomainAwareAnalyzer`
- **Purpose**: Domain-aware analysis for OSS/SOM/ODO systems
- **Responsibilities**:
  - Groups errors by correlation (orderId, activityId, etc.)
  - Detects retry loops
  - Classifies failures
  - Assesses severity
  - Identifies causes with confidence
  - Generates action-oriented recommendations

#### `LogParser`
- **Purpose**: Parses log content
- **Responsibilities**:
  - Splits logs into lines
  - Extracts log levels (ERROR, WARN, INFO, DEBUG)
  - Supports JSON and plain text logs
  - Extracts timestamps
  - Filters by log level

#### `LogPatternMatcher`
- **Purpose**: Matches error patterns
- **Responsibilities**:
  - Detects critical errors
  - Matches common error patterns
  - Extracts exception types
  - Identifies error categories

#### `IncidentReportFormatter`
- **Purpose**: Formats incident analysis reports
- **Responsibilities**:
  - Formats correlation information
  - Formats observed behaviors
  - Formats key findings
  - Formats causes and recommendations
  - Generates readable markdown reports

### 4. Models (DTOs)

#### `LogAnalysisRequest`
- Fields: `logs`, `serviceName`, `environment`, `logLevel`, `includeAIDiagnosis`, `applicationPath`

#### `LogAnalysisResponse`
- Fields: `status`, `message`, `analysisResult`

#### `DiagnosisResult`
- Fields: `totalLines`, `errorCount`, `warningCount`, `errorPatterns`, `exceptionTypes`, `criticalErrors`, `severity`, `aiDiagnosis`, `recommendations`, `codeSuggestions`, `incidentAnalyses`, `incidentReport`

#### `IncidentAnalysis`
- Fields: `correlationId`, `activityId`, `activityName`, `failureClassification`, `technicalSeverity`, `functionalSeverity`, `observedBehaviors`, `keyFindings`, `possibleCauses`, `ruledOutCauses`, `recommendedActions`, etc.

---

## Request Flow

### Complete Request Flow Diagram

```
┌──────────────┐
│   Browser    │
│   (User)     │
└──────┬───────┘
       │
       │ 1. User pastes logs
       │    and clicks "Analyze"
       ▼
┌─────────────────────────────────────┐
│   index-enhanced.html (Frontend)    │
│   • Collects log input              │
│   • Builds request JSON             │
│   • Sends POST to /api/diagnosis/  │
│     analyze                         │
└──────┬──────────────────────────────┘
       │
       │ 2. POST /api/diagnosis/analyze
       │    {
       │      "logs": "...",
       │      "includeAIDiagnosis": true
       │    }
       ▼
┌─────────────────────────────────────┐
│   LogAnalysisController             │
│   • Validates request               │
│   • Creates LogAnalysisRequest      │
└──────┬──────────────────────────────┘
       │
       │ 3. Delegates to service
       ▼
┌─────────────────────────────────────┐
│   LogAnalysisService                │
│   • analyzeLogs(request)            │
└──────┬──────────────────────────────┘
       │
       ├─────────────────────────────────┐
       │                                 │
       ▼                                 ▼
┌──────────────────┐          ┌──────────────────────┐
│   LogParser      │          │ LogPatternMatcher    │
│   • parseLogLines│          │ • matchErrorPattern  │
│   • extractLevel │          │ • getExceptionType   │
│   • filterByLevel│          │ • isCriticalError    │
└──────┬───────────┘          └──────────────────────┘
       │
       │ 4. Parse and analyze
       ▼
┌─────────────────────────────────────┐
│   LogAnalysisService (continued)     │
│   • Count errors/warnings            │
│   • Extract patterns                 │
│   • Build DiagnosisResult            │
└──────┬───────────────────────────────┘
       │
       ├─────────────────────────────────┐
       │                                 │
       ▼                                 ▼
┌──────────────────────┐    ┌──────────────────────────┐
│ DomainAwareAnalyzer  │    │  AIDiagnosisService       │
│ • analyzeDomainAware│    │  (if requested)           │
│ • Group by          │    │  • getDiagnosis()         │
│   correlation       │    │  • extractCodeSuggestions │
│ • Detect retries    │    │  • formatPrompt()         │
│ • Classify failures │    │                           │
└──────┬──────────────┘    └───────────┬──────────────┘
       │                                │
       │ 5. Domain analysis             │ 6. AI analysis
       │                                │
       └──────────────┬─────────────────┘
                      │
                      │ 7. Combine results
                      ▼
┌─────────────────────────────────────┐
│   LogAnalysisService (finalize)     │
│   • Build LogAnalysisResponse       │
│   • Include incident analyses       │
│   • Include AI diagnosis            │
│   • Include code suggestions        │
└──────┬──────────────────────────────┘
       │
       │ 8. Return JSON response
       ▼
┌─────────────────────────────────────┐
│   LogAnalysisController             │
│   • Returns response                │
└──────┬──────────────────────────────┘
       │
       │ 9. JSON Response
       ▼
┌─────────────────────────────────────┐
│   index-enhanced.html (Frontend)    │
│   • Receives response               │
│   • Displays results in tabs:       │
│     - Summary                       │
│     - Incident Analysis             │
│     - AI Analysis                   │
│     - Code Suggestions              │
│     - Actions                       │
└─────────────────────────────────────┘
```

---

## Domain-Aware Analysis Flow

### Detailed Domain-Aware Analysis Process

```
┌─────────────────────────────────────────────────────────────┐
│              Domain-Aware Analysis Flow                      │
└─────────────────────────────────────────────────────────────┘

Step 1: Parse Log Entries
─────────────────────────
Input: List of log lines
       │
       ▼
┌─────────────────────────────────────┐
│   parseLogEntry() for each line     │
│   • Detect JSON vs Plain Text       │
│   • Extract severity                │
│   • Extract timestamp               │
│   • Extract correlation fields:     │
│     - orderId, activityId, planId   │
│   • Extract class name (if stack    │
│     trace present)                 │
│   • Extract component              │
└──────────────┬──────────────────────┘
               │
               ▼
Step 2: Group by Correlation
─────────────────────────────
┌─────────────────────────────────────┐
│   groupByCorrelation()              │
│   • Extract correlation key:        │
│     Priority:                       │
│     1. orderId                      │
│     2. activityId + activityName    │
│     3. planId                       │
│     4. exception type + class       │
│     5. component                    │
│   • Group errors by correlation     │
└──────────────┬──────────────────────┘
               │
               ▼
Step 3: Analyze Each Correlation Group
───────────────────────────────────────
For each correlation group:
       │
       ├─► detectRetryLoop()
       │   • Check for repeated errors
       │   • Calculate time gaps
       │   • Determine retry count
       │
       ├─► classifyFailure()
       │   • Check for database issues
       │   • Check for null pointer
       │   • Check for external systems
       │   • Check for workflow issues
       │   • Return classification
       │
       ├─► assessTechnicalSeverity()
       │   • Check for JVM exceptions
       │   • Check for connection issues
       │   • Check retry count
       │   • Return: CRITICAL/HIGH/MEDIUM/LOW
       │
       ├─► assessFunctionalSeverity()
       │   • Check retry loops
       │   • Check critical functionality
       │   • Return: CRITICAL/HIGH/MEDIUM/LOW
       │
       ├─► extractObservedBehaviors()
       │   • Detect specific exceptions
       │   • Detect database issues
       │   • Detect affected classes
       │   • Detect external systems
       │   • Return list of behaviors
       │
       ├─► extractKeyFindings()
       │   • Database connection issues
       │   • Null pointer detection
       │   • Affected classes
       │   • Expected patterns
       │   • Return list of findings
       │
       ├─► identifyPossibleCauses()
       │   • Database failure (HIGH)
       │   • Missing null check (HIGH)
       │   • External system issues (MEDIUM)
       │   • State/idempotency (MEDIUM)
       │   • Return causes with confidence
       │
       ├─► identifyRuledOutCauses()
       │   • Expected placeholders
       │   • Kubernetes issues (if ruled out)
       │   • Application crashes (if ruled out)
       │   • Return list of ruled-out causes
       │
       └─► generateRecommendedActions()
           • Database connectivity checks
           • Null check additions
           • State verification
           • Return action-oriented recommendations
       │
       ▼
Step 4: Build Incident Analysis
────────────────────────────────
┌─────────────────────────────────────┐
│   IncidentAnalysis.builder()        │
│   • Set all extracted information   │
│   • Set retry info                  │
│   • Set severity                    │
│   • Set behaviors                   │
│   • Set findings                    │
│   • Set causes                      │
│   • Set recommendations             │
│   • Build IncidentAnalysis object  │
└──────────────┬──────────────────────┘
               │
               ▼
Step 5: Format Incident Report
───────────────────────────────
┌─────────────────────────────────────┐
│   IncidentReportFormatter           │
│   • formatIncidentReport()          │
│   • Format correlation info         │
│   • Format behaviors                │
│   • Format findings                 │
│   • Format causes                   │
│   • Format recommendations          │
│   • Generate markdown report        │
└──────────────┬──────────────────────┘
               │
               ▼
       Return: List<IncidentAnalysis>
```

---

## Data Models

### Request/Response Flow

```
┌─────────────────────────────────────┐
│   LogAnalysisRequest                │
│   ─────────────────────              │
│   • logs: String                     │
│   • serviceName: String (optional)  │
│   • environment: String (optional)   │
│   • logLevel: String (optional)      │
│   • includeAIDiagnosis: Boolean      │
│   • applicationPath: String (opt)   │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   LogAnalysisResponse                │
│   ──────────────────────              │
│   • status: String                   │
│   • message: String                   │
│   • analysisResult: DiagnosisResult  │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   DiagnosisResult                   │
│   ────────────────                   │
│   • totalLines: int                  │
│   • errorCount: int                  │
│   • warningCount: int                │
│   • errorPatterns: List<String>      │
│   • exceptionTypes: List<String>     │
│   • criticalErrors: List<String>    │
│   • errorMessages: List<String>      │
│   • severity: String                 │
│   • aiDiagnosis: String              │
│   • recommendations: List<String>    │
│   • codeSuggestions: List<String>   │
│   • incidentAnalyses: List<          │
│     IncidentAnalysis>                │
│   • incidentReport: String           │
│   • summary: String                  │
└──────────────┬──────────────────────┘
               │
               ▼
┌─────────────────────────────────────┐
│   IncidentAnalysis                  │
│   ─────────────────                 │
│   • correlationId: String            │
│   • activityId: String               │
│   • activityName: String             │
│   • failureClassification: String   │
│   • technicalSeverity: String        │
│   • functionalSeverity: String       │
│   • observedBehaviors: List<String>  │
│   • keyFindings: List<String>        │
│   • possibleCauses: List<            │
│     PossibleCause>                   │
│   • ruledOutCauses: List<String>     │
│   • recommendedActions: List<        │
│     RecommendedAction>               │
│   • retryLoopDetected: boolean       │
│   • retryCount: int                  │
└─────────────────────────────────────┘
```

---

## Flow Diagrams

### 1. Main Analysis Flow

```mermaid
graph TD
    A[User Input: Logs] --> B[LogAnalysisController]
    B --> C[LogAnalysisService.analyzeLogs]
    C --> D[LogParser.parseLogLines]
    D --> E[Count Errors/Warnings]
    E --> F[LogPatternMatcher.matchErrorPattern]
    F --> G{Include AI Diagnosis?}
    G -->|Yes| H[AIDiagnosisService.getDiagnosis]
    G -->|No| I[Skip AI]
    H --> J[DomainAwareAnalyzer.analyzeDomainAware]
    I --> J
    J --> K[Build DiagnosisResult]
    K --> L[Format Incident Reports]
    L --> M[Return Response]
    M --> N[Display in UI]
```

### 2. Domain-Aware Analysis Flow

```mermaid
graph TD
    A[Log Lines] --> B[Parse Each Line]
    B --> C[Extract Correlation Fields]
    C --> D[Group by Correlation Key]
    D --> E[For Each Group]
    E --> F[Detect Retry Loop]
    E --> G[Classify Failure]
    E --> H[Assess Severity]
    E --> I[Extract Behaviors]
    E --> J[Extract Findings]
    E --> K[Identify Causes]
    E --> L[Generate Actions]
    F --> M[Build IncidentAnalysis]
    G --> M
    H --> M
    I --> M
    J --> M
    K --> M
    L --> M
    M --> N[Format Report]
    N --> O[Return Incidents]
```

### 3. AI Diagnosis Flow

```mermaid
graph TD
    A[LogAnalysisService] --> B{includeAIDiagnosis?}
    B -->|Yes| C[AIDiagnosisService.getDiagnosis]
    B -->|No| Z[Skip AI]
    C --> D[Format Prompt]
    D --> E[Build AIFrameworkRequest]
    E --> F[Set Headers: API-Key, X-Effective-Caller]
    F --> G[POST to AI Framework]
    G --> H[Receive AIFrameworkResponse]
    H --> I[Extract Message]
    I --> J[Extract Code Suggestions]
    J --> K[Remove Code Suggestions from Diagnosis]
    K --> L[Return AI Diagnosis]
    L --> M[Add to DiagnosisResult]
```

### 4. Correlation Grouping Flow

```mermaid
graph TD
    A[Log Entry] --> B{Has orderId?}
    B -->|Yes| C[GROUP: ORDER:orderId]
    B -->|No| D{Has activityId + activityName?}
    D -->|Yes| E[GROUP: ACTIVITY:id:name]
    D -->|No| F{Has planId?}
    F -->|Yes| G[GROUP: PLAN:planId]
    F -->|No| H{Has exception + class?}
    H -->|Yes| I[GROUP: EXCEPTION:type:class]
    H -->|No| J{Has component?}
    J -->|Yes| K[GROUP: COMPONENT:name]
    J -->|No| L[GROUP: UNKNOWN:lineNumber]
    C --> M[All errors with same key grouped together]
    E --> M
    G --> M
    I --> M
    K --> M
    L --> M
```

### 5. Error Detection Flow

```mermaid
graph TD
    A[Log Line] --> B{Is JSON?}
    B -->|Yes| C[Extract Severity from JSON]
    B -->|No| D[Extract Severity from Text]
    C --> E{Severity = ERROR?}
    D --> E
    E -->|Yes| F[Count as Error]
    E -->|No| G{Contains ERROR/EXCEPTION?}
    G -->|Yes| F
    G -->|No| H[Not an Error]
    F --> I[Extract Exception Type]
    I --> J[Match Error Pattern]
    J --> K{Is Critical?}
    K -->|Yes| L[Add to criticalErrors]
    K -->|No| M[Add to errorMessages]
    L --> N[Add to errorPatterns]
    M --> N
```

---

## Key Design Patterns

### 1. **Service Layer Pattern**
- Business logic separated from controllers
- Services orchestrate multiple utilities
- Easy to test and maintain

### 2. **Strategy Pattern**
- Different analyzers for different purposes
- `DomainAwareAnalyzer` for domain-specific analysis
- `LogPatternMatcher` for pattern matching
- `LogParser` for parsing

### 3. **Builder Pattern**
- `DiagnosisResult.builder()` for flexible object creation
- `IncidentAnalysis.builder()` for complex object construction

### 4. **Template Method Pattern**
- `IncidentReportFormatter` provides template for report generation
- Consistent report structure

### 5. **Dependency Injection**
- Spring `@Autowired` for loose coupling
- Easy to mock for testing

---

## Configuration

### Application Properties
```
server.port=8080
spring.application.name=log-diagnosis-tool

# Internal AI Framework
ai.framework.url=${AI_FRAMEWORK_URL:...}
ai.framework.api-key=${AI_FRAMEWORK_API_KEY:...}
ai.framework.effective-caller=${AI_FRAMEWORK_CALLER:...}
ai.framework.model=${AI_FRAMEWORK_MODEL:gpt-4.1}

# Application Path
application.path=${APPLICATION_PATH:...}
```

### Dependencies (pom.xml)
- **Spring Boot**: Web framework
- **Jackson**: JSON processing
- **Lombok**: Reduces boilerplate
- **Apache Commons Lang**: Utilities
- **Spring Web**: REST API support

---

## File Structure

```
log-diagnosis-tool/
├── src/
│   ├── main/
│   │   ├── java/com/ziggo/diagnosis/
│   │   │   ├── LogDiagnosisApplication.java (Main class)
│   │   │   ├── controller/
│   │   │   │   ├── LogAnalysisController.java
│   │   │   │   ├── UIController.java
│   │   │   │   └── GlobalExceptionHandler.java
│   │   │   ├── service/
│   │   │   │   ├── LogAnalysisService.java
│   │   │   │   └── AIDiagnosisService.java
│   │   │   ├── analyzer/
│   │   │   │   └── DomainAwareAnalyzer.java
│   │   │   ├── util/
│   │   │   │   ├── LogParser.java
│   │   │   │   ├── LogPatternMatcher.java
│   │   │   │   ├── IncidentReportFormatter.java
│   │   │   │   └── SSLUtil.java
│   │   │   └── model/
│   │   │       ├── LogAnalysisRequest.java
│   │   │       ├── LogAnalysisResponse.java
│   │   │       ├── DiagnosisResult.java
│   │   │       ├── IncidentAnalysis.java
│   │   │       ├── AIFrameworkRequest.java
│   │   │       └── AIFrameworkResponse.java
│   │   └── resources/
│   │       ├── application.properties
│   │       └── static/
│   │           ├── index.html
│   │           └── index-enhanced.html
│   └── test/
└── pom.xml
```

---

## Processing Steps

### Step-by-Step Processing

1. **Receive Request**
   - User submits logs via UI
   - Frontend sends POST to `/api/diagnosis/analyze`
   - Controller receives `LogAnalysisRequest`

2. **Parse Logs**
   - `LogParser` splits logs into lines
   - Detects JSON vs plain text
   - Extracts log levels (ERROR, WARN, INFO, DEBUG)
   - Extracts timestamps

3. **Count and Categorize**
   - Count errors, warnings, info, debug
   - `LogPatternMatcher` matches error patterns
   - Extract exception types
   - Identify critical errors

4. **Domain-Aware Analysis**
   - `DomainAwareAnalyzer` groups by correlation
   - Detects retry loops
   - Classifies failures
   - Assesses severity
   - Generates incident analyses

5. **AI Diagnosis (Optional)**
   - If `includeAIDiagnosis = true`
   - `AIDiagnosisService` formats prompt
   - Calls internal AI framework
   - Extracts code suggestions
   - Returns AI diagnosis

6. **Build Response**
   - Combine all analysis results
   - Format incident reports
   - Build `DiagnosisResult`
   - Return `LogAnalysisResponse`

7. **Display Results**
   - Frontend receives JSON response
   - Displays in tabs:
     - Summary (errors, patterns)
     - Incident Analysis (domain-aware)
     - AI Analysis (root cause)
     - Code Suggestions (actionable)
     - Actions (recommendations)

---

## Error Handling Flow

```
┌─────────────────────────────────────┐
│   Exception Occurs                  │
└──────────────┬──────────────────────┘
              │
              ▼
┌─────────────────────────────────────┐
│   GlobalExceptionHandler            │
│   • Catches exception               │
│   • Logs error                      │
│   • Creates error response          │
└──────────────┬──────────────────────┘
              │
              ▼
┌─────────────────────────────────────┐
│   Error Response                    │
│   {                                 │
│     "status": "ERROR",              │
│     "message": "Error description"  │
│   }                                 │
└─────────────────────────────────────┘
```

---

## Domain-Aware Features

### 10 Domain-Aware Features Implemented

1. **Smart Signal Filtering**: Filters expected values (primaryKey = -1)
2. **Retry Loop Detection**: Detects repeated errors
3. **Async Workflow Awareness**: Recognizes workflow markers
4. **External System Classification**: Identifies external system failures
5. **Correlation Grouping**: Groups by orderId/activityId
6. **Confidence-Based Analysis**: Causes with confidence levels
7. **False Positive Suppression**: Suppresses alerts for transient errors
8. **Dual Severity**: Technical vs functional severity
9. **Action-Oriented Recommendations**: WHO should do WHAT
10. **Structured Incident Reports**: Comprehensive report template

---

## Summary

The Log Diagnosis Tool is a **layered Spring Boot application** that:

1. **Receives** log content via REST API or Web UI
2. **Parses** logs (JSON or plain text)
3. **Analyzes** using pattern matching and domain-aware logic
4. **Enhances** with AI-powered diagnosis (optional)
5. **Groups** errors by correlation for unified analysis
6. **Formats** results into structured reports
7. **Returns** comprehensive analysis with actionable recommendations

The architecture is **modular**, **extensible**, and **maintainable**, with clear separation of concerns and well-defined data flow.

