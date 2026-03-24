# Research: Token Cost Monitoring

**Feature**: 018-token-cost-monitoring | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon Bedrock | Model invocation logging | Source of token usage data |
| Amazon CloudWatch Logs | `AWS::Logs::LogGroup` | Bedrock invocation logs |
| AWS Lambda | `AWS::Lambda::Function` | Log processor and cost calculator |
| Amazon CloudWatch | `AWS::CloudWatch::Dashboard`, `AWS::CloudWatch::Alarm` | Cost metrics and alerts |
| CloudWatch Logs Subscription | `AWS::Logs::SubscriptionFilter` | Trigger Lambda on new logs |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
