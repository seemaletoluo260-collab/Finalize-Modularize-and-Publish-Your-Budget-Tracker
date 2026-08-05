#!/bin/bash

# Create WAL archive directory
mkdir -p ~/backups/wal

# Restart PostgreSQL to apply WAL archive settings
sudo systemctl restart postgresql

# Take a base backup in tar format, compress it, include WAL, and show progress
pg_basebackup -D ~/backups/base -Ft -z -Xs -P
