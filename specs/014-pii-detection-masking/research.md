# Research: PII Detection and Masking

**Feature**: 014-pii-detection-masking | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| AWS Lambda | `AWS::Lambda::Function` | Orchestration and PII masking |
| Amazon Comprehend | DetectPiiEntities (API) | PII entity detection |
| Amazon Bedrock | Model invocation (API) | Inference on masked text |
| Amazon API Gateway | `AWS::ApiGateway::RestApi` | Expose endpoint |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
