# Backup & Restore

**Audience**: DevOps, System Administrators  
**Last Updated**: 2025-12-01

## Overview

This guide covers backup and restore procedures for Basix Foundations, ensuring data safety and business continuity.

## Backup Strategy

### Backup Types

- **Full Backup**: Complete system backup
- **Incremental Backup**: Changes since last backup
- **Differential Backup**: Changes since full backup
- **Continuous Backup**: Real-time replication

### Backup Frequency

- **Database**: Daily full, hourly incremental
- **Files**: Daily
- **Configuration**: On every change
- **Logs**: Weekly (archived)

## Database Backups

### PostgreSQL Backup

```bash
# Full backup
pg_dump -h localhost -U postgres -d braix_db -F c -f backup_$(date +%Y%m%d).dump

# Restore
pg_restore -h localhost -U postgres -d braix_db -c backup_20251201.dump
```

### TimescaleDB Backup

```bash
# Backup hypertables
pg_dump -h localhost -U postgres -d timescaledb -t metrics -F c -f metrics_backup.dump
```

### Automated Backups

```yaml
# docker-compose backup service
backup:
  image: postgres:15
  volumes:
    - ./backups:/backups
  command: >
    sh -c "
    while true; do
      pg_dump -h postgres -U postgres braix_db > /backups/backup_$$(date +%Y%m%d_%H%M%S).sql
      sleep 86400
    done
    "
```

## File Backups

### Application Files

- Configuration files
- Uploaded files
- Plugin packages
- Static assets

### Backup Script

```bash
#!/bin/bash
BACKUP_DIR="/backups/$(date +%Y%m%d)"
mkdir -p $BACKUP_DIR

# Backup application files
tar -czf $BACKUP_DIR/app_files.tar.gz /app/uploads /app/config

# Backup database
pg_dump -h localhost -U postgres braix_db > $BACKUP_DIR/database.sql

# Upload to remote storage
aws s3 cp $BACKUP_DIR s3://backups/braix/ --recursive
```

## Restore Procedures

### Database Restore

1. Stop application services
2. Restore database backup
3. Verify data integrity
4. Restart services
5. Test functionality

### Full System Restore

1. Provision new infrastructure
2. Restore database
3. Restore application files
4. Restore configuration
5. Verify all services
6. Test end-to-end

## Backup Storage

### Storage Options

- **Local**: Fast access, limited capacity
- **Cloud**: Scalable, off-site
- **Tape**: Long-term archival
- **Hybrid**: Combination approach

### Encryption

- Encrypt backups at rest
- Use strong encryption (AES-256)
- Secure key management
- Rotate encryption keys

## Testing Backups

### Regular Testing

- Test restore monthly
- Verify data integrity
- Check restore time
- Document procedures
- Update documentation

### Test Checklist

- [ ] Backup completes successfully
- [ ] Restore works correctly
- [ ] Data integrity verified
- [ ] Performance acceptable
- [ ] Procedures documented

## Disaster Recovery

### Recovery Plan

1. **RTO (Recovery Time Objective)**: 4 hours
2. **RPO (Recovery Point Objective)**: 1 hour
3. **Backup Locations**: Primary + 2 replicas
4. **Testing**: Monthly DR drills

### Recovery Procedures

- Document step-by-step procedures
- Maintain recovery runbooks
- Regular team training
- Update procedures based on changes

## Best Practices

- Automate backups
- Test restores regularly
- Encrypt backup data
- Store backups off-site
- Monitor backup success
- Document procedures
- Regular DR drills

## Next Steps

- [Monitoring](/operations/monitoring) - System monitoring
- [Troubleshooting](/troubleshooting/common-issues) - Common issues
