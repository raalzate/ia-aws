# Research: Shadow Deployment

**Feature**: 020-shadow-deployment | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon SageMaker | `AWS::SageMaker::Endpoint`, `AWS::SageMaker::EndpointConfig` | Production + shadow variants |
| Amazon SageMaker | `AWS::SageMaker::Model` | Model artifacts for both variants |
| Amazon CloudWatch | `AWS::CloudWatch::Dashboard` | Variant comparison metrics |
| Amazon API Gateway | `AWS::ApiGateway::RestApi` | Expose inference endpoint |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
