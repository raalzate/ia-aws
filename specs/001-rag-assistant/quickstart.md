# Quickstart: RAG Assistant

**Feature**: 001-rag-assistant

## Prerequisites

- AWS CLI v2 configured with valid credentials
- AWS account with permissions for: API Gateway, Lambda, Bedrock, S3, OpenSearch Serverless
- Python 3.12+ (for Lambda packaging)
- cfn-lint installed (`pip install cfn-lint`)
- Bedrock model access enabled for Claude and embedding model

## Deploy

```bash
cd features/001-rag-assistant
cfn-lint templates/main.yaml
bash scripts/deploy.sh
```

Wait for stack to reach `CREATE_COMPLETE` status.

## Validate

```bash
bash scripts/validate.sh
```

Follow the manual validation steps in `KATA.md`:
1. Upload test documents to S3 source bucket
2. Trigger knowledge base sync
3. Submit a query via API Gateway endpoint
4. Verify response is grounded in uploaded document content

## Teardown

```bash
bash scripts/teardown.sh
```

Confirm stack reaches `DELETE_COMPLETE` and no resources persist.
