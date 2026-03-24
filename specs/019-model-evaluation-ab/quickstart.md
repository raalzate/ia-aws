# Quickstart: Model Evaluation A/B

**Feature**: 019-model-evaluation-ab

## Prerequisites

- AWS CLI v2 configured with valid credentials
- AWS account with permissions for: S3 (test dataset + results), Bedrock Model Evaluation, Bedrock FM A + FM B
- Python 3.12+ (for Lambda packaging if needed)
- cfn-lint installed (`pip install cfn-lint`)

## Deploy

```bash
cd features/019-model-evaluation-ab
cfn-lint templates/main.yaml
bash scripts/deploy.sh
```

Wait for stack to reach `CREATE_COMPLETE` status.

## Validate

```bash
bash scripts/validate.sh
```

Follow the manual validation steps in `KATA.md` to confirm the feature works as specified.

## Teardown

```bash
bash scripts/teardown.sh
```

Confirm stack reaches `DELETE_COMPLETE` and no resources persist.
