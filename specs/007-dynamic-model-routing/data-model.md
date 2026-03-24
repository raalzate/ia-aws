# Data Model: Dynamic Model Routing

**Feature**: 007-dynamic-model-routing | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Traffic Config | AppConfig Profile | model_a_pct, model_b_pct, version |
| Request | Lambda Invocation | request_id, routed_to, timestamp |
| Model Response | Bedrock InvokeModel | model_id, latency, tokens_used |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
