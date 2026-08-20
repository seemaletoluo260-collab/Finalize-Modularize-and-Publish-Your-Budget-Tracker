#!/usr/bin/env bash
set -euo pipefail

# Restore into a disposable database first; never overwrite production blindly.
export PGHOST="${PGHOST:-localhost}"
export PGPORT="${PGPORT:-5432}"
export PGUSER="${PGUSER:-spendwise_restore}"
export PGDATABASE="${PGDATABASE:-capstone_restore}"
BACKUP_FILE="${1:?Usage: restore_commands.sh path/to/capstone_YYYY-MM-DD.dump}"

dropdb --if-exists "$PGDATABASE"
createdb "$PGDATABASE"
pg_restore --clean --if-exists --no-owner --dbname "$PGDATABASE" "$BACKUP_FILE"
psql --dbname "$PGDATABASE" --command "SELECT count(*) AS expenses FROM expense;"
psql --dbname "$PGDATABASE" --command "SELECT version, description, success FROM flyway_schema_history ORDER BY installed_rank;" || true
echo "Restore verification completed for $PGDATABASE"
