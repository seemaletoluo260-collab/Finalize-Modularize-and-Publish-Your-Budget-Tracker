# Backup Strategy

## Logical Backups

Logical backups export database objects and data in a portable format. In PostgreSQL, `pg_dump` is used to create custom-format backups, which are useful for migrating data between versions and restoring individual objects.

## Backup Verification

Verification is critical to ensure a backup can actually be restored. The process includes listing backup contents, restoring into a test database, and confirming application-level data integrity.

## Backup Frequency Recommendations

- Full logical backups: daily or weekly depending on change volume.
- Critical systems: combine daily logical backups with frequent WAL archiving.
- Always document backup retention and rotate old backups safely.

## Off-site Backup Recommendations

- Store backups in a separate geographic location or cloud storage.
- Use secure transfer mechanisms such as `scp`, `s3`, or managed backup services.
- Off-site backups protect against site failures, hardware loss, and disaster scenarios.
