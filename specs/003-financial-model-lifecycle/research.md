# Research: Financial Model Lifecycle

**Feature**: 003-financial-model-lifecycle | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon S3 | `AWS::S3::Bucket` | Training data and model artifacts |
| Amazon SageMaker | `AWS::SageMaker::Model`, `AWS::SageMaker::ModelPackageGroup` | Training and model registry |
| AWS CodePipeline | `AWS::CodePipeline::Pipeline` | Automated re-training pipeline |
| Amazon Bedrock | Custom model import (API-driven) | Deploy fine-tuned model |
| AWS IAM | `AWS::IAM::Role` | Pipeline and training execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
