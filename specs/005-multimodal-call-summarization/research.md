# Research: Multimodal Call Summarization

**Feature**: 005-multimodal-call-summarization | **Date**: 2026-03-24

## AWS Services Selected

### Services and CloudFormation Resources

| Service | Resource Type | Purpose |
|---------|--------------|---------|
| Amazon S3 | `AWS::S3::Bucket` | Audio, transcripts, summaries, analysis |
| Amazon Transcribe | TranscriptionJob (API) | Speech-to-text conversion |
| Amazon Bedrock | Model invocation (API) | Generate structured summary |
| Amazon Comprehend | `AWS::Comprehend::*` / API | Sentiment and toxicity detection |
| AWS Lambda | `AWS::Lambda::Function` | Orchestrate the pipeline |
| AWS IAM | `AWS::IAM::Role` | Execution roles |

## Alternatives Considered

- **Terraform/CDK**: Rejected — Constitution mandates CloudFormation for IaC consistency.
- **Manual console setup**: Rejected — Constitution Principle IV prohibits manual resource creation.

## Decision Summary

All infrastructure provisioned via a single CloudFormation stack (`main.yaml`). The stack is self-contained with no cross-stack dependencies (per FDD principle). Teardown is a single `aws cloudformation delete-stack` command.
