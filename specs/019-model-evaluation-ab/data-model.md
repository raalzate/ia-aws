# Data Model: Model Evaluation A/B

**Feature**: 019-model-evaluation-ab | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Test Dataset | S3 Object | dataset_id, question_count, format (JSONL) |
| Evaluation Job | Bedrock EvaluationJob | job_id, model_a, model_b, status |
| Evaluation Result | S3 Object (report) | accuracy_a, accuracy_b, metrics_comparison |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
