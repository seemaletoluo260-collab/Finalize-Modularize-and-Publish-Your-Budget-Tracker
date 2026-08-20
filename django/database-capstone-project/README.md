# SpendWise Database Capstone

SpendWise is a portfolio-ready multi-tenant expense platform. PostgreSQL owns users, workspaces, budgets, expenses, constraints, row-level security, and audit history. Redis accelerates disposable dashboard reads and rate limiting. MongoDB stores flexible activity events for product analytics.

## Objectives

- Demonstrate relational modeling and Flyway migrations.
- Show PostgreSQL indexes, partial indexes, triggers, RLS, and analytical SQL.
- Document principled Redis and MongoDB use cases.
- Provide security, backup, restore, and presentation evidence.

## Repository Structure

`requirements/` contains requirements and the ER diagram. `migrations/` contains V1-V5. `nosql/` documents the secondary stores. `optimization/` contains queries and plan evidence. `security/`, `backups/`, `presentation/`, and `docs/` contain operational and interview materials.

## Technologies

PostgreSQL 15+, Flyway, Redis 7+, MongoDB 7+/Atlas, Django/DRF prototype, Bash, and Docker.

## Setup

```bash
createdb capstone
flyway -url=jdbc:postgresql://localhost:5432/capstone \
  -user=postgres -password="$POSTGRES_PASSWORD" \
  -locations=filesystem:database-capstone-project/migrations migrate
```

Run the NoSQL services using the commands in `nosql/nosql_setup.md`. Configure `REDIS_URL`, `MONGODB_URI`, and database credentials through environment variables rather than committing secrets.

## Verify Migrations

```bash
flyway -url=jdbc:postgresql://localhost:5432/capstone \
  -user=postgres -password="$POSTGRES_PASSWORD" clean migrate
```

The destructive `clean` command is for a disposable development database only. Run `flyway info` afterward and confirm V1 through V5 are successful.

## Backup and Restore

```bash
bash backups/backup_script.sh
bash backups/restore_commands.sh backups/archive/capstone_YYYY-MM-DD.dump
```

Read `backups/backup_verification.md` for the restore rehearsal and evidence format. The application role is intentionally not a superuser; provisioning and backup use separate credentials.

## Evidence Note

The local workspace did not have `psql`/PostgreSQL available during authoring, and the existing Django test environment is missing `django-cors-headers`. The SQL, runbooks, and benchmark plans are prepared for execution in a PostgreSQL environment; representative plan values are labeled rather than presented as local execution results.
