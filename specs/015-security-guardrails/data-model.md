# Data Model: Security Guardrails

**Feature**: 015-security-guardrails | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Guardrail | Bedrock Guardrail | guardrail_id, version, policies |
| Policy | Guardrail config | topic_filters, content_filters, word_filters |
| Query Evaluation | Guardrail output | action (ALLOW/BLOCK), matched_policies |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
