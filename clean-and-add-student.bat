@echo off
REM ========================================
REM Clean Database and Add Student Data Only
REM ========================================

echo.
echo ========================================
echo   Cleaning Database
echo ========================================
echo.

echo Fetching all tasks to get IDs...
docker exec proxy-backend wget -qO- http://localhost:3000/api/tasks > tasks.json

echo.
echo Deleting all tasks except student data...
echo (This will be done manually via Supabase Dashboard)
echo.

echo ========================================
echo   Adding Student Data Only
echo ========================================
echo.

echo Adding: นาย กิตติกร ชุ่มรัศมี
docker exec proxy-backend wget -qO- --post-data="{\"title\":\"นาย กิตติกร ชุ่มรัศมี\",\"description\":\"รหัสนักศึกษา: 6604101365\"}" --header="Content-Type: application/json" http://localhost:3000/api/tasks
echo.
echo.

echo ========================================
echo   Verifying Data
echo ========================================
echo.

docker exec proxy-backend wget -qO- http://localhost:3000/api/tasks
echo.
echo.

echo ========================================
echo   DONE!
echo ========================================
echo.
echo Open browser: http://localhost
echo Should see only student data
echo.

pause
