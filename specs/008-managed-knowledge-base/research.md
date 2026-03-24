# Research: Managed Knowledge Base

**Feature**: 008-managed-knowledge-base | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon S3 | `AWS::S3::Bucket` | Document data source |
| Amazon Bedrock | `AWS::Bedrock::KnowledgeBase`, `AWS::Bedrock::DataSource` | Automated chunking + embeddings |
| Amazon OpenSearch Serverless | `AWS::OpenSearchServerless::Collection` | Vector store |
| AWS IAM | `AWS::IAM::Role` | Service roles for Bedrock and OpenSearch |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
