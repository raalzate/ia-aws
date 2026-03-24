# Data Model: WebSocket Streaming

**Feature**: 016-websocket-streaming | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| WebSocket Connection | API Gateway connection | connection_id, connected_at |
| Connection Store | DynamoDB Table | connection_id, user_id, ttl |
| Stream Chunk | Bedrock stream event | chunk_text, index, is_final |
| Message | Lambda event | connection_id, action, body |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
