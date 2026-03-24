# Research: Model Fallback Architecture

**Feature**: 006-model-fallback-architecture | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| AWS Step Functions | `AWS::StepFunctions::StateMachine` | Orchestration with try/catch |
| Amazon Bedrock | Model invocation (API) | Primary and secondary FM |
| Amazon CloudWatch | `AWS::CloudWatch::Alarm` | Failover event monitoring |
| AWS Lambda | `AWS::Lambda::Function` | Bedrock invocation wrapper |
| AWS IAM | `AWS::IAM::Role` | Execution roles for Step Functions and Lambda |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
