# Data Model: Managed Knowledge Base

**Feature**: 008-managed-knowledge-base | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Document | S3 Object | doc_id, content_type, size |
| Knowledge Base | Bedrock KnowledgeBase | kb_id, embedding_model, chunking_strategy |
| Data Source | Bedrock DataSource | source_id, s3_bucket, sync_status |
| Vector Index | OpenSearch Collection | collection_id, index_name, vector_count |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
