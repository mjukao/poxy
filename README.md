# Nginx Reverse Proxy Server - Quick Start Guide

## 🚀 Overview

This project uses **Nginx as a reverse proxy** to provide a single entry point for both frontend and backend services. All requests go through Nginx on port 80, which routes them appropriately.

## 📊 Architecture

```
Browser (Port 80)
    ↓
Nginx Proxy
    ├── / → Frontend (Static Files)
    ├── /api/* → Backend API (Port 3000)
    └── /health → Health Check
```

## ⚡ Quick Start

### 1. Build and Deploy (One Command)

```batch
# Windows
deploy.bat

# Linux/Mac
./deploy.sh
```

This will:
- Build the Quasar frontend
- Build Docker images
- Start all containers
- Display service URLs

### 2. Access the Application

- **Frontend**: http://localhost
- **API**: http://localhost/api/tasks
- **Health Check**: http://localhost/health

## 🛠️ Available Scripts

### Build Scripts

```batch
# Build frontend and Docker images
build.bat        # Windows
./build.sh       # Linux/Mac
```

### Deployment Scripts

```batch
# Development deployment
deploy.bat       # Windows
./deploy.sh      # Linux/Mac

# Production deployment (with resource limits)
deploy-prod.bat  # Windows only
```

### Monitoring Scripts

```batch
# Check system status
status.bat       # Windows

# View logs
docker-compose logs -f

# View specific service logs
docker-compose logs -f nginx
docker-compose logs -f backend
```

## 🔧 Manual Commands

### Start Services

```batch
# Development
docker-compose up -d

# Production
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up -d

# Staging
docker-compose -f docker-compose.yml -f docker-compose.staging.yml up -d
```

### Stop Services

```batch
docker-compose down
```

### Rebuild Services

```batch
docker-compose build
docker-compose up -d
```

## 🧪 Testing

### Test Health Endpoint

```batch
curl http://localhost/health
```

Expected output:
```json
{"status":"ok","service":"nginx-proxy"}
```

### Test API Endpoint

```batch
curl http://localhost/api/tasks
```

### Test Nginx Configuration

```batch
docker-compose exec nginx nginx -t
```

### Performance Test

```batch
curl -w "@curl-format.txt" -o /dev/null -s http://localhost/api/tasks
```

## 📁 Project Structure

```
.
├── nginx/
│   ├── nginx.conf              # Main Nginx config
│   ├── conf.d/
│   │   ├── app.conf           # Application routing
│   │   └── ssl.conf.template  # SSL template
│   └── ssl/                   # SSL certificates (production)
├── frontend/
│   ├── dist/spa/              # Built frontend (served by Nginx)
│   └── .env                   # API_URL=/api
├── backend/
│   └── server.js              # Express API
├── docker-compose.yml         # Main Docker config
├── docker-compose.prod.yml    # Production overrides
├── docker-compose.staging.yml # Staging overrides
├── build.bat / build.sh       # Build scripts
├── deploy.bat / deploy.sh     # Deployment scripts
├── deploy-prod.bat            # Production deployment
└── status.bat                 # Status check script
```

## 🔐 Security Features

- **Security Headers**: X-Frame-Options, X-XSS-Protection, etc.
- **Request Limits**: Max body size 10MB
- **Backend Isolation**: Port 3000 not exposed to public
- **SSL/TLS Ready**: Template configuration included

## ⚙️ Configuration

### Environment Variables

**Frontend** (`frontend/.env`):
```bash
API_URL=/api
```

**Backend** (`backend/.env`):
```bash
DATABASE_URL=your_supabase_url
PORT=3000
NODE_ENV=production
```

### Resource Limits (Production)

- **Nginx**: CPU 0.5, Memory 512MB
- **Backend**: CPU 1.0, Memory 1GB

## 🐛 Troubleshooting

### Containers won't start

```batch
# Check logs
docker-compose logs

# Check specific service
docker-compose logs nginx
docker-compose logs backend
```

### Nginx configuration errors

```batch
# Test configuration
docker-compose exec nginx nginx -t

# Reload configuration
docker-compose restart nginx
```

### Frontend not loading

1. Ensure frontend is built: `cd frontend && npm run build`
2. Check if `frontend/dist/spa` directory exists
3. Restart nginx: `docker-compose restart nginx`

### API not responding

1. Check backend is running: `docker-compose ps`
2. Check backend logs: `docker-compose logs backend`
3. Test backend directly: `docker-compose exec backend wget -O- http://localhost:3000/api/demo`

### Port already in use

```batch
# Find process using port 80
netstat -ano | findstr :80

# Stop existing containers
docker-compose down
```

## 📚 Additional Documentation

- **Implementation Plan**: See `implementation_plan.md` in artifacts
- **Task Checklist**: See `task.md` in artifacts

## 🎯 Next Steps

1. **Test the deployment**: Run `deploy.bat` and verify all endpoints
2. **Configure SSL** (Production):
   - Obtain SSL certificates
   - Place in `nginx/ssl/` directory
   - Rename `ssl.conf.template` to `ssl.conf`
   - Redeploy
3. **Set up monitoring**: Configure log aggregation and alerting
4. **Performance tuning**: Adjust Nginx settings based on load

## 💡 Tips

- Use `status.bat` to quickly check system health
- Monitor logs with `docker-compose logs -f`
- For production, always use `deploy-prod.bat`
- Keep SSL certificates secure and never commit them to git

---

**Status**: ✅ Ready for deployment  
**Last Updated**: 2026-02-04
