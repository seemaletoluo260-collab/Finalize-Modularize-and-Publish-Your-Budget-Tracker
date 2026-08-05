# Replication Analysis

## Why Replication is Important

Replication provides a live copy of the database for high availability, failover, and read scaling. It helps keep the system available when the primary server is unavailable.

## Difference Between Backups and Replication

- Backups provide a point-in-time snapshot for recovery.
- Replication provides a continuous copy of live data for availability and redundancy.
- Backups are for recovery from data loss or corruption; replication is for minimizing downtime and providing failover.

## Benefits of Streaming Replication

- Near real-time replication of WAL records from primary to standby.
- Standby servers can take over quickly in failover scenarios.
- Allows read-only queries on standby replicas when configured.

## Scenarios Where Replication Improves Availability

- Primary server failure or crash.
- Planned maintenance on the primary host.
- Load distribution by offloading read queries.
