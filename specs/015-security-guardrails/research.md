# Research: Security Guardrails

**Feature**: 015-security-guardrails | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon Bedrock Guardrails | `AWS::Bedrock::Guardrail` | Content filters and denied topics |
| Amazon Bedrock | Model invocation (API) | FM for safe queries |
| AWS Lambda | `AWS::Lambda::Function` | Guardrail invocation orchestrator |
| Amazon API Gateway | `AWS::ApiGateway::RestApi` | Expose endpoint |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
