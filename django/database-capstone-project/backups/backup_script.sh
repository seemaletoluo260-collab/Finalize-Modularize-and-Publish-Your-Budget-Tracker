#!/usr/bin/env bash
set -euo pipefail

: "${PGHOST:=localhost}"
: "${PGPORT:=5432}"
: "${PGUSER:=spendwise_backup}"
: "${PGDATABASE:=capstone}"
BACKUP_DIR="${BACKUP_DIR:-backups/archive}"
mkdir -p "$BACKUP_DIR"

OUTPUT="$BACKUP_DIR/capstone_$(date +%F).dump"
pg_dump -Fc -f "$OUTPUT" "$PGDATABASE"
pg_restore --list "$OUTPUT" > "$OUTPUT.toc"
sha256sum "$OUTPUT" > "$OUTPUT.sha256"
echo "Backup created and catalogued: $OUTPUT"
