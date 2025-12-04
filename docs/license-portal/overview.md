# License Portal Overview

**Audience**: All users  
**Last Updated**: 2025-12-01

## Introduction

License Portal is the central hub for managing licenses, billing, and the marketplace for Basix Foundations products. It provides a complete solution for software license management, user administration, and plugin distribution.

## Key Features

### License Management
- Generate and manage software licenses
- Online and offline license validation
- License expiration tracking
- Hardware fingerprinting for license binding
- License revocation capabilities

### User Management
- User registration and authentication
- Role-based access control (RBAC)
- Two-factor authentication (2FA)
- User invitations and onboarding
- Session management

### Marketplace
- Browse available plugins and products
- Purchase one-time or subscription products
- Plugin installation and management
- Product reviews and ratings
- Multi-language product descriptions

### Billing & Payments
- Invoice generation
- Payment gateway integration (ZarinPal)
- Subscription management
- Payment history
- Refund processing

### Admin Panel
- Complete administrative interface
- User and license management
- Analytics dashboard
- System configuration
- Audit logs

## Architecture

License Portal consists of:

- **Frontend**: Next.js 14+ (TypeScript)
- **Backend**: FastAPI (Python)
- **Database**: PostgreSQL (main) + TimescaleDB (analytics)
- **Cache**: Redis
- **Queue**: Celery (for async tasks)

## Getting Started

1. **Installation**: [Installation Guide](/installation/installation-guide)
2. **Configuration**: [Docker Deployment](/installation/docker-deployment)
3. **User Management**: [User Management Guide](/license-portal/user-management)
4. **License Management**: [License Management Guide](/license-portal/license-management)

## Next Steps

- [User Management](/license-portal/user-management) - Learn how to manage users
- [License Management](/license-portal/license-management) - Generate and manage licenses
- [Marketplace](/license-portal/marketplace) - Browse and purchase plugins
- [API Reference](/license-portal/api-reference) - Integrate with License Portal API

