# Architecture

Users access the SpendWise web/API layer over HTTPS. The application authenticates users, resolves their workspace membership, sets transaction-local PostgreSQL context, and performs parameterized queries. PostgreSQL is the transactional source of truth for users, tenants, budgets, expenses, and regulated audit events.

Redis sits beside PostgreSQL as a disposable cache for dashboard summaries and rate limiting. MongoDB receives append-only product activity events with flexible payloads. A background worker handles cache invalidation and telemetry delivery after database commits.

Security is layered: application authorization, PostgreSQL roles, tenant RLS, scoped foreign keys, constraints, audit triggers, TLS, and environment-managed secrets.
