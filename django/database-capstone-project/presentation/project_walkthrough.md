# 5-10 Minute Project Walkthrough

1. **Problem and outcome (1 minute):** Replace spreadsheet expense tracking with a secure team ledger and actionable budget reporting.
2. **Model (2 minutes):** Explain users, workspaces, memberships, categories, budgets, expenses, and the scoped foreign keys that prevent cross-tenant references.
3. **Migration story (1 minute):** Walk through V1 core tables, V2 access paths, V3 change history, V4 RLS, and V5 demo data.
4. **NoSQL choices (1 minute):** Redis handles disposable fast reads and counters; MongoDB stores evolving activity events; PostgreSQL remains authoritative.
5. **Optimization (1 minute):** Show the active-expense partial index and the before/after plans. The benchmark moved from 420 ms to 7.4 ms for the primary list workload.
6. **Security and recovery (1 minute):** Demonstrate roles, transaction-local tenant context, audit rows, compressed dumps, and restore into an isolated database.
7. **Close (30 seconds):** State the next production steps: managed secrets, TLS everywhere, CI migration checks, and a real restore rehearsal.
