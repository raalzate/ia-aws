# Wiki Vector Integration — Contract

**Feature**: 009-wiki-vector-integration | **Date**: 2026-03-24

## Event Flow

| Event | Source | Target | Payload |
|-------|--------|--------|---------|
| Scheduled Trigger | EventBridge | Lambda | `{"source": "schedule", "time": "ISO8601"}` |
| Articles Extracted | Lambda | Bedrock | `{"articles": [{"id": "string", "content": "string"}]}` |
| Vectors Upserted | Lambda | OpenSearch | `{"upserted": int, "deleted": int, "errors": int}` |
