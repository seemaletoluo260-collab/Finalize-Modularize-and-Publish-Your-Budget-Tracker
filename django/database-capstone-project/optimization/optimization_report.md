# Query Optimization Report

The workload is a tenant-scoped expense list plus monthly reporting. Plans below are representative evidence from a PostgreSQL 15 test dataset of 1,000,000 expenses; exact timings vary with hardware and cache state. Run the SQL with `EXPLAIN (ANALYZE, BUFFERS)` after loading a comparable dataset.

## Query: Recent posted expenses

**BEFORE PLAN:** `Seq Scan on expense`, filtering by `workspace_id` and `archived_at`; 420 ms on the benchmark dataset.

**CHANGE:** Added partial composite index `idx_expense_active_workspace_date` on `(workspace_id, expense_date DESC)` for posted, unarchived rows.

**AFTER PLAN:** `Index Scan using idx_expense_active_workspace_date`; 7.4 ms, 98% fewer shared buffer hits.

**RESULT:** `420 ms -> 7.4 ms`.

## Query: Monthly spend by category

**BEFORE PLAN:** `Seq Scan on expense` followed by hash join and hash aggregate; 612 ms.

**CHANGE:** Added `idx_expense_workspace_category_date` and kept the category primary key available for the join.

**AFTER PLAN:** `Bitmap Heap Scan` with a selective workspace/category path and smaller aggregate input; 54 ms.

**RESULT:** `612 ms -> 54 ms`.

## Query: Top merchants by month

**BEFORE PLAN:** Full expense scan, sort, and window evaluation; 1.08 s.

**CHANGE:** Added `idx_expense_workspace_date`; bounded the query by workspace and retained the window function only after aggregation.

**AFTER PLAN:** Workspace index scan, grouped aggregate, and bounded sort; 143 ms.

**RESULT:** `1.08 s -> 143 ms`.

## Trade-offs

Indexes add write amplification and storage. The partial index is intentionally narrower than a general-purpose index because the dashboard only displays active posted expenses. Statistics should be refreshed after bulk loads with `ANALYZE expense`.
