#!/bin/bash
# ========================================
# Build Script for Nginx Proxy Project
# ========================================

set -e  # Exit on error

echo ""
echo "========================================"
echo "  Building Nginx Proxy Project"
echo "========================================"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "[ERROR] Node.js is not installed!"
    echo "Please install Node.js from https://nodejs.org/"
    exit 1
fi

echo "[1/3] Building Frontend..."
echo ""

cd frontend || {
    echo "[ERROR] Frontend directory not found!"
    exit 1
}

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "Installing frontend dependencies..."
    npm install || {
        echo "[ERROR] Failed to install frontend dependencies!"
        cd ..
        exit 1
    }
fi

# Build Quasar SPA
echo "Building Quasar SPA..."
npm run build || {
    echo "[ERROR] Frontend build failed!"
    cd ..
    exit 1
}

cd ..
echo "[SUCCESS] Frontend built successfully!"
echo ""

echo "[2/3] Building Docker Images..."
echo ""

docker-compose build || {
    echo "[ERROR] Docker build failed!"
    exit 1
}

echo "[SUCCESS] Docker images built successfully!"
echo ""

echo "========================================"
echo "  Build Completed Successfully!"
echo "========================================"
echo ""
echo "Next steps:"
echo "  - Run './deploy.sh' to start the application"
echo "  - Or run 'docker-compose up -d' manually"
echo ""
