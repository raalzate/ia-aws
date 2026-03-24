# Research: Model Evaluation A/B

**Feature**: 019-model-evaluation-ab | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon S3 | `AWS::S3::Bucket` | Test dataset and evaluation results |
| Amazon Bedrock | Model Evaluation Job (API) | Automated model comparison |
| AWS IAM | `AWS::IAM::Role` | Evaluation job execution role |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
