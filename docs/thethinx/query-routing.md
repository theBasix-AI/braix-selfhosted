# Query Routing

**Audience**: Administrators, Developers  
**Last Updated**: 2025-12-01

## Overview

theThinx uses intelligent query routing to select the best AI provider for each query based on policies, cost, performance, and requirements.

## Routing Logic

### Decision Factors

1. **Query Complexity**: Simple vs. complex queries
2. **Cost Constraints**: Budget limits
3. **Latency Requirements**: Speed needs
4. **Quality Requirements**: Accuracy needs
5. **Provider Availability**: Active providers
6. **Historical Performance**: Past success rates

### Routing Algorithm

```
1. Analyze query requirements
2. Filter available providers
3. Score providers by factors
4. Select best provider
5. Execute query
6. Fallback if needed
```

## Routing Policies

### Default Policy

- Use cheapest available provider
- Fallback to higher quality if needed
- Consider latency requirements
- Respect cost limits

### Custom Policies

Create custom routing rules:

```yaml
policy_name: "high_quality"
rules:
  - if: query_complexity == "high"
    then: use_provider("gpt-4")
  - if: cost_limit < 0.01
    then: use_provider("gpt-3.5")
  - else: use_provider("ollama")
```

## Provider Selection

### Automatic Selection

- System selects best provider
- Based on configured policies
- Considers all factors
- Optimizes for requirements

### Manual Override

- Specify provider for query
- Override routing policy
- Force specific model
- Useful for testing

## Failover

### Automatic Failover

1. Primary provider fails
2. System detects failure
3. Routes to backup provider
4. Retries query
5. Returns result

### Failover Configuration

- Set backup providers
- Configure retry logic
- Set timeout values
- Define failure criteria

## Performance Optimization

### Caching

- Cache frequent queries
- Reduce API calls
- Improve response time
- Lower costs

### Connection Pooling

- Reuse connections
- Reduce overhead
- Improve throughput
- Better resource usage

### Circuit Breaking

- Detect failing providers
- Temporarily disable
- Prevent cascade failures
- Auto-recovery

## Monitoring

### Metrics

- Query success rate
- Average latency
- Cost per query
- Provider usage
- Error rates

### Alerts

- Provider failures
- High latency
- Cost thresholds
- Error spikes

## Best Practices

- Configure multiple providers
- Set appropriate priorities
- Monitor performance
- Adjust policies based on usage
- Test failover scenarios
- Review costs regularly

## Next Steps

- [AI Providers](/thethinx/ai-providers) - Configure providers
- [API Reference](/thethinx/api-reference) - Query routing API
