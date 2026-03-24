# Research: Human-in-the-Loop

**Feature**: 013-human-in-the-loop | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| AWS Step Functions | `AWS::StepFunctions::StateMachine` | Workflow with wait state |
| Amazon Bedrock | Model invocation (API) | Response generation |
| AWS Lambda | `AWS::Lambda::Function` | Confidence checker + approval handler |
| Amazon SNS | `AWS::SNS::Topic` | Reviewer notification |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
