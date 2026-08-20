# Demo Script

1. Start PostgreSQL and run `flyway clean migrate` against a disposable `capstone` database.
2. Run `SELECT * FROM expense LIMIT 3;` and show the V5 demo rows.
3. Set `app.workspace_id` to the Northstar Studio UUID and show that the expense list is visible.
4. Set it to a different workspace UUID and show that RLS returns no rows.
5. Update one expense inside a transaction with `app.user_id` set, then query `audit_event` to show the before/after record.
6. Run the monthly category query from `optimization/analytical_queries.sql` with `EXPLAIN (ANALYZE, BUFFERS)`.
7. Show `idx_expense_active_workspace_date` in `\di+` and compare the plan notes in `before_explain.md` and `after_explain.md`.
8. Run the Redis cache example and show a cache hit after the first dashboard request.
9. Insert one MongoDB activity event and query the tenant/time index.
10. Run `backup_script.sh`, restore to `capstone_restore`, and show the expense count and migration history.
