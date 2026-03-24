# Quickstart: Financial Model Lifecycle

**Feature**: 003-financial-model-lifecycle

## Prerequisites

- AWS CLI v2 configured with valid credentials
- AWS account with permissions for: S3 (training data), SageMaker (training + registry), CodePipeline, Bedrock (custom model)
- Python 3.12+ (for Lambda packaging if needed)
- cfn-lint installed (`pip install cfn-lint`)

## Deploy

```bash
cd features/003-financial-model-lifecycle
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
