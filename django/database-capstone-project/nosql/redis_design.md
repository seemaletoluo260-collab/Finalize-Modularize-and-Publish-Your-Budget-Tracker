# Redis Design

## Use Case

Redis stores short-lived dashboard summaries and request-rate counters. The PostgreSQL ledger remains authoritative; Redis is disposable and can be rebuilt after a restart.

## Key Design

| Key | Type | TTL | Value |
|---|---|---:|---|
| `spendwise:dashboard:{workspace_id}:{yyyy-mm}` | JSON string | 300 seconds | totals, budget utilization, and category leaderboard |
| `spendwise:ratelimit:{user_id}:{minute}` | String counter | 120 seconds | API request count |
| `spendwise:lock:report:{workspace_id}:{yyyy-mm}` | String with NX | 30 seconds | Prevents duplicate report refreshes |

The application always sets a workspace identifier in the key. Cache misses execute parameterized PostgreSQL queries and populate Redis. Cache invalidation occurs after a committed expense or budget change using an outbox/event handler; no user-visible authorization decision relies on a cache hit.

## Why Redis

Dashboard reads are repetitive and tolerate a few minutes of staleness, while counters and short-lived locks need atomic operations. Redis provides low-latency primitives without turning reporting tables into a write hotspot. A relational materialized view is a viable alternative, but it would add refresh work to PostgreSQL and is less suitable for rate limiting.
