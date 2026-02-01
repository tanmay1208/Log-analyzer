# Log Diagnosis Tool - API Test Script
# This script tests the AI analysis endpoint

Write-Host "=== Testing Log Diagnosis Tool ===" -ForegroundColor Green

# Test 1: Health Check
Write-Host "`n1. Testing Health Endpoint..." -ForegroundColor Yellow
curl -X GET http://localhost:8080/api/diagnosis/health

# Test 2: Simple Error Analysis
Write-Host "`n2. Testing Simple Error Analysis..." -ForegroundColor Yellow
$body = @{
    logs = "ERROR: BeanCreationException: Error creating bean with name 'userService': Injection of autowired dependencies failed; nested exception is org.springframework.beans.factory.BeanCreationException: Could not autowire field: private com.example.UserRepository com.example.UserService.userRepository; nested exception is org.springframework.beans.factory.NoSuchBeanDefinitionException: No qualifying bean of type [com.example.UserRepository] found for dependency"
} | ConvertTo-Json

curl -X POST http://localhost:8080/api/diagnosis/analyze `
  -H "Content-Type: application/json" `
  -d $body

# Test 3: NullPointerException
Write-Host "`n3. Testing NullPointerException..." -ForegroundColor Yellow
$body2 = @{
    logs = "java.lang.NullPointerException
    at com.example.Service.processData(Service.java:45)
    at com.example.Controller.handleRequest(Controller.java:23)
    at sun.reflect.NativeMethodAccessorImpl.invoke0(Native Method)"
} | ConvertTo-Json

curl -X POST http://localhost:8080/api/diagnosis/analyze `
  -H "Content-Type: application/json" `
  -d $body2

# Test 4: Database Connection Error
Write-Host "`n4. Testing Database Connection Error..." -ForegroundColor Yellow
$body3 = @{
    logs = "ERROR: org.springframework.jdbc.CannotGetJdbcConnectionException: Could not get JDBC Connection; nested exception is java.sql.SQLException: Connection refused. Check that the hostname and port are correct and that the postmaster is accepting TCP/IP connections."
    serviceName = "user-service"
    environment = "dev"
} | ConvertTo-Json

curl -X POST http://localhost:8080/api/diagnosis/analyze `
  -H "Content-Type: application/json" `
  -d $body3

Write-Host "`n=== Test Complete ===" -ForegroundColor Green

