#!/bin/bash
# ========================================
# Deployment Script for Nginx Proxy Project
# ========================================

set -e  # Exit on error

echo ""
echo "========================================"
echo "  Deploying Nginx Proxy Project"
echo "========================================"
echo ""

echo "[1/4] Stopping existing containers..."
docker-compose down
echo ""

echo "[2/4] Building application..."
./build.sh || {
    echo "[ERROR] Build failed! Deployment aborted."
    exit 1
}
echo ""

echo "[3/4] Starting containers..."
docker-compose up -d || {
    echo "[ERROR] Failed to start containers!"
    exit 1
}
echo ""

echo "Waiting for services to start..."
sleep 5
echo ""

echo "[4/4] Checking container status..."
docker-compose ps
echo ""

echo "========================================"
echo "  Deployment Completed Successfully!"
echo "========================================"
echo ""
echo "Application is now running:"
echo "  - Frontend: http://localhost"
echo "  - API:      http://localhost/api/tasks"
echo "  - Health:   http://localhost/health"
echo ""
echo "Useful commands:"
echo "  - View logs:    docker-compose logs -f"
echo "  - Stop:         docker-compose down"
echo "  - Status:       ./status.sh"
echo ""
