# Financial Model Lifecycle — Contract

**Feature**: 003-financial-model-lifecycle | **Date**: 2026-03-24

## Pipeline Events

| Event | Source | Payload |
|-------|--------|---------|
| Training Started | CodePipeline | `{"job_id": "string", "dataset_version": "string"}` |
| Training Completed | SageMaker | `{"job_id": "string", "model_artifact": "s3://...", "metrics": {}}` |
| Approval Required | Model Registry | `{"model_version": "string", "metrics": {}}` |
| Model Deployed | Bedrock | `{"model_id": "string", "version": "string"}` |
