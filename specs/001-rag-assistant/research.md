# Research: RAG Assistant

**Feature**: 001-rag-assistant | **Date**: 2026-03-24

## AWS Services Selected

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon API Gateway | `AWS::ApiGateway::RestApi` | REST endpoint for user queries |
| AWS Lambda | `AWS::Lambda::Function` | Query orchestrator |
| Amazon Bedrock KB | `AWS::Bedrock::KnowledgeBase`, `AWS::Bedrock::DataSource` | Automated chunking, embedding, retrieval |
| Amazon Bedrock FM | Model invocation (API) | Response generation (Claude) |
| Amazon S3 | `AWS::S3::Bucket` | Document source for knowledge base |
| Amazon OpenSearch Serverless | `AWS::OpenSearchServerless::Collection` | Vector store |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.
- **Self-managed embeddings pipeline**: Rejected — Bedrock Knowledge Bases automates chunking and embedding, reducing complexity.
- **Pinecone/Weaviate**: Rejected — OpenSearch Serverless is AWS-native and integrates directly with Bedrock KB.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
