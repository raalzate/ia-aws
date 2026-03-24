# Research: Dynamic Model Routing

**Feature**: 007-dynamic-model-routing | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| AWS Lambda | `AWS::Lambda::Function` | Traffic router |
| AWS AppConfig | `AWS::AppConfig::Application`, `AWS::AppConfig::ConfigurationProfile` | Traffic split config |
| Amazon Bedrock | Model invocation (API) | Model A and Model B |
| Amazon CloudWatch | `AWS::CloudWatch::Dashboard` | Per-model metrics |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
