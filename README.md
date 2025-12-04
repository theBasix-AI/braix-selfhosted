# Braix Platform - Self-Hosted Installation

[![License](https://img.shields.io/badge/license-Proprietary-red.svg)](LICENSE)
[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](CHANGELOG.md)
[![Docker](https://img.shields.io/badge/docker-ready-green.svg)](docker-compose.vps.yml)

**Braix** is an intelligent analytics platform that connects to multiple data sources and provides AI-powered natural language querying. This repository contains everything you need to install and run Braix on your own VPS, VM, or local machine.

---

## 🌟 Features

- **Natural Language Queries**: Ask questions in plain language, get insights from your data
- **Multiple Data Connectors**: Connect to GA4, Metabase, Microsoft Clarity, and more
- **AI-Powered Analytics**: Intelligent query processing with multi-provider AI support
- **Plugin System**: Extend functionality with marketplace plugins
- **Self-Hosted**: Complete control over your data and infrastructure
- **Docker-Based**: Easy installation with Docker Compose

---

## 📋 Requirements

### Minimum System Requirements

- **OS**: Ubuntu 20.04+ / Debian 11+ / CentOS 8+ / Any Linux with Docker support
- **CPU**: 2 cores (4+ recommended)
- **RAM**: 4GB (8GB+ recommended)
- **Disk**: 20GB free space (50GB+ recommended)
- **Network**: Internet connection for downloading Docker images

### Software Requirements

- **Docker**: 20.10+ ([Install Docker](https://docs.docker.com/get-docker/))
- **Docker Compose**: 2.0+ ([Install Docker Compose](https://docs.docker.com/compose/install/))

---

## 🚀 Quick Start

### Step 1: Clone This Repository

```bash
git clone https://github.com/basix-foundations/braix-selfhosted.git
cd braix-selfhosted
```

### Step 2: Configure Environment

```bash
# Copy the example environment file
cp env/.env.example .env

# Edit the .env file with your preferred editor
nano .env  # or vim, code, etc.
```

**Important**: Update these values in `.env`:
- `POSTGRES_PASSWORD`: Strong password for PostgreSQL
- `REDIS_PASSWORD`: Strong password for Redis
- `BRAIX_SECRET_KEY`: Generate with `openssl rand -hex 32`
- `BRAIX_JWT_SECRET_KEY`: Generate with `openssl rand -hex 32`
- `THETHINX_SECRET_KEY`: Generate with `openssl rand -hex 32`
- `THETHINX_JWT_SECRET_KEY`: Generate with `openssl rand -hex 32`

### Step 3: Start Services

```bash
# Start all services
docker compose -f docker-compose.vps.yml up -d

# Check service status
docker compose -f docker-compose.vps.yml ps

# View logs
docker compose -f docker-compose.vps.yml logs -f
```

### Step 4: Access Braix

After a few minutes (services need time to initialize), access:

- **Braix Dashboard**: `http://YOUR_SERVER_IP:8081`
- **Braix API**: `http://YOUR_SERVER_IP:8080`
- **API Documentation**: `http://YOUR_SERVER_IP:8080/docs`

---

## 📖 Documentation

Complete documentation is available at:
- **Online**: [https://docs.braix.ir](https://docs.braix.ir)
- **Local**: Start docs service with `docker compose --profile docs up -d`, then access `http://YOUR_SERVER_IP:4200`

### Documentation Sections

- [Installation Guide](docs/en/installation/installation-guide.md)
- [System Requirements](docs/en/installation/system-requirements.md)
- [Docker Deployment](docs/en/installation/docker-deployment.md)
- [User Roles & Permissions](docs/en/braix/user-roles.md)
- [Connector Setup](docs/en/braix/connectors/)
- [Troubleshooting](docs/en/troubleshooting/common-issues.md)
- [FAQ](docs/en/faq/general.md)

---

## 🔧 Configuration

### Environment Variables

All configuration is done through the `.env` file. See `env/.env.example` for all available options.

### Key Configuration Options

#### Database
- `POSTGRES_USER`: PostgreSQL username (default: `braix`)
- `POSTGRES_PASSWORD`: PostgreSQL password (**REQUIRED**)
- `POSTGRES_DB`: Database name (default: `braix_db`)

#### Security
- `BRAIX_SECRET_KEY`: Secret key for encryption (**REQUIRED**)
- `BRAIX_JWT_SECRET_KEY`: JWT signing key (**REQUIRED**)
- `THETHINX_SECRET_KEY`: theThinx secret key (**REQUIRED**)
- `THETHINX_JWT_SECRET_KEY`: theThinx JWT key (**REQUIRED**)

#### Ports
- `BRAIX_API_PORT`: Braix API port (default: `8080`)
- `BRAIX_DASHBOARD_PORT`: Dashboard port (default: `8081`)
- `THETHINX_PORT`: theThinx API port (default: `3021`)

#### AI Providers (Optional)
- `OPENAI_API_KEY`: OpenAI API key (if using OpenAI)
- `AZURE_OPENAI_ENDPOINT`: Azure OpenAI endpoint
- `AZURE_OPENAI_API_KEY`: Azure OpenAI API key
- `OLLAMA_MODEL`: Ollama model name (default: `llama2`)

---

## 🎯 Optional Services

### Enable Documentation

```bash
docker compose --profile docs -f docker-compose.vps.yml up -d
```

Access docs at: `http://YOUR_SERVER_IP:4200`

### Enable Local AI (Ollama)

```bash
docker compose --profile ai -f docker-compose.vps.yml up -d
```

This enables local AI inference using Ollama (no external API keys needed).

---

## 🔒 Security Best Practices

1. **Change Default Passwords**: Always change default passwords in `.env`
2. **Generate Strong Secrets**: Use `openssl rand -hex 32` for secret keys
3. **Use HTTPS**: Set up reverse proxy (Nginx/Traefik) with SSL/TLS
4. **Firewall**: Only expose necessary ports (8081 for dashboard, 8080 for API)
5. **Regular Updates**: Keep Docker images updated
6. **Backup**: Regularly backup PostgreSQL data volume

---

## 🐛 Troubleshooting

### Services Won't Start

1. Check logs: `docker compose -f docker-compose.vps.yml logs`
2. Verify `.env` file exists and has all required values
3. Check port conflicts: `netstat -tulpn | grep -E '8080|8081|3021'`
4. Verify Docker has enough resources: `docker system df`

### Database Connection Issues

1. Check PostgreSQL is healthy: `docker compose -f docker-compose.vps.yml ps postgres`
2. Verify database credentials in `.env`
3. Check logs: `docker compose -f docker-compose.vps.yml logs postgres`

### Can't Access Dashboard

1. Check firewall: `sudo ufw status`
2. Verify port mapping: `docker compose -f docker-compose.vps.yml ps`
3. Check service logs: `docker compose -f docker-compose.vps.yml logs braix-frontend`

### More Help

- [Troubleshooting Guide](docs/en/troubleshooting/common-issues.md)
- [FAQ](docs/en/faq/general.md)
- Contact: support@braix.ir

---

## 📦 What's Included

This repository contains:

- `docker-compose.vps.yml`: Docker Compose configuration for VPS/VM installation
- `env/.env.example`: Environment variable template
- `docs/`: Complete documentation (English, Farsi, Arabic)
- `docs-frontend/`: Documentation website source
- `scripts/`: Installation and utility scripts

**Note**: This repository does NOT contain source code. Docker images are pulled from GitHub Container Registry.

---

## 🔄 Updating

To update to a new version:

```bash
# Pull latest changes
git pull

# Update environment if needed (check CHANGELOG.md)
# Edit .env if new variables were added

# Pull new Docker images
docker compose -f docker-compose.vps.yml pull

# Restart services
docker compose -f docker-compose.vps.yml up -d
```

---

## 📝 Changelog

See [CHANGELOG.md](CHANGELOG.md) for version history and changes.

---

## 🤝 Support

- **Documentation**: [https://docs.braix.ir](https://docs.braix.ir)
- **Email**: support@braix.ir
- **Issues**: [GitHub Issues](https://github.com/basix-foundations/braix-selfhosted/issues)

---

## 📄 License

This repository contains installation files and documentation. The Braix Platform software itself is proprietary and subject to a separate license agreement.

See [LICENSE](LICENSE) for details.

---

## 🙏 Acknowledgments

Built with:
- [FastAPI](https://fastapi.tiangolo.com/)
- [Vue.js](https://vuejs.org/)
- [PostgreSQL](https://www.postgresql.org/)
- [Redis](https://redis.io/)
- [Docker](https://www.docker.com/)

---

**Made with ❤️ by Basix Foundations**

