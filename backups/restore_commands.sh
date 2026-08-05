#!/bin/bash

# Create a test database to restore into
createdb bootcamp_check

# Restore the backup into the check database
pg_restore -d bootcamp_check ~/backups/bootcamp.dump
