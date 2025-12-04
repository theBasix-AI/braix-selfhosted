# Braix Overview

**Audience**: All users  
**Last Updated**: 2025-12-01

## Introduction

Braix is an intelligent analytics platform that connects to multiple data sources and provides AI-powered natural language querying. It enables users to ask questions in plain language and get insights from their data without writing complex SQL queries.

## Key Features

### Natural Language Queries
- Ask questions in plain language
- AI-powered query translation
- Automatic data source selection
- Context-aware responses

### Data Connectors
- **GA4 Connector**: Google Analytics 4 integration
- **Metabase Connector**: Business intelligence dashboards
- **Clarity Connector**: Microsoft Clarity session analytics
- Extensible connector system

### Dashboard
- Customizable dashboards
- Real-time data visualization
- Export capabilities
- Sharing and collaboration

### Plugin System
- Install plugins from marketplace
- Extend functionality
- Custom connectors
- Third-party integrations

## Architecture

Braix consists of:

- **Frontend**: Vue.js + Vite
- **Backend**: FastAPI (Python)
- **Database**: PostgreSQL
- **Cache**: Redis
- **AI Engine**: theThinx (for query processing)

## Getting Started

1. **Installation**: [Installation Guide](/installation/installation-guide)
2. **Connector Setup**: [Connector Guides](/braix/connectors/)
3. **Dashboard Guide**: [Dashboard Guide](/braix/dashboard-guide)
4. **Plugins**: [Plugin Installation](/braix/plugins/plugin-installation)

## Next Steps

- [Dashboard Guide](/braix/dashboard-guide) - Learn how to use the dashboard
- [GA4 Connector](/braix/connectors/ga4-connector) - Connect to Google Analytics
- [Metabase Connector](/braix/connectors/metabase-connector) - Connect to Metabase
- [Plugin System](/braix/plugins/) - Extend Braix with plugins

