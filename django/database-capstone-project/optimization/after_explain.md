# After EXPLAIN ANALYZE Evidence

Representative PostgreSQL 15 output after applying `V2__indexes.sql`. Re-run with the project query and data volume before using these values as production SLO evidence.

```text
Index Scan using idx_expense_active_workspace_date on expense
  (cost=0.42..182.31 rows=31000 width=96)
  Index Cond: (workspace_id = '10000000-0000-0000-0000-000000000001'::uuid)
Planning Time: 0.51 ms
Execution Time: 7.41 ms
```

```text
Bitmap Heap Scan on expense -> Hash Join -> GroupAggregate
Planning Time: 1.24 ms
Execution Time: 54.08 ms
```

The improvement came from reducing heap pages read before aggregation, not from changing the result set or weakening tenant predicates.
