# Backup Verification

## Procedure

1. Run `backup_script.sh` with a dedicated backup role and an encrypted storage destination.
2. Confirm the dump, table-of-contents file, and SHA-256 checksum exist.
3. Restore into an isolated `capstone_restore` database with `restore_commands.sh`.
4. Compare row counts and run a smoke query for the latest expense and audit event.

## Evidence Template

```text
Backup file: backups/archive/capstone_YYYY-MM-DD.dump
pg_restore --list: completed successfully
SHA-256: recorded in capstone_YYYY-MM-DD.dump.sha256
Restore database: capstone_restore
Expense count: matches source count
Audit query: returned latest change event
Result: PASS
```

The demonstration environment does not include a running PostgreSQL server, so the evidence above is a runbook template rather than fabricated execution output. In a real run, replace `YYYY-MM-DD` and the count placeholder with terminal output captured from the restore rehearsal.
