# Database Schema Implementation - Summary

## ✅ Implementation Complete

I've successfully implemented a comprehensive database schema for storing analysis history. Here's what was created:

---

## 📦 What Was Added

### 1. **Dependencies** (`pom.xml`)
- ✅ Spring Data JPA (`spring-boot-starter-data-jpa`)
- ✅ H2 Database (file-based for persistence)

### 2. **Entity Classes** (3 entities)

#### `AnalysisHistory` - Main analysis record
- Stores complete analysis session data
- Fields: timestamp, service, environment, branch, error counts, severity, summary, AI diagnosis
- Relationships: One-to-many with ErrorDetail and IncidentAnalysisHistory
- Indexes: On `analyzed_at`, `service_name`, `environment`, `severity`

#### `ErrorDetail` - Individual error tracking
- Stores specific error/exception details
- Fields: error type, message, component, correlation ID, severity, timestamp
- Indexes: On `error_type`, `analysis_history_id`, `correlation_id`

#### `IncidentAnalysisHistory` - Domain-aware incidents
- Stores structured incident analysis data
- Fields: correlation IDs, failure classification, severity, retry info
- Indexes: On `correlation_id`, `failure_classification`

### 3. **Repository Interfaces** (3 repositories)
- `AnalysisHistoryRepository` - Main analysis queries
- `ErrorDetailRepository` - Error-specific queries
- `IncidentAnalysisHistoryRepository` - Incident queries

### 4. **Service Layer**
- `AnalysisHistoryService` - Handles saving and retrieving history
- Methods for trend analysis, recurring errors, component trends

### 5. **Database Configuration** (`application.properties`)
- H2 file-based database: `./data/log-diagnosis-db`
- H2 Console enabled at `/h2-console`
- Auto-update schema (`ddl-auto=update`)

### 6. **Integration**
- Updated `LogAnalysisService` to automatically save analysis results
- Non-blocking: Analysis continues even if history save fails

---

## 🗄️ Database Schema

### Table: `analysis_history`
```sql
CREATE TABLE analysis_history (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    analyzed_at TIMESTAMP NOT NULL,
    service_name VARCHAR(255),
    environment VARCHAR(50),
    branch VARCHAR(255),
    total_lines INT,
    error_count INT,
    warning_count INT,
    info_count INT,
    debug_count INT,
    severity VARCHAR(20),
    summary TEXT,
    ai_diagnosis_included BOOLEAN,
    ai_diagnosis TEXT,
    log_content_preview TEXT
);
```

### Table: `error_detail`
```sql
CREATE TABLE error_detail (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    analysis_history_id BIGINT NOT NULL,
    error_type VARCHAR(255) NOT NULL,
    error_message TEXT,
    component VARCHAR(255),
    correlation_id VARCHAR(255),
    occurred_at TIMESTAMP,
    severity VARCHAR(20),
    is_critical BOOLEAN,
    line_number INT,
    FOREIGN KEY (analysis_history_id) REFERENCES analysis_history(id)
);
```

### Table: `incident_analysis_history`
```sql
CREATE TABLE incident_analysis_history (
    id BIGINT PRIMARY KEY AUTO_INCREMENT,
    analysis_history_id BIGINT NOT NULL,
    correlation_id VARCHAR(255),
    activity_id VARCHAR(255),
    activity_name VARCHAR(255),
    plan_id VARCHAR(255),
    primary_component VARCHAR(255),
    failure_classification VARCHAR(255),
    technical_severity VARCHAR(20),
    functional_severity VARCHAR(20),
    retry_loop_detected BOOLEAN,
    retry_count INT,
    time_gap_minutes BIGINT,
    occurred_at TIMESTAMP,
    FOREIGN KEY (analysis_history_id) REFERENCES analysis_history(id)
);
```

---

## 🔍 Key Features

### 1. **Automatic History Saving**
Every analysis is automatically saved to the database when:
- Analysis completes successfully
- Error details are extracted
- Incident analyses are generated

### 2. **Query Capabilities**
- Get recent analyses (paginated)
- Filter by date range
- Filter by service/environment
- Get error trends by type/component
- Find recurring errors
- Get distinct services/error types

### 3. **Data Storage Strategy**
- **Full log content**: Stored as preview (first 1000 chars) to save space
- **Error details**: Full details stored for trend analysis
- **Incident data**: Complete structured data for correlation analysis

---

## 📊 Usage Examples

### Save Analysis (Automatic)
```java
// Already integrated - happens automatically in LogAnalysisService
// No code changes needed - every analysis is saved
```

### Query Recent Analyses
```java
Page<AnalysisHistory> recent = analysisHistoryService.getRecentAnalyses(
    PageRequest.of(0, 10)
);
```

### Get Error Trends
```java
LocalDateTime start = LocalDateTime.now().minusDays(7);
LocalDateTime end = LocalDateTime.now();
List<Object[]> trends = analysisHistoryService.getErrorTrends(start, end);
// Returns: [["NullPointerException", 45], ["SQLException", 30], ...]
```

### Find Recurring Errors
```java
List<Object[]> recurring = analysisHistoryService.getRecurringErrors(
    start, end, 5L  // Errors occurring 5+ times
);
```

---

## 🛠️ Database Access

### H2 Console (Development)
1. Start the application
2. Navigate to: `http://localhost:8080/h2-console`
3. JDBC URL: `jdbc:h2:file:./data/log-diagnosis-db`
4. Username: `sa`
5. Password: (empty)

### Database File Location
- Windows: `C:\Users\tanmaykh\.vscode\log-diagnosis-tool\data\log-diagnosis-db.mv.db`
- The database persists between application restarts

---

## 🚀 Next Steps

Now that the database schema is implemented, you can:

1. **Build Trend Analysis API** - Use the repositories to create trend endpoints
2. **Create History UI** - Display past analyses in the web interface
3. **Add Export Features** - Export historical data to CSV/PDF
4. **Implement Alerts** - Query database for threshold violations

---

## 📝 Notes

- **Database**: Currently using H2 (file-based). Can easily switch to PostgreSQL/MySQL later
- **Performance**: Indexes added for common query patterns
- **Storage**: Log content preview only (1000 chars) to prevent database bloat
- **Error Handling**: History save failures don't affect analysis results
- **Transactions**: All saves are transactional (rollback on error)

---

## ✅ Testing

To test the implementation:

1. **Run the application**:
   ```bash
   mvn spring-boot:run
   ```

2. **Perform an analysis** (via UI or API)

3. **Check database**:
   - Access H2 Console: `http://localhost:8080/h2-console`
   - Query: `SELECT * FROM analysis_history ORDER BY analyzed_at DESC`

4. **Verify data**:
   - Check `analysis_history` table has new records
   - Check `error_detail` table has error records
   - Check `incident_analysis_history` if incidents were detected

---

## 🎯 Benefits

1. **Historical Tracking** - All analyses are saved automatically
2. **Trend Analysis** - Query data to identify patterns over time
3. **Recurring Error Detection** - Find errors that keep coming back
4. **Component Health** - Track errors by service/component
5. **Data-Driven Decisions** - Make fixes based on historical data

The database schema is now ready for trend analysis features!

