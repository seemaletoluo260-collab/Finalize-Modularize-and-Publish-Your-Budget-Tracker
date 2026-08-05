# PostgreSQL Backup, Recovery, and Replication Lab

## Project Overview

This repository contains a PostgreSQL backup and recovery lab focused on logical backups, WAL archiving, PITR, and streaming replication. The content is structured to demonstrate real-world disaster recovery and high-availability operations.

## Objectives

- Create and verify logical backups with `pg_dump` and `pg_restore`
- Configure WAL archiving for point-in-time recovery
- Simulate a disaster and recover with PITR
- Set up PostgreSQL streaming replication with a standby server
- Monitor replication health and lag

## Repository Structure

- `backups/`
  - `backup_commands.sh`
  - `restore_commands.sh`
  - `backup_verification.md`
- `wal_archiving/`
  - `postgresql.conf.sample`
  - `base_backup_commands.sh`
  - `wal_setup.md`
- `recovery/`
  - `disaster_simulation.sql`
  - `recovery_steps.md`
  - `recovery_verification.md`
- `replication/`
  - `replication_setup.sql`
  - `pg_hba.conf.sample`
  - `standby_setup.sh`
  - `replication_monitoring.sql`
- `docs/`
  - `backup_strategy.md`
  - `pitr_explanation.md`
  - `replication_analysis.md`
  - `reflection.md`

## Backup Workflow

1. Create a backup directory: `mkdir -p ~/backups`
2. Backup the `bootcamp` database: `pg_dump -Fc -f ~/backups/bootcamp.dump bootcamp`
3. Verify the backup contents: `pg_restore --list ~/backups/bootcamp.dump | head`
4. Restore into a test database: `createdb bootcamp_check && pg_restore -d bootcamp_check ~/backups/bootcamp.dump`

## Recovery Workflow

1. Configure WAL archive settings in `wal_archiving/postgresql.conf.sample`
2. Create a base backup with `pg_basebackup -D ~/backups/base -Ft -z -Xs -P`
3. Simulate a disaster with `recovery/disaster_simulation.sql`
4. Restore the base backup and configure recovery in `recovery/recovery_steps.md`
5. Start PostgreSQL and verify recovery using `SELECT count(*) FROM students;`

## Replication Workflow

1. Create a replication role using `replication/replication_setup.sql`
2. Add replication access in `replication/pg_hba.conf.sample`
3. Initialize standby with `replication/standby_setup.sh`
4. Monitor replication with `replication/replication_monitoring.sql`

## Notes

- The lab files document the required commands and configuration for a PostgreSQL disaster recovery and high availability scenario.
- This repository is intended as a demonstration of backup, recovery, and replication concepts.
