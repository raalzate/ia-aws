# Model Evaluation A/B — Contract

**Feature**: 019-model-evaluation-ab | **Date**: 2026-03-24

## Evaluation Interface

### Create Evaluation Job
```bash
aws bedrock create-evaluation-job \
  --job-name "model-comparison" \
  --role-arn {role_arn} \
  --evaluation-config '{"automated": {"datasetMetricConfigs": [...]}}' \
  --inference-config '{"models": [{"bedrockModel": {"modelIdentifier": "model-a"}}, {"bedrockModel": {"modelIdentifier": "model-b"}}]}'
```

### Output Report (S3)
```json
{"model_a": {"accuracy": 0.85, "robustness": 0.90}, "model_b": {"accuracy": 0.82, "robustness": 0.88}, "winner": "model_a"}
```
