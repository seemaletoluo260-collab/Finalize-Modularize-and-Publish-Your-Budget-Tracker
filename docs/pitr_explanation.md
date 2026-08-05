# Point-in-Time Recovery Explanation

## What Point-in-Time Recovery Is

Point-in-Time Recovery (PITR) is the process of restoring a database to a specific moment in time using a base backup plus WAL archives. It allows recovery from user errors, accidental deletes, or application bugs by replaying WAL records up to the desired timestamp.

## When Organizations Use PITR

Organizations use PITR when they need more than a full backup restore. Common use cases include recovering from accidental data deletion, recovering from logical corruption, and rolling back to a known-good point after a failed deployment.

## Advantages Compared to Restoring Only from Backups

- Restores can be targeted to a specific moment rather than the exact time the backup was taken.
- PITR reduces data loss by replaying WAL changes after the last base backup.
- It provides more flexibility for operational recovery and minimizes the need to re-create recent transactions manually.
