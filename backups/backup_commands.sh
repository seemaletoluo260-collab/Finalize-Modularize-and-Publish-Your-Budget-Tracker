#!/bin/bash

# Create backup directory
mkdir -p ~/backups

# Perform a PostgreSQL custom-format logical backup of the bootcamp database
pg_dump -Fc -f ~/backups/bootcamp.dump bootcamp

# List the contents of the backup archive
pg_restore --list ~/backups/bootcamp.dump | head
