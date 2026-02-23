@echo off
REM ========================================
REM Status Check Script
REM ========================================

echo.
echo ========================================
echo   System Status Check
echo ========================================
echo.

echo [1/5] Container Status:
echo ----------------------------------------
docker-compose ps
echo.

echo [2/5] Nginx Configuration Test:
echo ----------------------------------------
docker-compose exec -T nginx nginx -t 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [WARNING] Nginx configuration test failed!
)
echo.

echo [3/5] Health Check Endpoint:
echo ----------------------------------------
curl -s http://localhost/health 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Health check endpoint not responding!
) else (
    echo.
)
echo.

echo [4/5] API Endpoint Test:
echo ----------------------------------------
curl -s -I http://localhost/api/tasks 2>nul | findstr "HTTP"
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] API endpoint not responding!
)
echo.

echo [5/5] Recent Logs (last 20 lines):
echo ----------------------------------------
docker-compose logs --tail=20
echo.

echo ========================================
echo   Status Check Complete
echo ========================================
echo.
echo For detailed logs: docker-compose logs -f
echo For specific service: docker-compose logs -f [nginx|backend]
echo.
