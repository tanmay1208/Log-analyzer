# Log Diagnosis Tool

AI-powered log analysis and error diagnosis tool for developers.

## Quick Start

### 1. Build the Project
```bash
cd C:\Users\tanmaykh\.vscode\log-diagnosis-tool
mvn clean install
```

### 2. Run the Application
```bash
mvn spring-boot:run
```

Or set OpenAI API key and run:
```bash
set OPENAI_API_KEY=your-api-key-here
mvn spring-boot:run
```

### 3. Test the API

#### Using curl (PowerShell):
```powershell
curl -X POST http://localhost:8080/api/diagnosis/analyze `
  -H "Content-Type: application/json" `
  -d '{\"logs\": \"ERROR: BeanCreationException: Error creating bean...\"}'
```

#### Using curl (Command Prompt):
```cmd
curl -X POST http://localhost:8080/api/diagnosis/analyze -H "Content-Type: application/json" -d "{\"logs\": \"ERROR: BeanCreationException: Error creating bean...\"}"
```

## API Endpoints

### POST /api/diagnosis/analyze
Analyzes logs and returns diagnosis.

**Request Body:**
```json
{
  "logs": "Your log content here...",
  "serviceName": "optional-service-name",
  "environment": "dev"
}
```

**Response:**
```json
{
  "rootCause": "Description of root cause",
  "solution": "Step-by-step solution",
  "errorType": "ExceptionClass",
  "severity": "HIGH",
  "confidence": 0.92,
  "relatedErrors": ["Error1", "Error2"],
  "stackTrace": "Extracted stack trace",
  "normalizedLog": "Cleaned log content"
}
```

### GET /api/diagnosis/health
Health check endpoint.

## Configuration

Set OpenAI API key in `application.properties` or via environment variable:
```bash
set OPENAI_API_KEY=your-key-here
```
