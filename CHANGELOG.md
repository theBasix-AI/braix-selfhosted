# Changelog

All notable changes to Braix Platform will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [1.1.0] - 2025-12-01

### Added
- Complete documentation website using Nuxt 3 + Nuxt Content
- Changelog page with version history
- Multi-language support (English, Farsi, Arabic) for documentation
- Language selector in documentation header
- Mock analytics service for GA4, Metabase, Clarity
- Mock payment service for testing
- Easy enable/disable mock services via environment variables

### Changed
- Default email domain changed from @basix.local to @example.com for testing
- Mock services are now commented out by default in docker-compose
- Improved documentation structure and navigation
- Enhanced security logging

### Fixed
- Fixed 422 validation errors for user registration
- Fixed email domain validation (now accepts @example.com for testing)
- Fixed marketplace product search SQL errors
- Fixed plugin download authentication
- Fixed hydration mismatches in documentation frontend

### Security
- Enhanced license validation
- Improved code protection mechanisms
- Better audit logging

---

## [1.0.0] - 2025-12-01

### Added

#### License Portal
- Complete license management system
- User authentication with JWT and 2FA
- Marketplace for plugins and products
- Billing and payment integration (ZarinPal)
- Admin panel for user and license management
- Multi-language support (Persian, English)
- Analytics dashboard with TimescaleDB

#### Braix
- Analytics dashboard with natural language queries
- Data connectors for GA4, Metabase, and Microsoft Clarity
- Plugin system for extensibility
- Connector marketplace integration
- Mock mode for testing without real credentials
- User roles: Admin, Analyst, Viewer

#### theThinx
- AI inference engine with multi-provider support
- Intelligent query routing
- Support for OpenAI, Azure OpenAI, Ollama, HuggingFace, OpenRouter
- Circuit breaking and failover mechanisms
- Performance monitoring

#### Infrastructure
- Unified Docker Compose setup
- Shared PostgreSQL, Redis, TimescaleDB
- Mock analytics service for testing
- Complete documentation system
- Docker-based installation for VPS/VM

### Security
- License validation and protection
- Code obfuscation support
- Hardware fingerprinting
- Online and offline license validation
- Heartbeat system for license monitoring
- Audit logging for all critical operations
- Plugin sandbox with resource limits
- Query whitelist for read-only SQL

### Documentation
- Complete installation guides
- System requirements documentation
- Docker deployment guide
- API reference documentation
- User guides for all roles (Admin, Analyst, Viewer)
- Security and operations guides
- Troubleshooting guides
- FAQ section
- Multi-language documentation (EN, FA, AR)

### Known Issues
- Some advanced features require additional configuration
- Mock services are enabled by default (disable for production)

---

## Upgrade Notes

### Upgrading from 1.0.0 to 1.1.0

1. Pull latest code: `git pull`
2. Update docker-compose: `docker compose -f docker-compose.vps.yml pull`
3. Review new environment variables in `env/.env.example`
4. Update your `.env` file if needed
5. Restart services: `docker compose -f docker-compose.vps.yml restart`

---

## Support

For issues or questions:
- **Email**: support@braix.ir
- **Documentation**: https://docs.braix.ir
- **GitHub Issues**: https://github.com/basix-foundations/braix-selfhosted/issues

---

[1.1.0]: https://github.com/basix-foundations/braix-selfhosted/releases/tag/v1.1.0
[1.0.0]: https://github.com/basix-foundations/braix-selfhosted/releases/tag/v1.0.0

