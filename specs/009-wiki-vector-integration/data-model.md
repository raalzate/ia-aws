# Data Model: Wiki Vector Integration

**Feature**: 009-wiki-vector-integration | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Wiki Article | External API object | article_id, title, content, last_modified |
| Embedding | Bedrock embedding output | article_id, vector, model_id |
| Vector Record | OpenSearch document | article_id, vector, metadata, indexed_at |
| Sync Schedule | EventBridge Rule | cron_expression, enabled |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
