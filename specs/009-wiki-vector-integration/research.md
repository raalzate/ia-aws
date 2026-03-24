# Research: Wiki Vector Integration

**Feature**: 009-wiki-vector-integration | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon EventBridge | `AWS::Events::Rule` | Scheduled trigger |
| AWS Lambda | `AWS::Lambda::Function` | Wiki extraction and embedding orchestration |
| Amazon Bedrock | Embedding model (API) | Convert text to vectors |
| Amazon OpenSearch | `AWS::OpenSearchServerless::Collection` | Vector store |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
