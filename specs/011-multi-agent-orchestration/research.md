# Research: Multi-Agent Orchestration

**Feature**: 011-multi-agent-orchestration | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon Bedrock Agents | `AWS::Bedrock::Agent` | Supervisor and sub-agents |
| Amazon Bedrock | `AWS::Bedrock::AgentActionGroup` | Action groups per agent |
| AWS Lambda | `AWS::Lambda::Function` | Action group implementations |
| AWS IAM | `AWS::IAM::Role` | Agent and Lambda execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
