# Creating Plugins

**Audience**: Developers  
**Last Updated**: 2025-12-01

## Overview

This guide covers how to create custom plugins for Braix, extending functionality with new connectors, features, and integrations.

## Plugin Structure

### Required Files

```
my-plugin/
├── plugin.json          # Plugin manifest
├── README.md            # Plugin documentation
├── main.py              # Plugin entry point
├── requirements.txt     # Python dependencies
└── assets/              # Static assets (optional)
    └── icon.png
```

### plugin.json

```json
{
  "name": "my-plugin",
  "version": "1.0.0",
  "description": "Plugin description",
  "author": "Your Name",
  "license": "MIT",
  "braix_version": ">=1.0.0",
  "entry_point": "main.py",
  "dependencies": {
    "python": ">=3.9"
  }
}
```

## Plugin Development

### Entry Point

```python
# main.py
from braix_plugin_sdk import Plugin, Connector

class MyPlugin(Plugin):
    def __init__(self):
        super().__init__()
        self.name = "my-plugin"
        self.version = "1.0.0"

    def initialize(self):
        # Plugin initialization
        pass

    def get_connectors(self):
        # Return list of connectors
        return [MyConnector()]

    def get_features(self):
        # Return list of features
        return []
```

### Creating Connectors

```python
from braix_plugin_sdk import Connector

class MyConnector(Connector):
    def __init__(self):
        super().__init__()
        self.name = "my-connector"
        self.display_name = "My Data Source"

    def connect(self, config):
        # Establish connection
        pass

    def query(self, query_string):
        # Execute query
        pass

    def disconnect(self):
        # Close connection
        pass
```

## Plugin SDK

### Available Classes

- **Plugin**: Base plugin class
- **Connector**: Data connector base
- **Feature**: Feature extension base
- **Config**: Configuration management
- **Logger**: Logging utilities

### API Reference

See [Braix API Reference](/braix/api-reference) for detailed SDK documentation.

## Testing Plugins

### Local Testing

1. Create plugin directory
2. Develop plugin code
3. Test locally with Braix
4. Debug and fix issues
5. Verify functionality

### Testing Checklist

- [ ] Plugin loads correctly
- [ ] Connectors work as expected
- [ ] Error handling works
- [ ] Configuration is saved
- [ ] Logs are generated
- [ ] Performance is acceptable

## Packaging Plugins

### Creating Package

1. Ensure all files are included
2. Create ZIP file
3. Name format: `plugin-name-version.zip`
4. Verify package structure
5. Test package installation

### Package Validation

- Valid plugin.json
- All required files present
- No syntax errors
- Dependencies listed
- Documentation included

## Publishing Plugins

### Marketplace Submission

1. Create developer account
2. Prepare plugin package
3. Write product description
4. Add screenshots/demos
5. Set pricing (if applicable)
6. Submit for review
7. Wait for approval

### Submission Requirements

- Complete documentation
- Working plugin
- Security review passed
- Compatibility verified
- License agreement signed

## Best Practices

- Follow plugin SDK guidelines
- Write comprehensive documentation
- Include example configurations
- Test thoroughly
- Handle errors gracefully
- Optimize performance
- Keep dependencies minimal

## Next Steps

- [Plugin Installation](/braix/plugins/plugin-installation) - Install plugins
- [Braix API Reference](/braix/api-reference) - API documentation
