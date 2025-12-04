# Basix Foundations Overview

**Audience**: All users  
**Last Updated**: 2025-12-01

## What is Basix Foundations?

Basix Foundations is a comprehensive platform for analytics, AI-powered insights, and license management. It consists of three main products:

### 1. License Portal
A complete license management, billing, and marketplace system that allows you to:
- Manage software licenses
- Handle billing and payments
- Browse and purchase plugins from the marketplace
- Administer users and organizations

### 2. Braix
An intelligent analytics platform that:
- Connects to multiple data sources (GA4, Metabase, Clarity)
- Provides AI-powered natural language querying
- Offers customizable dashboards and reports
- Supports plugin ecosystem for extensibility

### 3. theThinx
An AI inference engine that:
- Routes queries to the best available AI model
- Supports multiple providers (OpenAI, Ollama, HuggingFace)
- Provides intelligent load balancing
- Ensures data privacy and cost control

## Architecture

```
┌─────────────────┐
│ License Portal  │  ← License management, billing, marketplace
└────────┬────────┘
         │
    ┌────┴────┐
    │         │
┌───▼───┐ ┌──▼────┐
│ Braix │ │theThinx│  ← Analytics + AI inference
└───────┘ └───────┘
```

## Key Features

### Unified Deployment
- All services run in a single Docker Compose setup
- Shared infrastructure (PostgreSQL, Redis, TimescaleDB)
- Easy to deploy and maintain

### Security
- JWT-based authentication
- License validation and protection
- Code obfuscation and encryption
- Audit logging

### Extensibility
- Plugin system for connectors
- Marketplace for third-party plugins
- API-first architecture

## Getting Started

1. **Check System Requirements**: [System Requirements](/installation/system-requirements)
2. **Install**: [Installation Guide](/installation/installation-guide)
3. **Configure**: Follow product-specific guides
4. **Start Using**: Access the web interfaces

## Next Steps

- **New to Basix?** → [Quick Start Guide](/get-started/quick-start)
- **Installing?** → [Installation Guide](/installation/installation-guide)
- **Administrator?** → [New Administrator Guide](/get-started/new-admin-guide)

