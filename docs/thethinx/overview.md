# theThinx Overview

**Audience**: All users  
**Last Updated**: 2025-12-01

## Introduction

theThinx is an intelligent AI inference engine that routes queries to the best available language model based on policies, cost, and performance. It provides a unified API for AI-powered applications while maintaining control over data privacy and costs.

## Key Features

### Multi-Provider Support
- **OpenAI**: GPT-3.5, GPT-4, GPT-4 Turbo
- **Azure OpenAI**: Enterprise-grade OpenAI access
- **HuggingFace**: Open-source models
- **Ollama**: Local models (privacy-focused)

### Intelligent Routing
- Cost-based routing (use cheaper models when possible)
- Latency optimization
- Quality-based selection
- Automatic failover

### Privacy & Security
- Local model support (Ollama)
- PII detection and filtering
- Content filtering
- Audit logging

### Performance
- Connection pooling
- Async processing
- Circuit breaking
- Retry logic

## Architecture

theThinx consists of:

- **API**: FastAPI (Python)
- **Database**: PostgreSQL (for routing policies)
- **Cache**: Redis (for response caching)
- **Providers**: Multiple AI provider integrations

## Getting Started

1. **Installation**: [Installation Guide](/installation/installation-guide)
2. **AI Providers**: [AI Providers Guide](/thethinx/ai-providers)
3. **Query Routing**: [Query Routing Guide](/thethinx/query-routing)
4. **API Reference**: [API Reference](/thethinx/api-reference)

## Use Cases

- **Natural Language Queries**: Power Braix's natural language interface
- **Content Generation**: Generate reports, summaries, and insights
- **Data Analysis**: Analyze and interpret data
- **Customer Support**: Power chatbots and support systems

## Next Steps

- [AI Providers](/thethinx/ai-providers) - Configure AI providers
- [Query Routing](/thethinx/query-routing) - Understand routing logic
- [API Reference](/thethinx/api-reference) - Integrate with theThinx API

