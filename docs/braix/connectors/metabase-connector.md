# Metabase Connector

**Audience**: Administrators, Developers  
**Last Updated**: 2025-12-01

## Overview

The Metabase Connector allows Braix to connect to your Metabase instance and query dashboards, cards, and databases using natural language.

## Prerequisites

- Metabase instance (self-hosted or cloud)
- API key with appropriate permissions
- Network access to Metabase instance

## Setup

### 1. Generate API Key

1. Log in to Metabase
2. Go to **Settings** → **Admin** → **API Keys**
3. Click **Create API Key**
4. Enter name and description
5. Select permissions:
   - **Read**: View dashboards and cards
   - **Write**: Create and modify (if needed)
6. Copy API key (save securely)

### 2. Configure in Braix

1. Go to **Connectors** → **Add Connector**
2. Select **Metabase**
3. Enter:
   - Metabase URL (e.g., `https://metabase.example.com`)
   - API Key
   - Display name
4. Click **Test Connection**
5. If successful, click **Save**

## Configuration Options

### Metabase URL

Full URL to your Metabase instance

### API Key

Metabase API key for authentication

### Sync Frequency

- **Real-time**: Updates every 5 minutes
- **Hourly**: Updates every hour
- **Daily**: Updates once per day
- **Manual**: Only sync on demand

### Sync Scope

- **Dashboards**: Sync all dashboards
- **Cards**: Sync all saved questions
- **Databases**: Sync database schemas
- **Custom**: Select specific items

## Querying Metabase Data

### Accessing Dashboards

```
Show me the sales dashboard
```

```
Display the user analytics dashboard
```

### Querying Cards

```
What does the revenue card show?
```

```
Run the top products query
```

### Database Queries

```
Query the users table for active users
```

```
Show me data from the orders database
```

## Troubleshooting

### Connection Issues

- Verify Metabase URL is accessible
- Check API key is valid
- Ensure network connectivity
- Review Metabase logs

### Permission Issues

- Verify API key has required permissions
- Check user permissions in Metabase
- Review access to specific dashboards/cards

## Best Practices

- Use dedicated API key for Braix
- Rotate keys regularly
- Limit sync scope to needed items
- Monitor API usage
- Review sync frequency

## Next Steps

- [GA4 Connector](/braix/connectors/ga4-connector) - Connect to Google Analytics
- [Clarity Connector](/braix/connectors/clarity-connector) - Connect to Microsoft Clarity
