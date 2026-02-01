# Log Diagnosis Tool - Required Files Guide

This document lists all the files you need to create for your Spring Boot log analyzer project.

## 📁 Project Structure Overview

```
log-diagnosis-tool/
├── pom.xml                          ✅ (Already created)
├── .gitignore                       ⚠️ (Need to create)
├── README.md                        ⚠️ (Need to create)
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/ziggo/diagnosis/
│   │   │       ├── LogDiagnosisApplication.java          ⚠️ (Main class)
│   │   │       ├── controller/
│   │   │       │   └── LogAnalysisController.java        ⚠️ (REST endpoints)
│   │   │       ├── model/
│   │   │       │   ├── LogAnalysisRequest.java           ⚠️ (Request DTO)
│   │   │       │   ├── LogAnalysisResponse.java          ⚠️ (Response DTO)
│   │   │       │   └── DiagnosisResult.java              ⚠️ (Result model)
│   │   │       ├── service/
│   │   │       │   ├── LogAnalysisService.java           ⚠️ (Business logic)
│   │   │       │   └── AIDiagnosisService.java            ⚠️ (OpenAI integration)
│   │   │       └── util/
│   │   │           ├── LogParser.java                    ⚠️ (Log parsing utilities)
│   │   │           └── LogPatternMatcher.java             ⚠️ (Pattern matching)
│   │   └── resources/
│   │       ├── application.properties                     ⚠️ (Configuration)
│   │       └── application.yml                            ⚠️ (Alternative config)
│   └── test/
│       └── java/
│           └── com/ziggo/diagnosis/
│               └── (Test files)                           ⚠️ (Optional but recommended)
```

---

## 📄 File Descriptions

### 1. **Configuration Files**

#### `.gitignore`
**Purpose**: Excludes files from version control (build artifacts, IDE files, etc.)
**Location**: Root directory
**Why needed**: Prevents committing unnecessary files like `target/`, `.class`, IDE configs

#### `src/main/resources/application.properties` OR `application.yml`
**Purpose**: Spring Boot configuration file
**Location**: `src/main/resources/`
**Why needed**: 
- Configure server port, context path
- Store OpenAI API key (use environment variables for security)
- Configure logging levels
- Set application properties

**Key configurations needed**:
- `server.port=8080`
- `openai.api.key=${OPENAI_API_KEY}` (from environment)
- `spring.application.name=log-diagnosis-tool`
- Logging configuration

---

### 2. **Main Application Class**

#### `LogDiagnosisApplication.java`
**Purpose**: Spring Boot main entry point
**Location**: `src/main/java/com/ziggo/diagnosis/`
**Why needed**: 
- Contains `@SpringBootApplication` annotation
- Contains `main()` method to start the application
- Enables auto-configuration and component scanning

**Key annotations**:
- `@SpringBootApplication`

---

### 3. **Controller Layer** (REST API)

#### `LogAnalysisController.java`
**Purpose**: REST API endpoints for log analysis
**Location**: `src/main/java/com/ziggo/diagnosis/controller/`
**Why needed**: 
- Exposes HTTP endpoints for clients
- Handles HTTP requests/responses
- Validates input
- Maps URLs to service methods

**Key annotations**:
- `@RestController`
- `@RequestMapping("/api/logs")`
- `@PostMapping("/analyze")`
- `@GetMapping("/health")`

**Endpoints typically needed**:
- `POST /api/logs/analyze` - Analyze log content
- `GET /api/logs/health` - Health check
- `POST /api/logs/diagnose` - Get AI diagnosis

---

### 4. **Model/DTO Layer**

#### `LogAnalysisRequest.java`
**Purpose**: Request data transfer object
**Location**: `src/main/java/com/ziggo/diagnosis/model/`
**Why needed**: 
- Validates incoming request data
- Encapsulates log content and parameters
- Uses validation annotations

**Key fields**:
- `logContent` (String) - The log text to analyze
- `logLevel` (String, optional) - Filter by log level
- `timeRange` (String, optional) - Time range filter

**Key annotations**:
- `@NotNull`, `@NotBlank` (validation)
- Lombok: `@Data`, `@NoArgsConstructor`, `@AllArgsConstructor`

#### `LogAnalysisResponse.java`
**Purpose**: Response data transfer object
**Location**: `src/main/java/com/ziggo/diagnosis/model/`
**Why needed**: 
- Standardizes API response format
- Contains analysis results
- Includes status and error messages

**Key fields**:
- `status` (String) - Success/Error
- `message` (String) - Response message
- `analysisResult` (DiagnosisResult) - Analysis data
- `timestamp` (LocalDateTime) - Response time

#### `DiagnosisResult.java`
**Purpose**: Detailed diagnosis result model
**Location**: `src/main/java/com/ziggo/diagnosis/model/`
**Why needed**: 
- Contains parsed log information
- Stores error patterns found
- Contains AI diagnosis summary
- Stores statistics (error count, warning count, etc.)

**Key fields**:
- `errorCount` (int)
- `warningCount` (int)
- `errorPatterns` (List<String>)
- `aiDiagnosis` (String) - OpenAI analysis
- `recommendations` (List<String>)
- `severity` (String) - Critical/High/Medium/Low

---

### 5. **Service Layer** (Business Logic)

#### `LogAnalysisService.java`
**Purpose**: Core business logic for log analysis
**Location**: `src/main/java/com/ziggo/diagnosis/service/`
**Why needed**: 
- Parses log content
- Extracts error patterns
- Calculates statistics
- Orchestrates analysis workflow
- Calls AI service for diagnosis

**Key methods**:
- `analyzeLogs(String logContent)` - Main analysis method
- `extractErrors(List<String> logLines)` - Extract errors
- `calculateStatistics(List<String> logLines)` - Calculate stats
- `identifyPatterns(List<String> logLines)` - Pattern matching

**Key annotations**:
- `@Service`
- `@Autowired` (for dependencies)

#### `AIDiagnosisService.java`
**Purpose**: Integration with OpenAI API
**Location**: `src/main/java/com/ziggo/diagnosis/service/`
**Why needed**: 
- Communicates with OpenAI API
- Sends log content for AI analysis
- Formats prompts for GPT
- Handles API errors and retries
- Caches results (optional)

**Key methods**:
- `getDiagnosis(String logContent)` - Get AI diagnosis
- `formatPrompt(String logContent)` - Format OpenAI prompt
- `parseAIResponse(String response)` - Parse AI response

**Key annotations**:
- `@Service`
- `@Value("${openai.api.key}")` - Inject API key from config

**Dependencies**:
- Uses `com.theokanning.openai-gpt3-java` library
- Requires OpenAI API key in configuration

---

### 6. **Utility Classes**

#### `LogParser.java`
**Purpose**: Utility methods for parsing log files
**Location**: `src/main/java/com/ziggo/diagnosis/util/`
**Why needed**: 
- Parses log lines
- Extracts timestamps
- Extracts log levels (INFO, ERROR, WARN, DEBUG)
- Extracts stack traces
- Formats log content

**Key methods**:
- `parseLogLines(String logContent)` - Split into lines
- `extractLogLevel(String line)` - Extract level
- `extractTimestamp(String line)` - Extract timestamp
- `isErrorLine(String line)` - Check if error
- `extractStackTrace(List<String> lines, int startIndex)` - Extract stack trace

**Key annotations**:
- `@Component` or `@UtilityClass` (Lombok)

#### `LogPatternMatcher.java`
**Purpose**: Pattern matching for common error patterns
**Location**: `src/main/java/com/ziggo/diagnosis/util/`
**Why needed**: 
- Matches common error patterns (NullPointerException, OutOfMemoryError, etc.)
- Identifies error types
- Extracts exception names
- Categorizes errors

**Key methods**:
- `matchErrorPattern(String line)` - Match error pattern
- `getExceptionType(String line)` - Get exception type
- `isCriticalError(String line)` - Check if critical
- `categorizeError(String error)` - Categorize error

**Key annotations**:
- `@Component` or `@UtilityClass` (Lombok)

---

### 7. **Exception Handling** (Recommended)

#### `GlobalExceptionHandler.java`
**Purpose**: Centralized exception handling
**Location**: `src/main/java/com/ziggo/diagnosis/controller/` or separate `exception/` package
**Why needed**: 
- Handles all exceptions globally
- Returns consistent error responses
- Logs errors properly
- Handles validation errors

**Key annotations**:
- `@ControllerAdvice`
- `@ExceptionHandler`

---

### 8. **Documentation**

#### `README.md`
**Purpose**: Project documentation
**Location**: Root directory
**Why needed**: 
- Explains what the project does
- Setup instructions
- API documentation
- Configuration guide
- Usage examples

**Should include**:
- Project description
- Prerequisites (Java 11, Maven)
- Installation steps
- Configuration (OpenAI API key setup)
- API endpoints documentation
- Example requests/responses
- Running the application

---

### 9. **Test Files** (Optional but Recommended)

#### Test classes in `src/test/java/`
**Purpose**: Unit and integration tests
**Location**: `src/test/java/com/ziggo/diagnosis/`
**Why needed**: 
- Ensures code quality
- Validates functionality
- Prevents regressions

**Test files needed**:
- `LogAnalysisServiceTest.java`
- `LogParserTest.java`
- `LogAnalysisControllerTest.java`
- `AIDiagnosisServiceTest.java` (with mocked OpenAI)

---

## 🔧 Additional Configuration (Optional but Recommended)

### 1. **Logging Configuration**
- `logback.xml` or `logback-spring.xml` in `src/main/resources/`
- Configure log levels, appenders, file logging

### 2. **Environment-Specific Configs**
- `application-dev.properties` - Development config
- `application-prod.properties` - Production config
- `application-test.properties` - Test config

### 3. **Docker Support** (Optional)
- `Dockerfile` - Containerize the application
- `docker-compose.yml` - Multi-container setup

### 4. **CI/CD** (Optional)
- `.github/workflows/ci.yml` - GitHub Actions
- Or Jenkinsfile, GitLab CI, etc.

---

## 🚀 Priority Order for Creation

### **Phase 1: Essential Files (Start Here)**
1. `.gitignore`
2. `application.properties` or `application.yml`
3. `LogDiagnosisApplication.java` (Main class)
4. `LogAnalysisController.java`
5. `LogAnalysisRequest.java`
6. `LogAnalysisResponse.java`
7. `DiagnosisResult.java`

### **Phase 2: Core Functionality**
8. `LogAnalysisService.java`
9. `AIDiagnosisService.java`
10. `LogParser.java`
11. `LogPatternMatcher.java`

### **Phase 3: Polish & Documentation**
12. `GlobalExceptionHandler.java`
13. `README.md`
14. Test files

---

## 📝 Notes

- **Security**: Never commit API keys. Use environment variables or Spring profiles.
- **Validation**: Use `@Valid` annotations in controllers for request validation.
- **Error Handling**: Implement proper exception handling from the start.
- **Logging**: Add proper logging using SLF4J/Logback (included in Spring Boot).
- **Testing**: Write tests as you develop, not after.

---

## 🔑 Environment Variables Needed

Create a `.env` file (and add to `.gitignore`) or set these in your system:
- `OPENAI_API_KEY` - Your OpenAI API key

---

This guide provides a complete foundation for your log analyzer project. Start with Phase 1 files to get a basic working application, then add Phase 2 and 3 files to complete the functionality.

