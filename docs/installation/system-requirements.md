# System Requirements

**Audience**: Procurement, IT, DevOps  
**Last Updated**: 2025-12-01

This document outlines the hardware, software, and infrastructure requirements for deploying Basix Foundations.

## Minimum Requirements (PoC / Small Teams)

### Hardware
- **CPU**: 4 vCPU cores
- **RAM**: 8 GB
- **Storage**: 50 GB SSD
- **Network**: 100 Mbps

### Software
- **OS**: Ubuntu 22.04 LTS (or similar Linux distribution)
- **Docker**: 24.x or later
- **Docker Compose**: V2 or later
- **Internet**: Required for Docker image pulls

### Use Case
- Development/testing
- Small teams (< 10 users)
- Low query volume (< 100 queries/day)

## Recommended Requirements (Production)

### Hardware
- **CPU**: 8 vCPU cores
- **RAM**: 16 GB
- **Storage**: 200 GB SSD (with backup space)
- **Network**: 1 Gbps

### Software
- **OS**: Ubuntu 22.04 LTS
- **Docker**: 24.x or later
- **Docker Compose**: V2 or later
- **Reverse Proxy**: Nginx (for SSL/TLS)
- **SSL Certificate**: Let's Encrypt or commercial

### Use Case
- Production deployment
- Medium teams (10-50 users)
- Moderate query volume (100-1000 queries/day)

## High Availability Requirements

### Infrastructure
- **Load Balancer**: Nginx, HAProxy, or cloud LB
- **Database**: Managed PostgreSQL (RDS, Azure Database) or PostgreSQL cluster
- **Redis**: Managed Redis (Elasticache) or Redis cluster
- **Storage**: Shared storage for backups

### Deployment
- **Nodes**: 2+ application nodes
- **Database**: Primary + Replica
- **Redis**: Sentinel or Cluster mode

### Use Case
- Enterprise deployment
- Large teams (50+ users)
- High query volume (1000+ queries/day)
- 99.9% uptime requirement

## Network Requirements

### Inbound Ports
- **80/443**: HTTP/HTTPS (License Portal, Braix, Docs)
- **8000**: Braix API (or behind reverse proxy)
- **8001**: License Portal API (or behind reverse proxy)
- **3021**: theThinx API (or behind reverse proxy)

### Outbound Connections
- **Docker Hub / GitHub Container Registry**: For pulling images
- **License Portal API**: For license validation (if using online validation)
- **External Connectors**: GA4, Metabase, Clarity APIs (if using real connectors)
- **AI Providers**: OpenAI, Azure OpenAI, HuggingFace (if using external AI)

### Firewall Rules
- Allow inbound HTTP/HTTPS from internet
- Allow outbound HTTPS to external APIs
- Restrict database/Redis ports to internal network only

## Storage Requirements

### Application Data
- **PostgreSQL**: ~10 GB per 1000 users (grows with usage)
- **TimescaleDB**: ~50 GB per month (analytics data)
- **Redis**: ~1 GB (caching, sessions)
- **Ollama Models**: 5-20 GB per model (if using local AI)

### Backups
- **Daily Backups**: 2x database size
- **Weekly Backups**: 4x database size
- **Monthly Backups**: 8x database size

### Total Storage Estimate
- **Minimum**: 50 GB
- **Recommended**: 200 GB
- **High Availability**: 500 GB+

## Performance Considerations

### CPU
- **License Portal**: Low CPU usage (< 10% per user)
- **Braix**: Medium CPU usage (20-40% during queries)
- **theThinx**: High CPU usage (50-80% during AI inference)
- **Local AI Models**: Very high CPU usage (80-100% during inference)

### Memory
- **Base System**: 2 GB
- **PostgreSQL**: 2-4 GB
- **Redis**: 1 GB
- **License Portal**: 1-2 GB
- **Braix**: 2-4 GB
- **theThinx**: 2-4 GB
- **Ollama (if used)**: 4-8 GB per model

### Disk I/O
- **Database**: High I/O during queries
- **Logs**: Medium I/O
- **Backups**: High I/O during backup operations

## Cloud Provider Recommendations

### AWS
- **Instance**: t3.large (minimum), t3.xlarge (recommended)
- **Database**: RDS PostgreSQL (db.t3.medium+)
- **Storage**: EBS gp3 (200 GB+)

### Azure
- **VM**: Standard_D4s_v3 (minimum), Standard_D8s_v3 (recommended)
- **Database**: Azure Database for PostgreSQL
- **Storage**: Premium SSD (200 GB+)

### Google Cloud
- **Instance**: n1-standard-4 (minimum), n1-standard-8 (recommended)
- **Database**: Cloud SQL for PostgreSQL
- **Storage**: Persistent Disk SSD (200 GB+)

## Cost Estimates

### Minimum (PoC)
- **VPS**: $20-40/month
- **Total**: ~$30-50/month

### Recommended (Production)
- **VPS**: $50-100/month
- **SSL Certificate**: Free (Let's Encrypt) or $50-200/year
- **Total**: ~$60-120/month

### High Availability
- **Load Balancer**: $20-50/month
- **Managed Database**: $100-300/month
- **Managed Redis**: $30-100/month
- **Application Nodes**: $100-200/month
- **Total**: ~$250-650/month

## Next Steps

1. **Verify Requirements**: Ensure your infrastructure meets minimum requirements
2. **Plan Deployment**: Choose deployment model (PoC, Production, HA)
3. **Prepare Environment**: Set up VPS, install Docker
4. **Proceed to Installation**: [Installation Guide](/installation/installation-guide)

## Support

Questions about requirements? Contact support@braix.ir

