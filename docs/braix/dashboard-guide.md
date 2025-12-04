# Braix Dashboard Guide

**Audience**: All users  
**Last Updated**: 2025-12-01

## Overview

The Braix Dashboard is your central hub for viewing analytics, running queries, and managing your data sources. This guide will help you get the most out of the dashboard.

## Dashboard Layout

### Navigation

- **Home**: Main dashboard view
- **Queries**: Run and view queries
- **Connectors**: Manage data connectors
- **Plugins**: Manage installed plugins
- **Settings**: User and system settings

### Main View

- **Query Input**: Natural language query box
- **Results Panel**: Query results and visualizations
- **Data Sources**: Active connector status
- **Recent Queries**: Quick access to recent queries

## Running Queries

### Natural Language Queries

Simply type your question in plain language:

```
Show me the top 10 pages by traffic last month
```

Braix will:

1. Understand your question
2. Select appropriate data source
3. Generate SQL query
4. Execute and return results
5. Display in appropriate format

### Query Examples

**Traffic Analysis**

```
What are the top pages by pageviews in the last 7 days?
```

**User Behavior**

```
Show me the bounce rate by device type
```

**Time Series**

```
Display daily active users for the past month
```

**Comparisons**

```
Compare this month's revenue to last month
```

## Visualizations

### Chart Types

- **Line Charts**: Time series data
- **Bar Charts**: Categorical comparisons
- **Pie Charts**: Proportional data
- **Tables**: Detailed data views
- **Maps**: Geographic data

### Customizing Visualizations

1. Click on chart
2. Select **Customize**
3. Adjust:
   - Chart type
   - Colors
   - Labels
   - Axes
4. Save changes

## Managing Data Sources

### Connector Status

- **Active**: Connected and ready
- **Inactive**: Disconnected
- **Error**: Connection issue
- **Syncing**: Data being synchronized

### Adding Connectors

1. Go to **Connectors**
2. Click **Add Connector**
3. Select connector type
4. Enter credentials
5. Test connection
6. Save connector

### Connector Settings

- Update credentials
- Configure sync frequency
- Set data retention
- Enable/disable connector

## Saved Queries

### Saving Queries

1. Run a query
2. Click **Save**
3. Enter name and description
4. Add tags (optional)
5. Save query

### Managing Saved Queries

- View all saved queries
- Edit query details
- Share with team
- Delete unused queries
- Organize with folders

## Sharing and Collaboration

### Sharing Dashboards

1. Create dashboard
2. Click **Share**
3. Choose sharing method:
   - Public link
   - Team members
   - Specific users
4. Set permissions
5. Share link

### Exporting Data

- Export to CSV
- Export to Excel
- Export to PDF
- Schedule exports
- API access

## Best Practices

- Use descriptive query names
- Organize queries with tags
- Share useful queries with team
- Keep connectors updated
- Review query performance

## Next Steps

- [Connectors](/braix/connectors/) - Set up data connectors
- [Plugins](/braix/plugins/) - Extend dashboard functionality
