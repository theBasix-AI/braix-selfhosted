# Installation Guide

**Audience**: IT Admins, DevOps  
**Last Updated**: 2025-12-01

Complete step-by-step guide for installing Basix Foundations on your VPS.

## Prerequisites

Before starting, ensure you have:
- ✅ Reviewed [System Requirements](/installation/system-requirements)
- ✅ VPS with Ubuntu 22.04 LTS (or similar)
- ✅ Root or sudo access
- ✅ Domain name (optional but recommended)
- ✅ Basic knowledge of Docker and Linux

## Installation Methods

### Option 1: Docker Compose (Recommended)

The easiest and recommended method for most deployments.

**See**: [Docker Deployment Guide](/installation/docker-deployment)

### Option 2: Manual Installation

For advanced users who need more control.

**See**: [Manual Deployment Guide](/installation/manual-deployment)

## Quick Start (5 Minutes)

If you just want to get started quickly:

```bash
# 1. Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo apt install docker-compose-plugin -y

# 2. Clone repository
cd /opt
git clone <repository-url> basix-foundations
cd basix-foundations

# 3. Configure
cd license-portal
cp .env.example .env
# Edit .env with your settings

# 4. Start services
docker compose -f docker-compose.unified.yml up -d

# 5. Verify
curl http://localhost:8001/health
```

**For detailed instructions, see**: [Quick Start Guide](/get-started/quick-start)

## Post-Installation Steps

### 1. Configure SSL/TLS

Set up HTTPS for production:

```bash
# Install Certbot
sudo apt install certbot python3-certbot-nginx -y

# Get certificate
sudo certbot --nginx -d portal.yourdomain.com
```

**See**: [SSL/TLS Configuration](/installation/docker-deployment#ssl-configuration)

### 2. Set Up Monitoring

Configure monitoring and alerting:

**See**: [Monitoring Guide](/operations/monitoring)

### 3. Configure Backups

Set up automated backups:

**See**: [Backup & Restore Guide](/operations/backup-restore)

### 4. Review Security

Harden your installation:

**See**: [Security Overview](/security/security-overview)

## Verification Checklist

After installation, verify:

- [ ] All services are running: `docker compose ps`
- [ ] Health endpoints respond: `/health` for each service
- [ ] Web interfaces load: License Portal, Braix Dashboard
- [ ] API documentation accessible: `/docs` endpoints
- [ ] Can create admin user
- [ ] Can log in and access admin panel
- [ ] Database connections working
- [ ] Redis connections working

## Troubleshooting

If you encounter issues:

1. **Check Logs**: `docker compose logs <service-name>`
2. **Verify Ports**: Ensure ports 3000, 8000, 8001, 3021 are available
3. **Check Resources**: Verify CPU, RAM, disk space
4. **Review Common Issues**: [Troubleshooting Guide](/troubleshooting/common-issues)

## Next Steps

- **Configure Email**: [Email Configuration](/installation/docker-deployment#email-configuration)
- **Set Up Connectors**: [Connector Setup](/braix/connectors/)
- **Create Users**: [User Management](/license-portal/user-management)
- **Generate Licenses**: [License Management](/license-portal/license-management)

## Support

Need help? Check the [FAQ](/faq/installation) or contact support@braix.ir

