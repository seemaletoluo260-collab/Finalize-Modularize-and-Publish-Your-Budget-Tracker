# Point-in-Time Recovery Steps

## 1. Stop PostgreSQL

- Stop the PostgreSQL service before restoring the base backup.

## 2. Restore the Base Backup

- Restore the base backup created by `pg_basebackup` into the PostgreSQL data directory.

## 3. Configure Restore Command

- Set `restore_command` in `recovery.conf` or `postgresql.auto.conf`:

```conf
restore_command = 'cp ~/backups/wal/%f %p'
```

## 4. Set Recovery Target Time

- Configure the recovery target time using the timestamp captured during the disaster simulation.

```conf
recovery_target_time = 'YYYY-MM-DD HH:MM:SS'
```

## 5. Restart PostgreSQL

- Start PostgreSQL after placing the recovery configuration file and ensuring WAL archives are available.

## 6. Verify Data Recovery

- Verify recovery by checking the restored data:

```sql
SELECT count(*) FROM students;
```

- Confirm the row count matches the state before the accidental deletion.
