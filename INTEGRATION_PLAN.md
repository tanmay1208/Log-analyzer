# Plan: Integrate Internal AI Framework API

## Overview
Replace OpenAI direct API calls with internal AI framework API (`https://ai-framework1:8085/api/v1/call_llm`)

---

## Changes Summary

### 1. **Modify `AIDiagnosisService.java`**
   - **Remove:** OpenAI library dependencies (`OpenAiService`, `ChatCompletionRequest`, etc.)
   - **Add:** Spring `RestTemplate` or `WebClient` for HTTP calls
   - **Change:** Replace `createChatCompletion()` with HTTP POST to internal API
   - **Update:** Configuration properties to use internal API settings

### 2. **Update `application.properties`**
   - **Add:** Internal AI framework configuration:
     - `ai.framework.url=https://ai-framework1:8085/api/v1/call_llm`
     - `ai.framework.api-key=eae40b7b-6ea2-46b8-ae70-0d3d25da6eec`
     - `ai.framework.effective-caller=harjeesi@amdocs.com`
     - `ai.framework.model=gpt-4.1`
   - **Keep:** Existing properties for backward compatibility (or remove if not needed)

### 3. **Create DTOs for Internal API**
   - **New File:** `src/main/java/com/ziggo/diagnosis/model/AIFrameworkRequest.java`
     - Fields: `llm_model`, `messages` (array with `role` and `content`)
   - **New File:** `src/main/java/com/ziggo/diagnosis/model/AIFrameworkResponse.java`
     - Fields: `message`, `input_tokens`, `output_tokens`, `cost`, `duration_ms`

### 4. **Update `pom.xml` (Optional)**
   - **Option A:** Remove OpenAI dependency (if not needed elsewhere)
   - **Option B:** Keep it commented for future use
   - **Note:** Spring Web already includes `RestTemplate`, so no new dependency needed

### 5. **Update Error Messages & Logging**
   - Change log messages from "OpenAI" to "AI Framework" or "Internal AI"
   - Update exception messages accordingly

---

## Detailed Code Changes

### File 1: `src/main/java/com/ziggo/diagnosis/service/AIDiagnosisService.java`

**Current Implementation:**
- Uses `OpenAiService` from `com.theokanning.openai-gpt3-java`
- Calls `openAiService.createChatCompletion(request)`

**New Implementation:**
- Use Spring `RestTemplate` to make HTTP POST request
- Build request body matching internal API format:
  ```json
  {
    "llm_model": "gpt-4.1",
    "messages": [
      {
        "role": "user",
        "content": "formatted prompt with log content"
      }
    ]
  }
  ```
- Set headers:
  - `Content-Type: application/json`
  - `X-Effective-Caller: {configured email}`
  - `API-Key: {configured api key}`
- Parse response to extract `message` field

**Key Changes:**
- Remove imports: `com.theokanning.openai.*`
- Add imports: `org.springframework.web.client.RestTemplate`, Jackson annotations
- Replace `@PostConstruct init()` method (no longer need to initialize `OpenAiService`)
- Rewrite `getDiagnosis()` method to use HTTP call
- Update error handling for HTTP exceptions

---

### File 2: `src/main/resources/application.properties`

**Add New Properties:**
```properties
# Internal AI Framework Configuration
ai.framework.url=https://ai-framework1:8085/api/v1/call_llm
ai.framework.api-key=${AI_FRAMEWORK_API_KEY:eae40b7b-6ea2-46b8-ae70-0d3d25da6eec}
ai.framework.effective-caller=${AI_FRAMEWORK_CALLER:harjeesi@amdocs.com}
ai.framework.model=${AI_FRAMEWORK_MODEL:gpt-4.1}
```

**Keep or Remove:**
- `openai.api.key` - Can be removed or kept for reference
- `openai.model` - Can be removed or kept for reference

---

### File 3: `src/main/java/com/ziggo/diagnosis/model/AIFrameworkRequest.java` (NEW)

```java
package com.ziggo.diagnosis.model;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AIFrameworkRequest {
    @JsonProperty("llm_model")
    private String llmModel;
    
    private List<Message> messages;
    
    @Data
    @Builder
    @NoArgsConstructor
    @AllArgsConstructor
    public static class Message {
        private String role;
        private String content;
    }
}
```

---

### File 4: `src/main/java/com/ziggo/diagnosis/model/AIFrameworkResponse.java` (NEW)

```java
package com.ziggo.diagnosis.model;

import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class AIFrameworkResponse {
    private String message;
    
    @JsonProperty("input_tokens")
    private Integer inputTokens;
    
    @JsonProperty("output_tokens")
    private Integer outputTokens;
    
    private Double cost;
    
    @JsonProperty("duration_ms")
    private Long durationMs;
}
```

---

### File 5: `pom.xml`

**Option A - Remove OpenAI Dependency:**
```xml
<!-- Remove this block -->
<!--
<dependency>
    <groupId>com.theokanning.openai-gpt3-java</groupId>
    <artifactId>service</artifactId>
    <version>0.12.0</version>
</dependency>
-->
```

**Option B - Keep for Future Use:**
- Leave as-is (doesn't hurt to keep it)

**Note:** Spring Boot Web starter already includes `RestTemplate`, so no new dependency needed.

---

## Implementation Flow

```
User Request
    ↓
LogAnalysisService.analyzeLogs()
    ↓
AIDiagnosisService.getDiagnosis(logContent)
    ↓
Build AIFrameworkRequest with:
  - llm_model: "gpt-4.1"
  - messages: [{"role": "user", "content": "formatted prompt"}]
    ↓
HTTP POST to https://ai-framework1:8085/api/v1/call_llm
  Headers:
    - Content-Type: application/json
    - X-Effective-Caller: harjeesi@amdocs.com
    - API-Key: eae40b7b-6ea2-46b8-ae70-0d3d25da6eec
    ↓
Receive AIFrameworkResponse
    ↓
Extract "message" field
    ↓
Return diagnosis string
```

---

## Benefits

1. **No SSL Issues:** Internal API already works (we tested it)
2. **No External Dependencies:** No need for OpenAI API key
3. **Corporate Compliance:** Uses internal framework
4. **Better Control:** Internal API may have additional features/controls
5. **Cost Tracking:** Response includes cost information

---

## Testing After Changes

1. Build: `mvn clean install`
2. Run: `mvn spring-boot:run`
3. Test with curl:
   ```bash
   curl -X POST http://localhost:8080/api/analyze \
     -H "Content-Type: application/json" \
     -d '{"logContent": "ERROR: Connection timeout", "includeAIDiagnosis": true}'
   ```
4. Verify AI diagnosis is returned from internal framework

---

## Rollback Plan

If issues occur:
1. Keep backup of original `AIDiagnosisService.java`
2. Revert changes
3. Restore original `application.properties`
4. Rebuild and restart

---

## Files to Modify

1. ✅ `src/main/java/com/ziggo/diagnosis/service/AIDiagnosisService.java` - **MAJOR REWRITE**
2. ✅ `src/main/resources/application.properties` - **ADD NEW PROPERTIES**
3. ✅ `src/main/java/com/ziggo/diagnosis/model/AIFrameworkRequest.java` - **NEW FILE**
4. ✅ `src/main/java/com/ziggo/diagnosis/model/AIFrameworkResponse.java` - **NEW FILE**
5. ⚠️ `pom.xml` - **OPTIONAL** (remove OpenAI dependency)

---

## Notes

- The `LogAnalysisService` doesn't need changes - it already uses `AIDiagnosisService` interface
- The public method `getDiagnosis(String logContent)` signature stays the same
- No changes needed to controllers or other services
- Internal API format is simpler than OpenAI (no system messages, just user messages)

