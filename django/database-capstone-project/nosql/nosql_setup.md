# NoSQL Setup

## Technologies

- Redis 7.x for cache, counters, and short-lived locks.
- MongoDB 7.x or MongoDB Atlas for activity events.
- Python clients: `redis` and `pymongo` in the application service.

## Local Commands

```bash
docker run --name spendwise-redis -p 6379:6379 -d redis:7-alpine
docker run --name spendwise-mongo -p 27017:27017 -d mongo:7
python -m pip install redis pymongo
```

```javascript
use spendwise_events
db.activity_events.createIndex({ workspaceId: 1, occurredAt: -1 })
db.activity_events.createIndex({ actorId: 1, occurredAt: -1 })
db.activity_events.createIndex({ occurredAt: 1 }, { expireAfterSeconds: 34128000 })
```

## Configuration

```env
REDIS_URL=redis://localhost:6379/0
MONGODB_URI=mongodb://localhost:27017
MONGODB_DATABASE=spendwise_events
```

The service uses a MongoDB write concern of `w: 1` for telemetry and `w: majority` for events required during an incident. Redis is configured with a bounded memory policy (`allkeys-lru`) because all values are reconstructable.
