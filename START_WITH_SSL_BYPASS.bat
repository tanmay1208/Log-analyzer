@echo off
REM Start Spring Boot application with SSL verification disabled
REM This is for DEVELOPMENT ONLY - NOT for production!

echo Starting Log Diagnosis Tool with SSL bypass...
echo WARNING: SSL verification is disabled for development only!

REM Set JVM arguments to disable SSL verification
set MAVEN_OPTS=-Djavax.net.ssl.trustStore= -Djavax.net.ssl.trustStorePassword= -Dcom.sun.net.ssl.checkRevocation=false

REM Make sure API key is set
if "%OPENAI_API_KEY%"=="" (
    echo ERROR: OPENAI_API_KEY environment variable is not set!
    echo Please set it first: set OPENAI_API_KEY=sk-your-key-here
    pause
    exit /b 1
)

REM Start the application
mvn spring-boot:run

pause

