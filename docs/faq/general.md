# General FAQ

**Last Updated**: 2025-12-01

## What is Basix Foundations?

Basix Foundations is a comprehensive platform consisting of three main products:
- **License Portal**: License management, billing, and marketplace
- **Braix**: Intelligent analytics platform with natural language queries
- **theThinx**: AI inference engine with multi-provider support

## What are the system requirements?

Minimum requirements:
- 4 vCPU cores
- 8 GB RAM
- 50 GB storage
- Ubuntu 22.04 LTS (or similar)

For production, we recommend:
- 8 vCPU cores
- 16 GB RAM
- 200 GB storage

See [System Requirements](/installation/system-requirements) for details.

## How do I install Basix Foundations?

The easiest way is using Docker Compose. See the [Quick Start Guide](/get-started/quick-start) for a 5-minute setup, or the [Complete Installation Guide](/installation/installation-guide) for detailed instructions.

## Do I need a domain name?

A domain name is recommended for production but not required. You can access services via IP address for testing.

## What ports are used?

- **3000**: License Portal Frontend
- **3100**: Braix Frontend
- **8000**: Braix API
- **8001**: License Portal API
- **3021**: theThinx API
- **4200**: Documentation (docs-frontend)

## Is there a free trial?

Yes! Plugins in the marketplace have a 14-day free trial. See the [Marketplace](/license-portal/marketplace) for details.

## How do I get support?

- **Documentation**: This documentation site
- **Email**: support@braix.ir
- **Emergency**: ops@braix.ir (24/7 for critical issues)
- **FAQ**: Check other FAQ sections for specific topics

## Can I use Basix Foundations offline?

License Portal supports offline license validation. However, online features (marketplace, updates) require internet connectivity.

## Is my data secure?

Yes. Basix Foundations includes:
- License validation and protection
- Code obfuscation
- Hardware fingerprinting
- Audit logging
- Secure authentication

See [Security Overview](/security/security-overview) for details.

## How do I update Basix Foundations?

See the [Upgrade Guide](/installation/upgrade-guide) for step-by-step instructions.

## Can I customize the installation?

Yes! Basix Foundations is highly configurable. See the [Configuration Guide](/installation/docker-deployment#configuration) for options.

