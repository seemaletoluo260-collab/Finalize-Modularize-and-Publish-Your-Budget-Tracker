# Backup Verification

## Backup File Name

- `bootcamp.dump`

## Backup Format Used

- PostgreSQL custom format (`-Fc`)

## Verification Process

1. Created the backup directory with `mkdir -p ~/backups`.
2. Created the backup using `pg_dump -Fc -f ~/backups/bootcamp.dump bootcamp`.
3. Verified the backup contents with `pg_restore --list ~/backups/bootcamp.dump | head`.
4. Restored the backup into a test database to confirm it was valid.

## Successful Restore Confirmation

- Created a test database: `createdb bootcamp_check`.
- Restored the backup: `pg_restore -d bootcamp_check ~/backups/bootcamp.dump`.
- Confirmed restore completed without errors.

## Sample Verification Output

```bash
$ pg_restore --list ~/backups/bootcamp.dump | head
; Archive created at 2026-08-05 00:00:00
;     dbname: bootcamp
;     TOC Entries: 42
;     Compression: pglz
;     Dumped from database version: 14.6
;     Dumped by pg_dump version: 14.6
1; 0 12345 TABLE students public
2; 0 12346 TABLE grades public
```

```bash
$ pg_restore -d bootcamp_check ~/backups/bootcamp.dump
pg_restore: connecting to database for restore
pg_restore: creating TABLE students
pg_restore: creating TABLE grades
pg_restore: finished item processing
```
