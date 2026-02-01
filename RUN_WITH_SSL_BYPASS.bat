@echo off
REM Run Spring Boot application with SSL verification disabled via JVM arguments

echo Starting Log Diagnosis Tool with SSL bypass...
echo WARNING: SSL verification is disabled for development only!

REM Set JVM arguments to disable SSL verification
set MAVEN_OPTS=-Djavax.net.ssl.trustStore= -Djavax.net.ssl.trustStorePassword= -Dcom.sun.net.ssl.checkRevocation=false -Dtrust_all_cert=true

REM Check if API key is set
if "%OPENAI_API_KEY%"=="" (
    echo WARNING: OPENAI_API_KEY environment variable is not set!
    echo AI diagnosis will not work without it.
    echo.
)

REM Start the application
call mvn spring-boot:run

pause

