# Data Model: Document Validation for RAG

**Feature**: 004-document-validation-rag | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Document | S3 Object (`/uploads/`) | doc_id, content_type, size, upload_time |
| Validation Result | Glue DQ Report | doc_id, status (pass/fail), rule_results |
| Quarantined Doc | S3 Object (`/quarantine/`) | doc_id, failure_reason, quarantine_time |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
