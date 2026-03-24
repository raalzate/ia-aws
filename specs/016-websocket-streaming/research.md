# Research: WebSocket Streaming

**Feature**: 016-websocket-streaming | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon API Gateway | `AWS::ApiGatewayV2::Api` (WebSocket) | WebSocket endpoint |
| AWS Lambda | `AWS::Lambda::Function` | Connection, message, disconnect handlers |
| Amazon Bedrock | InvokeModelWithResponseStream (API) | Streaming FM invocation |
| Amazon DynamoDB | `AWS::DynamoDB::Table` | Connection ID tracking |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
