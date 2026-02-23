@echo off
REM ========================================
REM Production Deployment Script
REM ========================================

echo.
echo ========================================
echo   PRODUCTION DEPLOYMENT
echo ========================================
echo.
echo WARNING: This will deploy to PRODUCTION!
echo.
echo This will:
echo   - Apply resource limits
echo   - Use production environment variables
echo   - Enable production optimizations
echo.
set /p confirm="Are you sure you want to continue? (yes/no): "

if /i not "%confirm%"=="yes" (
    echo.
    echo Deployment cancelled.
    exit /b 0
)

echo.
echo [1/4] Stopping existing containers...
docker-compose -f docker-compose.yml -f docker-compose.prod.yml down
echo.

echo [2/4] Building application...
call build.bat
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Build failed! Deployment aborted.
    exit /b 1
)
echo.

echo [3/4] Starting containers with production configuration...
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Failed to start containers!
    exit /b 1
)
echo.

echo Waiting for services to start...
timeout /t 10 /nobreak >nul
echo.

echo [4/4] Checking container status...
docker-compose -f docker-compose.yml -f docker-compose.prod.yml ps
echo.

echo ========================================
echo   Production Deployment Completed!
echo ========================================
echo.
echo Application is running in PRODUCTION mode:
echo   - Frontend: http://localhost
echo   - API:      http://localhost/api/tasks
echo   - Health:   http://localhost/health
echo.
echo Resource limits applied:
echo   - Nginx:  CPU 0.5, Memory 512MB
echo   - Backend: CPU 1.0, Memory 1GB
echo.
echo Monitor logs: docker-compose -f docker-compose.yml -f docker-compose.prod.yml logs -f
echo.
