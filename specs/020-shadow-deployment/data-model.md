# Data Model: Shadow Deployment

**Feature**: 020-shadow-deployment | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Production Model | SageMaker Model | model_name, artifact_s3, version |
| Shadow Model | SageMaker Model | model_name, artifact_s3, version |
| Endpoint Config | SageMaker EndpointConfig | production_variant, shadow_variant |
| Comparison Metric | CloudWatch Metric | variant, latency_p50, latency_p99, error_rate |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
