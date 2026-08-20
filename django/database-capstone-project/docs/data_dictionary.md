# SpendWise Data Dictionary

## Relational Tables

| Table | Column | Type | Constraints | Business meaning |
|---|---|---|---|---|
| `app_user` | `user_id` | UUID | PK | Internal identity key |
| `app_user` | `email` | TEXT | UNIQUE, required | Login and notification address |
| `app_user` | `display_name` | TEXT | Required | Human-readable name |
| `app_user` | `password_hash` | TEXT | Required | One-way password hash; never plaintext |
| `workspace` | `workspace_id` | UUID | PK | Tenant boundary |
| `workspace` | `name` | TEXT | Required, length 2-120 | Team or household name |
| `workspace` | `reporting_timezone` | TEXT | Required | Timezone used for reporting periods |
| `workspace_member` | `workspace_id`, `user_id` | UUID | Composite PK, FKs | User membership in a tenant |
| `workspace_member` | `role` | TEXT | Allowed role list | Authorization level within workspace |
| `expense_category` | `category_id` | UUID | PK | Category identifier |
| `expense_category` | `workspace_id` | UUID | FK | Owning tenant |
| `expense_category` | `name` | TEXT | Unique per workspace | Food, travel, software, and similar grouping |
| `budget` | `budget_id` | UUID | PK | Monthly spending limit identifier |
| `budget` | `category_id` | UUID | Nullable scoped FK | Null means workspace-wide budget |
| `budget` | `budget_month` | DATE | First day of month | Reporting period |
| `budget` | `limit_amount` | NUMERIC(12,2) | Positive | Maximum planned spend |
| `expense` | `expense_id` | UUID | PK | Ledger transaction identifier |
| `expense` | `workspace_id` | UUID | FK, tenant key | Tenant owning the transaction |
| `expense` | `category_id` | UUID | Scoped FK | Classification of the transaction |
| `expense` | `created_by` | UUID | FK | User who entered it |
| `expense` | `amount` | NUMERIC(12,2) | Positive | Transaction value |
| `expense` | `currency` | CHAR(3) | ISO-style uppercase code | Currency of the amount |
| `expense` | `merchant` | TEXT | Required | Seller or payee |
| `expense` | `expense_date` | DATE | Required | Date the expense occurred |
| `expense` | `status` | TEXT | Enumerated | Review and settlement state |
| `expense` | `archived_at` | TIMESTAMPTZ | Nullable | Soft-archive timestamp |
| `audit_event` | `audit_id` | BIGINT | Identity PK | Immutable change record |
| `audit_event` | `old_data`, `new_data` | JSONB | Nullable | Before/after row snapshots |
| `audit_event` | `actor_user_id` | UUID | Nullable FK | Authenticated actor, if available |

## Relationships and Cardinality

- One `app_user` can create many `workspace` records; each workspace has one creator.
- `app_user` and `workspace` have a many-to-many relationship through `workspace_member`.
- One workspace owns many categories, budgets, and expenses.
- A category can classify many expenses and many budgets; a budget category is optional for workspace-wide limits.
- One expense can produce many audit events over its lifetime.
