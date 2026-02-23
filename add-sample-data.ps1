# PowerShell Script to Add Sample Data
# ========================================

Write-Host ""
Write-Host "========================================"
Write-Host "  Adding Sample Data to Database"
Write-Host "========================================"
Write-Host ""

# Task 1: 
Write-Host "[1/3] Creating Task: นาย กิตติกร ชุ่มรัศมี" -ForegroundColor Cyan

$body1 = @{
    title       = "นาย กิตติกร ชุ่มรัศมี"
    description = "รหัสนักศึกษา: 6604101305"
} | ConvertTo-Json

try {
    $response1 = Invoke-RestMethod -Uri "http://localhost/api/tasks" -Method Post -Body $body1 -ContentType "application/json"
    Write-Host "✓ Created successfully!" -ForegroundColor Green
    Write-Host ($response1 | ConvertTo-Json) -ForegroundColor Gray
}
catch {
    Write-Host "✗ Error: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""

# Task 2: Project Information
Write-Host "[2/3] Creating Task: Project Information" -ForegroundColor Cyan

$body2 = @{
    title       = "Nginx Reverse Proxy Project"
    description = "Full-stack application with Nginx, Express, Prisma, and Quasar"
} | ConvertTo-Json

try {
    $response2 = Invoke-RestMethod -Uri "http://localhost/api/tasks" -Method Post -Body $body2 -ContentType "application/json"
    Write-Host "✓ Created successfully!" -ForegroundColor Green
    Write-Host ($response2 | ConvertTo-Json) -ForegroundColor Gray
}
catch {
    Write-Host "✗ Error: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""

# Task 3: Technology Stack
Write-Host "[3/3] Creating Task: Technology Stack" -ForegroundColor Cyan

$body3 = @{
    title       = "Technology Stack"
    description = "Frontend: Quasar (Vue 3), Backend: Express + TypeScript + Prisma, Database: Supabase PostgreSQL, Proxy: Nginx"
} | ConvertTo-Json

try {
    $response3 = Invoke-RestMethod -Uri "http://localhost/api/tasks" -Method Post -Body $body3 -ContentType "application/json"
    Write-Host "✓ Created successfully!" -ForegroundColor Green
    Write-Host ($response3 | ConvertTo-Json) -ForegroundColor Gray
}
catch {
    Write-Host "✗ Error: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================"
Write-Host "  Checking All Tasks"
Write-Host "========================================"
Write-Host ""

try {
    $allTasks = Invoke-RestMethod -Uri "http://localhost/api/tasks" -Method Get
    Write-Host "Total tasks: $($allTasks.data.Count)" -ForegroundColor Green
    Write-Host ""
    
    foreach ($task in $allTasks.data) {
        Write-Host "- $($task.title)" -ForegroundColor Yellow
        Write-Host "  Description: $($task.description)" -ForegroundColor Gray
        Write-Host "  Created: $($task.createdAt)" -ForegroundColor Gray
        Write-Host ""
    }
}
catch {
    Write-Host "✗ Error fetching tasks: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "========================================"
Write-Host "  View tasks at: http://localhost"
Write-Host "  API endpoint: http://localhost/api/tasks"
Write-Host "========================================"
Write-Host ""

Read-Host "Press Enter to exit"
