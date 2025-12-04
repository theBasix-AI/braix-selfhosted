# New Administrator Guide

**Audience**: New system administrators  
**Last Updated**: 2025-12-01

Welcome! This guide will help you understand your responsibilities and get started with managing Basix Foundations.

## Your Role

As a system administrator, you are responsible for:

1. **System Health**: Ensuring all services are running properly
2. **User Management**: Creating and managing user accounts
3. **License Management**: Generating and managing licenses
4. **Security**: Maintaining security best practices
5. **Backups**: Ensuring regular backups are performed
6. **Updates**: Keeping the system up to date

## First Steps

### 1. Understand the Architecture

Read the [Overview](/get-started/overview) to understand how License Portal, Braix, and theThinx work together.

### 2. Complete Initial Setup

- [ ] Verify installation is complete
- [ ] Configure SSL/TLS certificates
- [ ] Set up email notifications
- [ ] Configure payment gateway (if needed)
- [ ] Review security settings

### 3. Create Your Admin Account

1. Register at the License Portal
2. Mark yourself as System Admin (via database or API)
3. Log in and verify admin access

### 4. Configure Essential Settings

- **Email**: [Email Configuration](/installation/docker-deployment#email-configuration)
- **SMS**: [SMS Configuration](/installation/docker-deployment#sms-configuration)
- **Payment**: [Payment Gateway](/license-portal/billing-invoices#payment-gateway)
- **Connectors**: [Connector Setup](/braix/connectors/)

## Daily Tasks

### Morning Checklist
- [ ] Check service health (all services running)
- [ ] Review error logs
- [ ] Check disk space
- [ ] Review license expirations

### Weekly Tasks
- [ ] Review user activity
- [ ] Check backup status
- [ ] Review security logs
- [ ] Update documentation if needed

### Monthly Tasks
- [ ] Review system performance
- [ ] Check for updates
- [ ] Review license usage
- [ ] Security audit

## Key Resources

### Documentation
- [Installation Guide](/installation/installation-guide) - Complete setup instructions
- [User Management](/license-portal/user-management) - Managing users
- [License Management](/license-portal/license-management) - License operations
- [Security Guide](/security/security-overview) - Security best practices
- [Operations Guide](/operations/monitoring) - Day-to-day operations

### Tools
- **Health Checks**: `/health` endpoints for each service
- **API Documentation**: `/docs` endpoints for interactive API docs
- **Logs**: `docker compose logs` for service logs

## Common Scenarios

### Adding a New User
1. Go to License Portal Admin Panel
2. Navigate to Users
3. Click "Add User"
4. Fill in details and assign role
5. User receives welcome email

### Generating a License
1. Go to License Portal Admin Panel
2. Navigate to Licenses
3. Click "Generate License"
4. Select customer and products
5. License key is generated and emailed

### Troubleshooting a Service
1. Check service logs: `docker compose logs <service-name>`
2. Check health endpoint
3. Review [Troubleshooting Guide](/troubleshooting/common-issues)
4. Contact support if needed

## Getting Help

- **Documentation**: This documentation site
- **FAQ**: [FAQ Section](/faq/general)
- **Support Email**: support@braix.ir
- **Emergency**: ops@braix.ir (24/7)

## Next Steps

1. Complete the [Installation Guide](/installation/installation-guide) if not done
2. Review [Security Overview](/security/security-overview)
3. Set up [Monitoring](/operations/monitoring)
4. Configure [Backups](/operations/backup-restore)

Welcome to Basix Foundations!

