@echo off
chcp 65001 >nul
echo.
echo ========================================
echo   Adding Sample Data via Docker
echo ========================================
echo.

echo [1/3] Creating task: Student Info
docker exec proxy-backend sh -c "wget -O- --post-data='{\"title\":\"kittikorn chumaltsamee\",\"description\":\"Student ID: 660410305\"}' --header='Content-Type:application/json' http://localhost:3000/api/tasks"
echo.
echo.

echo [2/3] Creating task: Project Info
docker exec proxy-backend sh -c "wget -O- --post-data='{\"title\":\"Nginx Reverse Proxy Project\",\"description\":\"Full-stack web application\"}' --header='Content-Type:application/json' http://localhost:3000/api/tasks"
echo.
echo.

echo [3/3] Creating task: Tech Stack
docker exec proxy-backend sh -c "wget -O- --post-data='{\"title\":\"Technology Stack\",\"description\":\"Nginx + Express + Prisma + Quasar + Supabase\"}' --header='Content-Type:application/json' http://localhost:3000/api/tasks"
echo.
echo.

echo ========================================
echo   Fetching all tasks...
echo ========================================
docker exec proxy-backend wget -O- http://localhost:3000/api/tasks
echo.
echo.

echo ========================================
echo   Done! View at http://localhost
echo ========================================
pause
