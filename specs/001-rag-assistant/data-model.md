# Data Model: RAG Assistant

**Feature**: 001-rag-assistant | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Query | API Gateway request / Lambda event | request_id, query_text, timestamp |
| Document | S3 Object | doc_id, content_type, size, upload_time |
| Knowledge Fragment | OpenSearch document (via Bedrock KB) | fragment_id, doc_id, vector, text, metadata |
| Augmented Prompt | Lambda internal | query + retrieved fragments |
| Response | API Gateway response | response_text, source_fragments, model_id |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
