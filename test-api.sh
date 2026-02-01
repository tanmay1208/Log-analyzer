#!/bin/bash
# Log Diagnosis Tool - API Test Script (for Linux/Mac)

echo "=== Testing Log Diagnosis Tool ==="

# Test 1: Health Check
echo -e "\n1. Testing Health Endpoint..."
curl -X GET http://localhost:8080/api/diagnosis/health

# Test 2: Simple Error Analysis
echo -e "\n2. Testing Simple Error Analysis..."
curl -X POST http://localhost:8080/api/diagnosis/analyze \
  -H "Content-Type: application/json" \
  -d '{
    "logs": "ERROR: BeanCreationException: Error creating bean with name '\''userService'\'': Injection of autowired dependencies failed"
  }'

# Test 3: NullPointerException
echo -e "\n3. Testing NullPointerException..."
curl -X POST http://localhost:8080/api/diagnosis/analyze \
  -H "Content-Type: application/json" \
  -d '{
    "logs": "java.lang.NullPointerException\n    at com.example.Service.processData(Service.java:45)\n    at com.example.Controller.handleRequest(Controller.java:23)"
  }'

# Test 4: Database Connection Error
echo -e "\n4. Testing Database Connection Error..."
curl -X POST http://localhost:8080/api/diagnosis/analyze \
  -H "Content-Type: application/json" \
  -d '{
    "logs": "ERROR: org.springframework.jdbc.CannotGetJdbcConnectionException: Could not get JDBC Connection",
    "serviceName": "user-service",
    "environment": "dev"
  }'

echo -e "\n=== Test Complete ==="

