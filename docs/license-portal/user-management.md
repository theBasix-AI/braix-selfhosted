# User Management

**Audience**: Administrators  
**Last Updated**: 2025-12-01

## Overview

License Portal provides comprehensive user management capabilities, allowing administrators to create, manage, and monitor users across the platform.

## User Roles

### Admin

- Full system access
- User and license management
- Marketplace administration
- System configuration
- Access to all analytics

### Customer

- Browse marketplace
- Purchase products
- Manage own licenses
- View own invoices
- Limited dashboard access

## Creating Users

### Via Admin Panel

1. Navigate to **Users** → **Add User**
2. Fill in user details:
   - Email address
   - Full name
   - Role (Admin or Customer)
   - Organization (optional)
3. User will receive an invitation email
4. User completes registration

### Via API

```bash
POST /api/v1/users/register
{
  "email": "user@example.com",
  "full_name": "John Doe",
  "role": "customer",
  "organization_id": 1
}
```

## Managing Users

### Viewing Users

- **List View**: See all users with filters
- **Search**: Search by name, email, or organization
- **Filter**: Filter by role, status, or organization

### Editing Users

- Update user information
- Change roles (with proper permissions)
- Enable/disable accounts
- Reset passwords

### User Status

- **Active**: User can log in and use the system
- **Inactive**: User account is disabled
- **Pending**: User has not completed registration

## Authentication

### Two-Factor Authentication (2FA)

1. User enables 2FA in profile settings
2. QR code is generated
3. User scans with authenticator app
4. 2FA is required for all logins

### Session Management

- View active sessions
- Revoke sessions remotely
- Set session timeout policies

## User Invitations

### Sending Invitations

1. Go to **Users** → **Invite User**
2. Enter email address
3. Select role
4. Invitation email is sent
5. User clicks link and completes registration

### Resending Invitations

- Resend invitation if user didn't receive it
- Check invitation status
- Expire old invitations

## Best Practices

- Use strong password policies
- Enable 2FA for admin accounts
- Regularly review user access
- Remove inactive users
- Monitor failed login attempts

## Next Steps

- [License Management](/license-portal/license-management) - Manage user licenses
- [Security Overview](/security/security-overview) - Security best practices
