# Research: Ticket Summarization PoC

**Feature**: 002-ticket-summarization | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon S3 | `AWS::S3::Bucket` | Store raw tickets and generated summaries |
| Amazon SageMaker | `AWS::SageMaker::NotebookInstance` | Interactive notebook for orchestration |
| Amazon Bedrock | Model access (no CFN resource) | Foundation model for summarization |
| AWS IAM | `AWS::IAM::Role` | Execution roles for SageMaker and Bedrock access |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
