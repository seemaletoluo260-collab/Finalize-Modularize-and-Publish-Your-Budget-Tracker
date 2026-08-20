# Security Report

- [x] Least-privilege roles implemented in `roles_and_permissions.sql`.
- [x] No application uses a superuser account; `spendwise_app` receives only application grants.
- [x] RLS enabled and forced on sensitive tenant tables.
- [x] Audit logging enabled by `V3__audit_and_triggers.sql`.
- [x] Sensitive fields are protected: passwords are stored as one-way hashes, receipt URLs are treated as private metadata, and secrets are environment variables.
- [x] Parameterized queries are documented in `optimization/analytical_queries.sql` using named bind parameters.
- [x] Backups and restore verification are documented in `backups/`.

## Threat Model Notes

The most important authorization boundary is `workspace_id`. The API authenticates the user, verifies membership, sets transaction-local `app.workspace_id` and `app.user_id`, and then executes queries. RLS remains a database backstop against a missed application predicate. Audit functions use `SECURITY DEFINER` with a fixed `search_path` to avoid object-shadowing attacks.

Production hardening still required: rotate credentials through a secret manager, enable TLS for PostgreSQL/Redis/MongoDB, apply dependency scanning, and review retention against legal requirements.
