# Data Model: Financial Model Lifecycle

**Feature**: 003-financial-model-lifecycle | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Training Data | S3 Object | dataset_version, format, size |
| Training Job | SageMaker TrainingJob | job_id, hyperparameters, status |
| Model Version | Model Registry Package | version, status (pending/approved/rejected), metrics |
| Pipeline | CodePipeline | pipeline_id, stages, execution_status |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
