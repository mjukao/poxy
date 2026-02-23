@echo off
REM ========================================
REM Comprehensive System Testing Script
REM ========================================

echo.
echo ========================================
echo   System Verification Tests
echo ========================================
echo.

echo [Test 1] Nginx Configuration Syntax
echo ----------------------------------------
docker exec proxy-nginx nginx -t
echo.

echo [Test 2] Container Status
echo ----------------------------------------
docker-compose ps
echo.

echo [Test 3] Health Check Endpoint
echo ----------------------------------------
powershell -Command "try { $r = Invoke-WebRequest -Uri 'http://localhost/health'; Write-Host 'Status:' $r.StatusCode; Write-Host 'Response:' $r.Content } catch { Write-Host 'Error:' $_.Exception.Message }"
echo.

echo [Test 4] API Demo Endpoint
echo ----------------------------------------
powershell -Command "try { $r = Invoke-WebRequest -Uri 'http://localhost/api/demo'; Write-Host 'Status:' $r.StatusCode; $r.Content } catch { Write-Host 'Error:' $_.Exception.Message }"
echo.

echo [Test 5] Frontend Access
echo ----------------------------------------
powershell -Command "try { $r = Invoke-WebRequest -Uri 'http://localhost/'; Write-Host 'Status:' $r.StatusCode; Write-Host 'Content-Type:' $r.Headers['Content-Type'] } catch { Write-Host 'Error:' $_.Exception.Message }"
echo.

echo [Test 6] Security Headers
echo ----------------------------------------
powershell -Command "try { $r = Invoke-WebRequest -Uri 'http://localhost/'; Write-Host 'X-Frame-Options:' $r.Headers['X-Frame-Options']; Write-Host 'X-Content-Type-Options:' $r.Headers['X-Content-Type-Options']; Write-Host 'X-XSS-Protection:' $r.Headers['X-XSS-Protection'] } catch { Write-Host 'Error:' $_.Exception.Message }"
echo.

echo [Test 7] Backend Internal Health
echo ----------------------------------------
docker exec proxy-backend wget -O- http://localhost:3000/api/demo
echo.

echo [Test 8] Network Configuration
echo ----------------------------------------
docker network ls | findstr app-network
echo.

echo ========================================
echo   Testing Complete
echo ========================================
echo.
pause
