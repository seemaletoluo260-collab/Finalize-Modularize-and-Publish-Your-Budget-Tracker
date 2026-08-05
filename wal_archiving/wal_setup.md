# WAL Archiving Setup

## What is WAL?

WAL stands for Write-Ahead Log. PostgreSQL writes all changes to WAL files before applying them to the database files. This ensures durability and enables recovery from crashes.

## Why WAL Archiving is Needed

WAL archiving is needed to preserve every transaction log file after it is filled. With archived WAL files, a DBA can recover the database to any point in time or replay changes after restoring a base backup.

## How PITR Depends on WAL Archives

Point-in-Time Recovery (PITR) depends on having a base backup plus a continuous stream of WAL archives. The base backup gives you the database state at the backup time, and the WAL archives let you replay all transactions up to the desired recovery target time.

## What `pg_basebackup` Accomplishes

`pg_basebackup` creates a consistent base backup of the PostgreSQL cluster. It copies the data directory and includes WAL records needed to make the backup consistent. Using `-Ft -z -Xs -P` creates a tar archive, compresses it, includes WAL files, and shows progress.
