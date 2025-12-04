# Quick Start Guide

**Audience**: IT Admins, DevOps  
**Time**: 5-10 minutes  
**Last Updated**: 2025-12-01

Get Basix Foundations up and running quickly on your VPS.

## Prerequisites

- Ubuntu 22.04 LTS (or similar Linux)
- Docker 24.x with Compose V2
- 8GB RAM minimum
- 50GB storage
- Root or sudo access

## Step 1: Install Docker

```bash
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo apt install docker-compose-plugin -y
sudo usermod -aG docker $USER
newgrp docker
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
cp .env.example .env
nano .env  # Edit with your settings
```

**Minimum required settings:**
- `SECRET_KEY` - Generate with: `openssl rand -hex 32`
- `JWT_SECRET_KEY` - Generate with: `openssl rand -hex 32`
- `DATABASE_URL` - PostgreSQL connection string
- `PORTAL_URL` - Your domain (e.g., `https://portal.yourdomain.com`)

## Step 4: Start Services

```bash
docker compose -f docker-compose.unified.yml up -d
```

Wait 30-60 seconds for all services to start.

## Step 5: Verify Installation

```bash
# Check all services are running
docker compose -f docker-compose.unified.yml ps

# Test health endpoints
curl http://localhost:8001/health
curl http://localhost:8000/health/livez
curl http://localhost:3021/health/livez
```

## Step 6: Access Web Interfaces

- **License Portal**: `http://your-server-ip:3000` (or your domain)
- **Braix Dashboard**: `http://your-server-ip:3100`
- **API Documentation**: 
  - License Portal: `http://your-server-ip:8001/docs`
  - Braix: `http://your-server-ip:8000/docs`
  - theThinx: `http://your-server-ip:3021/docs`

## Step 7: Create First Admin User

1. Navigate to License Portal
2. Click "Register"
3. Fill in admin details
4. After registration, mark user as admin in database (or use admin API)

## Next Steps

- **Configure SSL/TLS**: [SSL/TLS Configuration](/installation/docker-deployment#ssl-configuration)
- **Set up Monitoring**: [Monitoring Guide](/operations/monitoring)
- **Review Security**: [Security Overview](/security/security-overview)
- **Read Full Guide**: [Complete Installation Guide](/installation/installation-guide)

## Troubleshooting

If services don't start:
1. Check logs: `docker compose -f docker-compose.unified.yml logs`
2. Verify Docker is running: `docker info`
3. Check ports are available: `netstat -tulpn | grep -E '3000|8000|8001|3021'`
4. See [Common Issues](/troubleshooting/common-issues)

## Support

Need help? Check the [FAQ](/faq/installation) or contact support@braix.ir

