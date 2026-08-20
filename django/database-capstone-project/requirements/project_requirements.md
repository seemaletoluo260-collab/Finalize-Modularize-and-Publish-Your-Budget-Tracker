# SpendWise: Multi-Tenant Expense Intelligence Platform

## Problem Statement

Small teams often track expenses in spreadsheets that provide weak ownership controls, inconsistent categories, and little auditability. SpendWise provides a secure, multi-tenant expense ledger with budgets, reporting, and an operational data platform that can scale beyond a single-user prototype.

## Business Requirements

1. A workspace can manage expenses for a team and keep tenant data isolated.
2. Owners can invite members and assign workspace roles.
3. Users can record, categorize, review, and archive expenses.
4. Teams can define budgets by category and monitor actual spend against limits.
5. Managers can view period summaries and top spending categories.
6. Every sensitive change must be attributable to an actor and timestamp.
7. The platform must support PostgreSQL as the system of record, Redis for low-latency reads, and MongoDB for append-only activity events.

## Functional Requirements

- Create workspaces and memberships with `owner`, `admin`, `member`, and `viewer` roles.
- Create active expense categories and budgets per workspace.
- Record expenses with amount, currency, merchant, category, transaction date, and optional receipt URL.
- Enforce positive monetary amounts and valid ISO currency codes.
- Query expenses by workspace, date range, category, and status.
- Calculate monthly totals, budget utilization, and category rankings.
- Soft-archive expenses without losing audit history.
- Record inserts, updates, and deletes in an audit table.
- Apply tenant-aware row-level security policies.

## Non-Functional Requirements

- PostgreSQL 15+ with Flyway-compatible versioned migrations.
- UTC timestamps and `NUMERIC(12,2)` monetary values.
- Least-privilege database roles; the application must not connect as a superuser.
- Indexes must support the main list and reporting access paths.
- Backups use compressed custom-format `pg_dump`; restores are rehearsed.
- API queries are parameterized and secrets are supplied through environment variables.
- Target recovery objectives: RPO 24 hours for the demo and RTO 30 minutes.

## User Roles

| Role | Capabilities |
|---|---|
| Owner | Full workspace administration, billing, members, and data |
| Admin | Manage categories, budgets, and members; read/write expenses |
| Member | Create and edit their own expenses; read workspace reporting |
| Viewer | Read-only access to workspace expenses and reports |
| Platform operator | Operational backup, restore, and monitoring access; no routine application data access |

## Assumptions and Constraints

- A user may belong to multiple workspaces, but every expense belongs to exactly one workspace.
- A workspace uses one reporting timezone and may contain expenses in multiple ISO currencies.
- Currency conversion is outside this capstone; reports group by currency.
- Receipt files are stored in object storage; PostgreSQL stores only a URL and metadata.
- The existing Django demo remains compatible with SQLite for local UI work, while these migrations target the capstone PostgreSQL database.
- Flyway runs migrations in filename order against a database named `capstone`.
