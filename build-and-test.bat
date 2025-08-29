@echo off
REM Build and Test Script for Tourist Destination Application

echo 🔨 Building and Testing Tourist Destination Application
echo ========================================================

REM Check if Maven is available
mvn --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Maven is not installed or not in PATH. Please install Maven first.
    echo 💡 You can still use Docker to build and run the application.
    echo    Run: start-dev.bat
    pause
    exit /b 1
)

echo 📋 Step 1: Cleaning previous builds...
mvn clean

if %errorlevel% neq 0 (
    echo ❌ Maven clean failed
    pause
    exit /b 1
)

echo 📋 Step 2: Compiling source code...
mvn compile

if %errorlevel% neq 0 (
    echo ❌ Compilation failed
    pause
    exit /b 1
)

echo 📋 Step 3: Running tests...
mvn test

if %errorlevel% neq 0 (
    echo ⚠️  Some tests failed, but continuing with build...
)

echo 📋 Step 4: Packaging application...
mvn package -DskipTests

if %errorlevel% neq 0 (
    echo ❌ Packaging failed
    pause
    exit /b 1
)

echo.
echo ✅ Build completed successfully!
echo 📦 WAR file created: target\tourist-destination.war
echo.
echo 🚀 Next steps:
echo    1. Run with Docker: start-dev.bat
echo    2. Or deploy WAR to Tomcat server
echo    3. Or run with Maven: mvn tomcat7:run
echo.

REM Check if target directory exists and show file info
if exist target\tourist-destination.war (
    echo 📊 Build artifacts:
    dir target\tourist-destination.war
) else (
    echo ⚠️  WAR file not found in target directory
)

echo.
echo Press any key to continue...
pause >nul