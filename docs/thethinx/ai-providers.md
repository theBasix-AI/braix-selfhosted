# AI Providers

**Audience**: Administrators  
**Last Updated**: 2025-12-01

## Overview

theThinx supports multiple AI providers, allowing you to route queries to the best available model based on cost, performance, and requirements.

## Supported Providers

### OpenAI

- **Models**: GPT-3.5, GPT-4, GPT-4 Turbo
- **Use Cases**: General purpose, high quality
- **Pricing**: Pay-per-use
- **Latency**: Low to medium

### Azure OpenAI

- **Models**: Same as OpenAI
- **Use Cases**: Enterprise deployments
- **Pricing**: Enterprise pricing
- **Latency**: Low to medium
- **Features**: Enhanced security, compliance

### HuggingFace

- **Models**: Various open-source models
- **Use Cases**: Cost-effective, open-source
- **Pricing**: Free to low-cost
- **Latency**: Variable

### Ollama

- **Models**: Local models (Llama, Mistral, etc.)
- **Use Cases**: Privacy-focused, offline
- **Pricing**: Free (self-hosted)
- **Latency**: Depends on hardware

## Configuration

### Adding Providers

1. Go to **AI Providers** → **Add Provider**
2. Select provider type
3. Enter credentials:
   - **OpenAI**: API key
   - **Azure OpenAI**: Endpoint + API key
   - **HuggingFace**: API token
   - **Ollama**: Server URL
4. Test connection
5. Save provider

### Provider Settings

- **Name**: Display name
- **Priority**: Routing priority (1-10)
- **Cost Multiplier**: Cost adjustment factor
- **Max Tokens**: Maximum tokens per request
- **Timeout**: Request timeout
- **Enabled**: Enable/disable provider

## Routing Policies

### Cost-Based Routing

- Route to cheapest available provider
- Consider quality requirements
- Fallback to higher-cost if needed

### Latency-Based Routing

- Route to fastest provider
- Consider model capabilities
- Balance speed and quality

### Quality-Based Routing

- Route to highest quality model
- Consider cost constraints
- Use best model for critical queries

### Custom Policies

- Define custom routing rules
- Combine multiple factors
- Set provider-specific rules

## Provider Management

### Viewing Providers

- List all configured providers
- View provider status
- Check usage statistics
- Monitor costs

### Editing Providers

- Update credentials
- Adjust settings
- Modify routing priority
- Enable/disable providers

### Testing Providers

1. Select provider
2. Click **Test**
3. Send test query
4. Review response
5. Check latency and cost

## Best Practices

- Use multiple providers for redundancy
- Set appropriate priorities
- Monitor costs regularly
- Test providers before production
- Keep credentials secure
- Rotate API keys regularly

## Next Steps

- [Query Routing](/thethinx/query-routing) - Understand routing logic
- [API Reference](/thethinx/api-reference) - Integrate with theThinx
