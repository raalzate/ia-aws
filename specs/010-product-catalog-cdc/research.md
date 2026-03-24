# Research: Product Catalog CDC

**Feature**: 010-product-catalog-cdc | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon DynamoDB | `AWS::DynamoDB::Table` | Product catalog source |
| DynamoDB Streams | Table StreamSpecification | Change Data Capture |
| AWS Lambda | `AWS::Lambda::Function`, `AWS::Lambda::EventSourceMapping` | Stream processor |
| Amazon Bedrock | Embedding model (API) | Generate product vectors |
| Amazon OpenSearch | `AWS::OpenSearchServerless::Collection` | Vector store |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
