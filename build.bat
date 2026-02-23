@echo off
REM ========================================
REM Build Script for Nginx Proxy Project
REM ========================================

echo.
echo ========================================
echo   Building Nginx Proxy Project
echo ========================================
echo.

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not installed!
    echo Please install Node.js from https://nodejs.org/
    exit /b 1
)

echo [1/3] Building Frontend...
echo.

cd frontend
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Frontend directory not found!
    exit /b 1
)

REM Check if node_modules exists
if not exist "node_modules" (
    echo Installing frontend dependencies...
    call npm install
    if %ERRORLEVEL% NEQ 0 (
        echo [ERROR] Failed to install frontend dependencies!
        cd ..
        exit /b 1
    )
)

REM Build Quasar SPA
echo Building Quasar SPA...
call npm run build
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Frontend build failed!
    cd ..
    exit /b 1
)

cd ..
echo [SUCCESS] Frontend built successfully!
echo.

echo [2/3] Building Docker Images...
echo.

docker-compose build
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Docker build failed!
    exit /b 1
)

echo [SUCCESS] Docker images built successfully!
echo.

echo ========================================
echo   Build Completed Successfully!
echo ========================================
echo.
echo Next steps:
echo   - Run 'deploy.bat' to start the application
echo   - Or run 'docker-compose up -d' manually
echo.
