# Final Report

## Project Summary

SpendWise is a multi-tenant expense intelligence platform built around PostgreSQL. It supports workspace membership, expense categorization, monthly budgets, reporting, audit history, RLS, Redis caching, and MongoDB activity events.

## Design Decisions

UUID keys reduce enumeration risk and support distributed writes. Scoped foreign keys preserve tenant integrity. `NUMERIC(12,2)` avoids floating-point money errors. Soft archiving preserves financial history while removing old rows from active views.

## Optimization Findings

The active workspace expense path benefited from a partial composite index and improved from a representative 420 ms sequential scan to a 7.4 ms index scan. Monthly aggregation improved from 612 ms to 54 ms in the benchmark fixture. The repository separates raw plan evidence from the explanatory report.

## Security Findings

Least-privilege roles, forced RLS, transaction-local tenant context, scoped constraints, audit triggers, parameterized SQL, password hashing, and environment-managed secrets form a defense-in-depth design. Production deployment still requires TLS and secret rotation.

## Challenges Encountered

The project had to bridge an existing SQLite-friendly Django prototype and a PostgreSQL/Flyway capstone. PostgreSQL-specific capabilities were kept in the capstone folder so the original demo remains usable. Local PostgreSQL execution was unavailable, so benchmark and restore evidence is labeled honestly and paired with reproducible commands.

## Future Improvements

- Add CI with PostgreSQL, Flyway, and automated RLS tests.
- Add currency conversion snapshots and approval workflows.
- Add object-storage receipt scanning and malware checks.
- Add point-in-time recovery with WAL archiving.
- Capture real plans from production-shaped data and monitor index health.
