# Research: Document Validation for RAG

**Feature**: 004-document-validation-rag | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon S3 | `AWS::S3::Bucket` | Document upload and quarantine |
| AWS Lambda | `AWS::Lambda::Function` | Event trigger and orchestration |
| AWS Glue | `AWS::Glue::DataQualityRuleset` | Schema and quality validation |
| S3 Event | `AWS::S3::BucketNotification` | Trigger Lambda on upload |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
