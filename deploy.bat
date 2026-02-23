@echo off
REM ========================================
REM Deployment Script for Nginx Proxy Project
REM ========================================

echo.
echo ========================================
echo   Deploying Nginx Proxy Project
echo ========================================
echo.

echo [1/4] Stopping existing containers...
docker-compose down
echo.

echo [2/4] Building application...
call build.bat
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Build failed! Deployment aborted.
    exit /b 1
)
echo.

echo [3/4] Starting containers...
docker-compose up -d
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to start containers!
    exit /b 1
)
echo.

echo Waiting for services to start...
timeout /t 5 /nobreak >nul
echo.

echo [4/4] Checking container status...
docker-compose ps
echo.

echo ========================================
echo   Deployment Completed Successfully!
echo ========================================
echo.
echo Application is now running:
echo   - Frontend: http://localhost
echo   - API:      http://localhost/api/tasks
echo   - Health:   http://localhost/health
echo.
echo Useful commands:
echo   - View logs:    docker-compose logs -f
echo   - Stop:         docker-compose down
echo   - Status:       status.bat
echo.
