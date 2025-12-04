# Docker Deployment Guide

**Audience**: IT Admins, DevOps  
**Last Updated**: 2025-12-01

Complete guide for deploying Basix Foundations using Docker Compose.

## Overview

Basix Foundations uses Docker Compose to orchestrate all services:
- License Portal (Frontend + Backend)
- Braix (Frontend + Backend)
- theThinx
- PostgreSQL (shared)
- Redis (shared)
- TimescaleDB (analytics)
- Ollama (local AI models, optional)

## Prerequisites

- Docker 24.x or later
- Docker Compose V2 or later
- 8GB RAM minimum
- 50GB storage minimum

## Step 1: Prepare Server

```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Install Docker Compose
sudo apt install docker-compose-plugin -y

# Add user to docker group
sudo usermod -aG docker $USER
newgrp docker

# Verify installation
docker --version
docker compose version
```

## Step 2: Clone Repository

```bash
cd /opt
git clone <repository-url> basix-foundations
cd basix-foundations
```

## Step 3: Configure Environment

```bash
cd license-portal

# Copy environment template
cp .env.example .env

# Edit environment file
nano .env
```

### Critical Settings

```bash
# Application
APP_ENV=production
DEBUG=false

# Security (IMPORTANT: Generate strong keys!)
SECRET_KEY=<generate-with-openssl-rand-hex-32>
JWT_SECRET_KEY=<generate-with-openssl-rand-hex-32>
LICENSE_ENCRYPTION_KEY=<generate-with-openssl-rand-hex-32>

# Database
DATABASE_URL=postgresql+asyncpg://basix:STRONG_PASSWORD@postgres:5432/license_portal
ANALYTICS_DATABASE_URL=postgresql+asyncpg://analytics:STRONG_PASSWORD@timescaledb:5432/analytics

# Redis
REDIS_URL=redis://redis:6379/0

# Domain & URLs
PORTAL_URL=https://portal.yourdomain.com
API_URL=https://api.portal.yourdomain.com
ADMIN_URL=https://portal.yourdomain.com/admin

# Email (SMTP)
SMTP_HOST=smtp.example.com
SMTP_PORT=587
SMTP_USERNAME=your-username
SMTP_PASSWORD=your-password
SMTP_FROM_EMAIL=noreply@yourdomain.com

# Payment (ZarinPal)
ZARINPAL_MERCHANT_ID=your-merchant-id
ZARINPAL_SANDBOX=false  # Set to true for testing
ZARINPAL_CALLBACK_URL=https://portal.yourdomain.com/payment/callback
```

### Generate Security Keys

```bash
# Generate SECRET_KEY
openssl rand -hex 32

# Generate JWT_SECRET_KEY
openssl rand -hex 32

# Generate LICENSE_ENCRYPTION_KEY
openssl rand -hex 32
```

## Step 4: Generate RSA Keys (for License Signing)

```bash
cd license-portal/backend

# Create keys directory
mkdir -p keys

# Generate private key
openssl genrsa -out keys/license_private_key.pem 2048

# Generate public key
openssl rsa -in keys/license_private_key.pem -pubout -out keys/license_public_key.pem

# Set permissions
chmod 600 keys/license_private_key.pem
chmod 644 keys/license_public_key.pem
```

## Step 5: Start Services

```bash
cd /opt/basix-foundations/license-portal

# Start infrastructure first (PostgreSQL, Redis, TimescaleDB, Ollama)
docker compose -f docker-compose.unified.yml up -d postgres redis timescaledb ollama

# Wait 30 seconds for databases to initialize
sleep 30

# Start all application services
docker compose -f docker-compose.unified.yml up -d

# Check status
docker compose -f docker-compose.unified.yml ps
```

## Step 6: Run Database Migrations

```bash
# License Portal migrations
docker compose -f docker-compose.unified.yml exec license-portal-backend alembic upgrade head

# Braix migrations (if any)
docker compose -f docker-compose.unified.yml exec braix-backend alembic upgrade head
```

## Step 7: Verify Installation

```bash
# Check all services are running
docker compose -f docker-compose.unified.yml ps

# Test health endpoints
curl http://localhost:8001/health
curl http://localhost:8000/health/livez
curl http://localhost:3021/health/livez

# Check logs
docker compose -f docker-compose.unified.yml logs --tail=50
```

## SSL/TLS Configuration

### Using Nginx Reverse Proxy

1. **Install Nginx**:

```bash
sudo apt install nginx -y
```

2. **Install Certbot**:

```bash
sudo apt install certbot python3-certbot-nginx -y
```

3. **Create Nginx Configuration**:

```nginx
# /etc/nginx/sites-available/basix
server {
    listen 80;
    server_name portal.yourdomain.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}

server {
    listen 80;
    server_name api.portal.yourdomain.com;

    location / {
        proxy_pass http://localhost:8001;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

4. **Enable Site**:

```bash
sudo ln -s /etc/nginx/sites-available/basix /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

5. **Get SSL Certificate**:

```bash
sudo certbot --nginx -d portal.yourdomain.com -d api.portal.yourdomain.com
```

## Email Configuration

### SMTP Settings

Edit `.env` file:

```bash
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USERNAME=your-email@gmail.com
SMTP_PASSWORD=your-app-password
SMTP_FROM_EMAIL=noreply@yourdomain.com
SMTP_FROM_NAME=Basix Foundation
SMTP_USE_TLS=true
```

### Gmail Setup

1. Enable 2-Step Verification
2. Generate App Password: https://myaccount.google.com/apppasswords
3. Use app password in `SMTP_PASSWORD`

## SMS Configuration

### SMS.ir Setup

```bash
SMS_IR_API_KEY=your-api-key
SMS_IR_LINE_NUMBER=your-line-number
SMS_IR_TEMPLATE_ID=your-template-id
```

## Service Management

### Start Services

```bash
docker compose -f docker-compose.unified.yml up -d
```

### Stop Services

```bash
docker compose -f docker-compose.unified.yml down
```

### Restart Services

```bash
docker compose -f docker-compose.unified.yml restart
```

### View Logs

```bash
# All services
docker compose -f docker-compose.unified.yml logs -f

# Specific service
docker compose -f docker-compose.unified.yml logs -f license-portal-backend
```

### Update Services

```bash
# Pull latest images
docker compose -f docker-compose.unified.yml pull

# Rebuild and restart
docker compose -f docker-compose.unified.yml up -d --build
```

## Troubleshooting

### Services Won't Start

1. Check Docker is running: `docker info`
2. Check logs: `docker compose logs`
3. Verify ports are available: `netstat -tulpn | grep -E '3000|8000|8001|3021'`
4. Check disk space: `df -h`

### Database Connection Issues

1. Verify PostgreSQL is running: `docker compose ps postgres`
2. Check database logs: `docker compose logs postgres`
3. Verify connection string in `.env`
4. Test connection: `docker compose exec postgres psql -U basix -d license_portal`

### Port Conflicts

If ports are already in use:

1. Find process: `sudo lsof -i :3000`
2. Kill process: `sudo kill -9 <PID>`
3. Or change ports in `docker-compose.unified.yml`

## Next Steps

- **Configure Monitoring**: [Monitoring Guide](/operations/monitoring)
- **Set Up Backups**: [Backup & Restore Guide](/operations/backup-restore)
- **Review Security**: [Security Overview](/security/security-overview)
- **Create Users**: [User Management](/license-portal/user-management)

## Support

Need help? Check the [FAQ](/faq/installation) or contact support@braix.ir

