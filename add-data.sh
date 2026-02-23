#!/bin/sh
# Script to add sample data via backend container

echo "Adding sample data..."

# Add student data
wget -qO- --post-data='{"title":"นาย กิตติกร ชุ่มรัศมี","description":"รหัสนักศึกษา: 6604101305"}' \
  --header='Content-Type: application/json' \
  http://localhost:3000/api/tasks

echo ""

# Add project info
wget -qO- --post-data='{"title":"Nginx Reverse Proxy Project","description":"Full-stack application with Nginx, Express, Prisma, and Quasar"}' \
  --header='Content-Type: application/json' \
  http://localhost:3000/api/tasks

echo ""

# Add tech stack
wget -qO- --post-data='{"title":"Technology Stack","description":"Frontend: Quasar (Vue 3), Backend: Express + TypeScript + Prisma, Database: Supabase PostgreSQL, Proxy: Nginx"}' \
  --header='Content-Type: application/json' \
  http://localhost:3000/api/tasks

echo ""
echo "Done! Checking all tasks..."
wget -qO- http://localhost:3000/api/tasks
