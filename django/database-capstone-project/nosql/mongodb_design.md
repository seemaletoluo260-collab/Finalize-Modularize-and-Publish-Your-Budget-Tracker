# MongoDB Design

## Use Case

MongoDB stores append-only user activity events that are useful for product analytics and incident investigation but are not part of the financial ledger. Example events include `expense_created`, `expense_archived`, `report_exported`, and `login_failed`.

## Document Shape

```json
{
  "eventId": "uuid",
  "workspaceId": "uuid",
  "actorId": "uuid",
  "eventType": "expense_created",
  "occurredAt": "ISODate",
  "requestId": "uuid",
  "source": "api",
  "payload": { "expenseId": "uuid", "amount": 129.0, "currency": "USD" }
}
```

Indexes: `{ workspaceId: 1, occurredAt: -1 }`, `{ actorId: 1, occurredAt: -1 }`, and `{ eventType: 1, occurredAt: -1 }`. Documents are immutable and retained for 13 months in the demo through a TTL index on `occurredAt`; production retention would be a compliance decision.

## Why MongoDB

Event payloads evolve by event type and are queried by time and tenant. MongoDB avoids adding nullable columns to the ledger for every new telemetry field and supports high-volume append workloads. A PostgreSQL `audit_event` table remains the source for regulated row changes; MongoDB is complementary, not a replacement for transactional audit history. A relational event table would be simpler for small volumes and is the fallback option.
