@echo off
REM ========================================
REM Fix Database and Add Sample Data
REM ========================================

echo.
echo ========================================
echo   Step 1: Creating Database Table
echo ========================================
echo.

echo Running Prisma db push...
docker exec proxy-backend npx prisma db push --accept-data-loss

echo.
echo ========================================
echo   Step 2: Adding Sample Data
echo ========================================
echo.

echo [1/3] Adding: นาย ภาคิน อินแถลง
docker exec proxy-backend wget -qO- --post-data="{\"title\":\"นาย ภาคิน อินแถลง\",\"description\":\"รหัสนักศึกษา: 6604101365\"}" --header="Content-Type: application/json" http://localhost:3000/api/tasks
echo.
echo.

echo [2/3] Adding: Nginx Reverse Proxy Project
docker exec proxy-backend wget -qO- --post-data="{\"title\":\"Nginx Reverse Proxy Project\",\"description\":\"Full-stack application with Nginx, Express, Prisma, and Quasar\"}" --header="Content-Type: application/json" http://localhost:3000/api/tasks
echo.
echo.

echo [3/3] Adding: Technology Stack
docker exec proxy-backend wget -qO- --post-data="{\"title\":\"Technology Stack\",\"description\":\"Frontend: Quasar (Vue 3), Backend: Express + TypeScript + Prisma, Database: Supabase PostgreSQL, Proxy: Nginx\"}" --header="Content-Type: application/json" http://localhost:3000/api/tasks
echo.
echo.

echo ========================================
echo   Step 3: Verifying Data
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
echo Click "RELOAD TASKS" to see data
echo.

pause
