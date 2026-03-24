# Data Model: Model Fallback Architecture

**Feature**: 006-model-fallback-architecture | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Request | Step Functions Execution | execution_id, input, model_target |
| Primary Invocation | Bedrock InvokeModel | model_id, latency, status |
| Fallback Invocation | Bedrock InvokeModel | model_id, latency, triggered_by |
| Failover Event | CloudWatch Metric | timestamp, primary_error, fallback_model |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
