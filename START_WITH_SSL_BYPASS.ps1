# Start Spring Boot application with SSL verification disabled
# This is for DEVELOPMENT ONLY - NOT for production!

Write-Host "Starting Log Diagnosis Tool with SSL bypass..." -ForegroundColor Yellow
Write-Host "WARNING: SSL verification is disabled for development only!" -ForegroundColor Red

# Set JVM arguments to disable SSL verification
$env:MAVEN_OPTS = "-Djavax.net.ssl.trustStore= -Djavax.net.ssl.trustStorePassword= -Dcom.sun.net.ssl.checkRevocation=false"

# Check if API key is set
if (-not $env:OPENAI_API_KEY) {
    Write-Host "ERROR: OPENAI_API_KEY environment variable is not set!" -ForegroundColor Red
    Write-Host "Please set it first: `$env:OPENAI_API_KEY='sk-your-key-here'" -ForegroundColor Yellow
    exit 1
}

# Start the application
mvn spring-boot:run

