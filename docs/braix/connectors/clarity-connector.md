# Clarity Connector

**Audience**: Administrators, Developers  
**Last Updated**: 2025-12-01

## Overview

The Microsoft Clarity Connector allows Braix to connect to your Clarity project and query session data, heatmaps, and user behavior analytics.

## Prerequisites

- Microsoft Clarity project
- Clarity API access (if available)
- Project ID

## Setup

### 1. Get Project ID

1. Log in to [Microsoft Clarity](https://clarity.microsoft.com)
2. Select your project
3. Go to **Settings** → **Project Settings**
4. Copy **Project ID**

### 2. Configure in Braix

1. Go to **Connectors** → **Add Connector**
2. Select **Clarity**
3. Enter:
   - Project ID
   - Display name
4. Click **Test Connection**
5. If successful, click **Save**

## Configuration Options

### Project ID

Your Clarity project ID

### Sync Frequency

- **Real-time**: Updates every 10 minutes
- **Hourly**: Updates every hour
- **Daily**: Updates once per day
- **Manual**: Only sync on demand

### Data Types

- **Sessions**: Session recordings
- **Heatmaps**: Click and scroll heatmaps
- **Insights**: User behavior insights
- **Metrics**: Performance metrics

## Querying Clarity Data

### Session Data

```
Show me sessions with high bounce rate
```

```
Display sessions from the last 7 days
```

### Heatmap Data

```
Show me the click heatmap for the homepage
```

```
Display scroll depth heatmap
```

### User Behavior

```
What pages have the most rage clicks?
```

```
Show me dead clicks by page
```

## Troubleshooting

### Connection Issues

- Verify project ID is correct
- Check Clarity API availability
- Ensure network connectivity
- Review Clarity project status

### Data Issues

- Verify project has data
- Check date ranges
- Review data retention
- Check API quotas

## Best Practices

- Use appropriate sync frequency
- Monitor API usage
- Review data retention policies
- Keep project ID secure

## Next Steps

- [GA4 Connector](/braix/connectors/ga4-connector) - Connect to Google Analytics
- [Metabase Connector](/braix/connectors/metabase-connector) - Connect to Metabase
