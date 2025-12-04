# GA4 Connector

**Audience**: Administrators, Developers  
**Last Updated**: 2025-12-01

## Overview

The GA4 (Google Analytics 4) Connector allows Braix to connect to your Google Analytics 4 property and query data using natural language.

## Prerequisites

- Google Analytics 4 property
- Service account with Analytics API access
- JSON key file for authentication

## Setup

### 1. Create Service Account

1. Go to [Google Cloud Console](https://console.cloud.google.com)
2. Navigate to **IAM & Admin** → **Service Accounts**
3. Click **Create Service Account**
4. Enter name and description
5. Click **Create and Continue**
6. Skip role assignment (not needed)
7. Click **Done**

### 2. Generate JSON Key

1. Click on created service account
2. Go to **Keys** tab
3. Click **Add Key** → **Create new key**
4. Select **JSON**
5. Download key file
6. Keep file secure

### 3. Grant Analytics Access

1. Go to [Google Analytics](https://analytics.google.com)
2. Navigate to **Admin** → **Property Access Management**
3. Click **+** → **Add users**
4. Enter service account email
5. Grant **Viewer** role
6. Click **Add**

### 4. Configure in Braix

1. Go to **Connectors** → **Add Connector**
2. Select **GA4**
3. Enter:
   - Property ID
   - JSON key file (upload or paste)
   - Display name
4. Click **Test Connection**
5. If successful, click **Save**

## Configuration Options

### Property ID

Your GA4 property ID (format: `123456789`)

### JSON Key

Service account JSON key file content

### Sync Frequency

- **Real-time**: Updates every minute
- **Hourly**: Updates every hour
- **Daily**: Updates once per day
- **Manual**: Only sync on demand

### Data Retention

- **30 days**: Keep last 30 days
- **90 days**: Keep last 90 days
- **1 year**: Keep last year
- **Unlimited**: Keep all data

## Querying GA4 Data

### Supported Metrics

- Pageviews
- Sessions
- Users
- Bounce rate
- Average session duration
- Revenue
- Conversions
- And more...

### Supported Dimensions

- Page path
- Device category
- Country
- Source/Medium
- Campaign
- Date
- And more...

### Example Queries

```
Show me pageviews by page for the last 7 days
```

```
What is the bounce rate by device type?
```

```
Display daily active users for the past month
```

## Troubleshooting

### Connection Issues

- Verify service account has Analytics access
- Check JSON key is valid
- Ensure property ID is correct
- Check network connectivity

### Data Issues

- Verify property has data
- Check date ranges
- Review API quotas
- Check data retention settings

## Best Practices

- Use service account (not personal account)
- Rotate keys regularly
- Monitor API usage
- Set appropriate sync frequency
- Review data retention policies

## Next Steps

- [Metabase Connector](/braix/connectors/metabase-connector) - Connect to Metabase
- [Clarity Connector](/braix/connectors/clarity-connector) - Connect to Microsoft Clarity
