# Data Model: Ticket Summarization PoC

**Feature**: 002-ticket-summarization | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Ticket | S3 Object (`/tickets/`) | ticket_id, content, timestamp |
| Summary | S3 Object (`/outputs/`) | ticket_id, summary_text, model_id, generated_at |
| Notebook | SageMaker NotebookInstance | Instance type, IAM role |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
