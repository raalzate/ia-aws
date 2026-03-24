# Data Model: Token Cost Monitoring

**Feature**: 018-token-cost-monitoring | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Invocation Log | CloudWatch Log Entry | model_id, input_tokens, output_tokens, timestamp |
| Cost Metric | CloudWatch Custom Metric | model_id, cost_usd, period |
| Budget Alarm | CloudWatch Alarm | threshold_usd, period, notification_arn |
| Dashboard | CloudWatch Dashboard | widgets: cost_by_model, cost_by_day, cumulative |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
