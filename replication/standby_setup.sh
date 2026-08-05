#!/bin/bash

# Initialize standby server from primary using streaming replication
pg_basebackup -h 127.0.0.1 -U replicator -D ~/standby -R -P

# The -R flag creates a standby.signal file and writes primary connection settings to postgresql.auto.conf,
# enabling automatic streaming replication startup on the standby server.
