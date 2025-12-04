# Versioning Strategy - Braix Platform

**Last Updated**: 2025-12-01

---

## Overview

Braix Platform uses **Semantic Versioning (SemVer)** for all components. This document outlines the versioning strategy for the platform, plugins, and related components.

---

## Platform Versioning

### Format

```
MAJOR.MINOR.PATCH
```

- **MAJOR**: Breaking changes, incompatible API changes
- **MINOR**: New features, backward-compatible
- **PATCH**: Bug fixes, backward-compatible

### Current Version

- **Platform**: `1.1.0`
- **Braix Backend**: `1.1.0`
- **Braix Frontend**: `1.1.0`
- **theThinx**: `1.1.0`
- **License Portal**: `1.1.0` (internal, not public)

### Version Location

- **Docker Image Tags**: `ghcr.io/basix-foundations/braix-backend:1.1.0`
- **Environment Variable**: `BRAIX_VERSION=1.1.0` in `.env`
- **Changelog**: `docs/changelog/platform/1.1.0.md`
- **UI**: Displayed in About page / Settings

---

## Plugin Versioning

### Format

```
MAJOR.MINOR.PATCH
```

Plugins have **independent versioning** from the platform.

### Example

- **Clarity Connector Plugin**: `1.0.0`
- **GA4 Connector Plugin**: `1.2.0`
- **Metabase Connector Plugin**: `2.0.0`

### Version Location

- **Plugin Manifest**: `plugin.json` or `manifest.json`
- **Changelog**: `docs/changelog/plugins/{plugin-name}/1.0.0.md`
- **Marketplace**: Displayed in License Portal

---

## Version Compatibility

### Platform Compatibility Matrix

| Platform Version | Plugin API Version | Compatibility |
|-----------------|-------------------|---------------|
| 1.0.0           | 1.x               | ✅ Compatible |
| 1.1.0           | 1.x               | ✅ Compatible |
| 2.0.0           | 1.x               | ⚠️ May require updates |
| 2.0.0           | 2.x               | ✅ Compatible |

### Upgrade Path

- **1.0.0 → 1.1.0**: No breaking changes, safe upgrade
- **1.x → 2.0.0**: May require plugin updates, check changelog

---

## Docker Image Tagging

### Tag Format

```
{component}:{version}
{component}:{major}.{minor}
{component}:latest
```

### Examples

```
ghcr.io/basix-foundations/braix-backend:1.1.0
ghcr.io/basix-foundations/braix-backend:1.1
ghcr.io/basix-foundations/braix-backend:latest

ghcr.io/basix-foundations/braix-frontend:1.1.0
ghcr.io/basix-foundations/thethinx:1.1.0
ghcr.io/basix-foundations/braix-docs:1.1.0
```

### Tag Strategy

- **Version Tag**: `1.1.0` - Specific version
- **Minor Tag**: `1.1` - Latest patch for minor version
- **Latest Tag**: `latest` - Latest stable release

---

## Git Tagging

### Tag Format

```
v{version}
platform-v{version}
plugin-{name}-v{version}
```

### Examples

```
v1.1.0                    # Platform release
platform-v1.1.0           # Explicit platform tag
plugin-clarity-v1.0.0     # Plugin release
```

### Tagging Process

1. **Create Git Tag**:
   ```bash
   git tag -a v1.1.0 -m "Release version 1.1.0"
   git push origin v1.1.0
   ```

2. **GitHub Release**:
   - Create release from tag
   - Add changelog notes
   - Attach release notes

3. **Docker Images**:
   - Build images with version tag
   - Push to GitHub Container Registry
   - Tag as `latest` if stable

---

## Changelog Structure

### Platform Changelog

```
docs/changelog/platform/
├── 1.0.0.md
├── 1.1.0.md
└── 2.0.0.md
```

### Plugin Changelog

```
docs/changelog/plugins/
├── clarity-connector/
│   ├── 1.0.0.md
│   └── 1.1.0.md
├── ga4-connector/
│   └── 1.0.0.md
└── metabase-connector/
    └── 1.0.0.md
```

### Changelog Format

Each changelog file follows this structure:

```markdown
---
version: 1.1.0
date: 2025-12-01
type: feature|fix|release
---

# Braix Platform 1.1.0

## Added
- Feature 1
- Feature 2

## Changed
- Change 1

## Fixed
- Fix 1

## Security
- Security improvement 1
```

---

## Version Bumping Rules

### When to Bump MAJOR

- Breaking API changes
- Incompatible database schema changes
- Major architecture changes
- Plugin API changes that break compatibility

### When to Bump MINOR

- New features (backward-compatible)
- New API endpoints
- New plugin capabilities
- Performance improvements

### When to Bump PATCH

- Bug fixes
- Security patches
- Documentation updates
- Minor improvements

---

## Release Process

### 1. Development

- Work on `main` or feature branches
- Version remains at current stable version

### 2. Pre-Release

- Update version in:
  - `docker-compose.vps.yml` (default version)
  - `env/.env.example` (default version)
  - Changelog files
  - UI About page

### 3. Release

- Create Git tag
- Build Docker images
- Push to GitHub Container Registry
- Create GitHub Release
- Update documentation

### 4. Post-Release

- Update `latest` tag
- Announce release
- Update installation guides if needed

---

## Version Display

### In Application

- **Backend API**: `/health` endpoint returns version
- **Frontend**: About page / Settings page
- **CLI**: `braix --version` (if CLI exists)

### In Documentation

- **README.md**: Badge with current version
- **Changelog**: Version history
- **Installation Guide**: Recommended version

---

## Best Practices

1. **Always use Semantic Versioning**
2. **Document breaking changes** in changelog
3. **Tag releases** in Git
4. **Update changelog** before release
5. **Test upgrade path** before major releases
6. **Maintain compatibility** when possible
7. **Communicate changes** to users

---

## Future Considerations

- **Pre-release versions**: `1.2.0-alpha.1`, `1.2.0-beta.1`
- **Release candidates**: `1.2.0-rc.1`
- **Build metadata**: `1.2.0+20251201`

---

**Note**: This is a living document. Update as versioning strategy evolves.

