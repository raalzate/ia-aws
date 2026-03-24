# Research: Hybrid Search and Re-ranking

**Feature**: 017-hybrid-search-reranking | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| AWS Lambda | `AWS::Lambda::Function` | Search orchestrator |
| Amazon OpenSearch | `AWS::OpenSearchServerless::Collection` | Hybrid search (BM25 + k-NN) |
| Amazon Bedrock | Re-ranking model (API) | Result re-ranking |
| Amazon API Gateway | `AWS::ApiGateway::RestApi` | Expose search endpoint |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
