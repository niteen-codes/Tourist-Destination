@echo off
REM Project Status Check Script

echo 🔍 Tourist Destination Application - Status Check
echo ==================================================

echo.
echo 📋 Checking Project Structure...
echo --------------------------------

REM Check essential files
echo Checking essential files:
if exist pom.xml (echo ✅ pom.xml) else (echo ❌ pom.xml - MISSING)
if exist Dockerfile (echo ✅ Dockerfile) else (echo ❌ Dockerfile - MISSING)
if exist docker-compose.yml (echo ✅ docker-compose.yml) else (echo ❌ docker-compose.yml - MISSING)
if exist docker-compose.dev.yml (echo ✅ docker-compose.dev.yml) else (echo ❌ docker-compose.dev.yml - MISSING)
if exist README.md (echo ✅ README.md) else (echo ❌ README.md - MISSING)
if exist .env.example (echo ✅ .env.example) else (echo ❌ .env.example - MISSING)

echo.
echo Checking source directories:
if exist src\main\java (echo ✅ src\main\java) else (echo ❌ src\main\java - MISSING)
if exist src\main\webapp (echo ✅ src\main\webapp) else (echo ❌ src\main\webapp - MISSING)
if exist src\main\resources (echo ✅ src\main\resources) else (echo ❌ src\main\resources - MISSING)

echo.
echo Checking configuration files:
if exist src\main\resources\application.properties (echo ✅ application.properties) else (echo ❌ application.properties - MISSING)
if exist src\main\resources\database.properties (echo ✅ database.properties) else (echo ❌ database.properties - MISSING)
if exist src\main\webapp\WEB-INF\web.xml (echo ✅ web.xml) else (echo ❌ web.xml - MISSING)

echo.
echo Checking database files:
if exist database\init\01-create-tables.sql (echo ✅ Database init script) else (echo ❌ Database init script - MISSING)

echo.
echo 🐳 Checking Docker Status...
echo ----------------------------
docker --version 2>nul
if %errorlevel% equ 0 (
    echo ✅ Docker is installed
    docker info >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✅ Docker is running
    ) else (
        echo ❌ Docker is not running
    )
) else (
    echo ❌ Docker is not installed
)

docker-compose --version 2>nul
if %errorlevel% equ 0 (
    echo ✅ Docker Compose is installed
) else (
    echo ❌ Docker Compose is not installed
)

echo.
echo 🔧 Checking Development Tools...
echo --------------------------------
java -version 2>nul
if %errorlevel% equ 0 (
    echo ✅ Java is installed
) else (
    echo ❌ Java is not installed or not in PATH
)

mvn --version 2>nul
if %errorlevel% equ 0 (
    echo ✅ Maven is installed
) else (
    echo ❌ Maven is not installed or not in PATH
)

echo.
echo 🌐 Checking Application Status...
echo --------------------------------

REM Check if containers are running
docker-compose -f docker-compose.dev.yml ps 2>nul | findstr "tourist" >nul
if %errorlevel% equ 0 (
    echo ✅ Development containers are running
    echo.
    echo 📊 Container Status:
    docker-compose -f docker-compose.dev.yml ps
) else (
    echo ❌ Development containers are not running
)

echo.
REM Try to check health endpoint
curl -f http://localhost:8081/tourist-destination/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Application health check passed
    echo 🌐 Application is accessible at: http://localhost:8081/tourist-destination
) else (
    curl -f http://localhost:8080/tourist-destination/health >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✅ Production application health check passed
        echo 🌐 Application is accessible at: http://localhost:8080/tourist-destination
    ) else (
        echo ❌ Application health check failed
        echo 💡 Try running: start-dev.bat
    )
)

echo.
echo 📁 Checking Directory Structure...
echo ----------------------------------
if exist logs (echo ✅ logs/) else (echo ❌ logs/ - will be created on startup)
if exist uploads (echo ✅ uploads/) else (echo ❌ uploads/ - will be created on startup)
if exist nginx\logs (echo ✅ nginx/logs/) else (echo ❌ nginx/logs/ - will be created on startup)
if exist nginx\ssl (echo ✅ nginx/ssl/) else (echo ❌ nginx/ssl/ - will be created on startup)

echo.
echo 🎯 Quick Start Recommendations...
echo ---------------------------------
if not exist .env (
    echo 💡 Create .env file: copy .env.example .env
)

docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo 💡 Start Docker Desktop
)

curl -f http://localhost:8081/tourist-destination/health >nul 2>&1
if %errorlevel% neq 0 (
    echo 💡 Start development environment: start-dev.bat
)

echo.
echo 📚 Available Scripts:
echo ---------------------
echo   start-dev.bat      - Start development environment
echo   start-prod.bat     - Start production environment  
echo   build-and-test.bat - Build and test with Maven
echo   check-status.bat   - This status check script
echo.

echo Status check completed!
echo.
pause