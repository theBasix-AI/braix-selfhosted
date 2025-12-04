# License Management

**Audience**: Administrators  
**Last Updated**: 2025-12-01

## Overview

License Portal provides comprehensive license management capabilities, allowing you to generate, validate, and manage software licenses for Basix Foundations products.

## License Types

### Standard License

- Single installation
- Hardware-bound
- Online validation required
- Expiration date

### Enterprise License

- Multiple installations
- Flexible hardware binding
- Offline validation support
- Custom expiration

### Trial License

- Limited duration (typically 30 days)
- Full feature access
- Automatic expiration
- Can be converted to standard license

## Generating Licenses

### Via Admin Panel

1. Navigate to **Licenses** → **Generate License**
2. Select product
3. Choose license type
4. Set expiration date
5. Assign to user or organization
6. Generate license key

### License Key Format

```
BASIX-XXXX-XXXX-XXXX-XXXX
```

Each license key is unique and cryptographically signed.

## License Validation

### Online Validation

- Real-time validation against license server
- Automatic expiration checks
- Revocation support
- Usage tracking

### Offline Validation

- Hardware fingerprinting
- Periodic online checks
- Grace period for offline use
- Automatic sync when online

## Hardware Binding

### How It Works

1. System generates hardware fingerprint
2. Fingerprint includes:
   - CPU ID
   - Motherboard serial
   - MAC address
   - Disk serial numbers
3. License is bound to fingerprint
4. Validation checks fingerprint match

### Changing Hardware

- Contact support for hardware change
- Provide old and new fingerprints
- License can be transferred
- Temporary grace period provided

## License Lifecycle

### Active

- License is valid and in use
- All features available
- Regular validation checks

### Expired

- License has passed expiration date
- Features may be limited
- Can be renewed

### Revoked

- License has been manually revoked
- Immediate access termination
- Cannot be reactivated

### Suspended

- Temporary suspension
- Usually for billing issues
- Can be reactivated

## Managing Licenses

### Viewing Licenses

- List all licenses
- Filter by status, product, or user
- Search by license key
- View license details

### Editing Licenses

- Extend expiration date
- Change license type
- Transfer to different user
- Add notes

### Revoking Licenses

1. Select license
2. Click **Revoke**
3. Confirm revocation
4. License is immediately invalidated
5. User is notified

## License Analytics

### Usage Statistics

- Active licenses count
- Expiration timeline
- Revocation rate
- Product distribution

### Reports

- License expiration report
- Usage report
- Revenue report
- Compliance report

## Best Practices

- Set appropriate expiration dates
- Monitor license usage
- Regular compliance audits
- Keep license records
- Document license transfers

## Next Steps

- [Marketplace](/license-portal/marketplace) - Purchase products and plugins
- [Security Overview](/security/security-overview) - License security features
