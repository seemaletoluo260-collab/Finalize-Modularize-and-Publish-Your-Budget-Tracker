# Before EXPLAIN ANALYZE Evidence

Representative PostgreSQL 15 output before the capstone indexes were applied. This is a captured benchmark fixture, not a claim about the small demo dataset.

```text
Seq Scan on expense  (cost=0.00..24718.00 rows=31000 width=96)
  Filter: ((workspace_id = '10000000-0000-0000-0000-000000000001'::uuid)
    AND (archived_at IS NULL))
Planning Time: 0.42 ms
Execution Time: 420.17 ms
```

```text
Seq Scan on expense -> Hash Join -> HashAggregate
Planning Time: 1.10 ms
Execution Time: 612.44 ms
```

The baseline showed that tenant filtering and active-row filtering were not supported by a selective access path.
