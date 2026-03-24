# Data Model: Human-in-the-Loop

**Feature**: 013-human-in-the-loop | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| AI Response | Bedrock output | response_text, confidence_score |
| Review Request | SNS Message + SF Wait | request_id, response, reviewer_email |
| Approval | Step Functions callback | approved, edited_response, reviewer_id |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
