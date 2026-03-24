# Implementation Plan: RAG Assistant

**Branch**: `001-rag-assistant` | **Date**: 2026-03-24 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `/specs/001-rag-assistant/spec.md`

## Summary

Build a Retrieval-Augmented Generation (RAG) assistant that exposes a REST endpoint accepting natural language questions, retrieves relevant document fragments from a Bedrock Knowledge Base backed by OpenSearch Serverless, augments the prompt with those fragments, invokes a Bedrock Foundation Model (Claude) to generate a grounded answer, and returns the answer with source fragment references. The entire stack is provisioned via CloudFormation, validated manually, and torn down.

## Technical Context

**Language/Version**: Python 3.12 (Lambda runtime), YAML (CloudFormation templates)
**Primary Dependencies**: boto3 (AWS SDK), aws-cli, cfn-lint (CloudFormation linter)
**Storage**: S3 (document source bucket), OpenSearch Serverless (vector store for knowledge base)
**Testing**: Manual validation via Kata; cfn-lint for template validation
**Target Platform**: AWS Cloud (API Gateway + Lambda + Bedrock + OpenSearch Serverless)
**Project Type**: IaC-first (CloudFormation stacks per feature)
**Performance Goals**: Response within 10 seconds per query (SC-002)
**Constraints**: Full teardown after validation; no persistent resources; IaC-only provisioning
**Scale/Scope**: Single-feature PoC; one knowledge base, one FM endpoint

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Status | Evidence |
|-----------|--------|----------|
| I. FDD | PASS | Feature lives in `features/001-rag-assistant/` with all artifacts self-contained |
| II. Kata-Style | PASS | `KATA.md` will provide numbered steps: prerequisites, deploy, validate, teardown |
| III. Setup/Teardown | PASS | `deploy.sh` creates stack; `teardown.sh` deletes stack; no resources persist |
| IV. IaC-Only | PASS | All resources declared in CloudFormation YAML templates |
| V. Manual Validation | PASS | Validation scenario: submit query via API Gateway, verify grounded response with source refs |
| VI. Phase Discipline | PASS | Spec complete; plan (this file) in progress; tasks next |
| VII. Reproducibility | PASS | Kata + CloudFormation templates enable any team member to replicate end-to-end |

## Project Structure

### Documentation (this feature)

```text
specs/001-rag-assistant/
  spec.md              # Feature specification (complete)
  plan.md              # This file
  research.md          # Technology decisions
  data-model.md        # Entity-to-resource mapping
  quickstart.md        # Quick reference for Kata execution
  contracts/
    api.md             # REST API contract (API Gateway endpoint)
  checklists/
    requirements.md    # Requirements checklist
```

### Source Code (repository root)

```text
features/001-rag-assistant/
  KATA.md                          # Step-by-step execution guide
  templates/
    main.yaml                      # Root CloudFormation stack
    s3-documents.yaml              # S3 bucket for source documents
    opensearch-serverless.yaml     # OpenSearch Serverless collection (vector store)
    bedrock-kb.yaml                # Bedrock Knowledge Base + data source
    lambda-orchestrator.yaml       # Lambda function (query orchestrator)
    api-gateway.yaml               # API Gateway REST API
  scripts/
    deploy.sh                      # Setup: deploy CloudFormation stack
    teardown.sh                    # Teardown: delete CloudFormation stack
    validate.sh                    # Run manual validation checks
    upload-documents.sh            # Upload sample docs to S3
  parameters/
    dev.json                       # Stack parameters (region, model ID, etc.)
```

**Structure Decision**: IaC-first single-feature layout. All CloudFormation templates nested under `templates/`. Lambda orchestrator code is inline or in a deployment package referenced by the template.

## Architecture

```text
+--------+     +---------------+     +---------------------+
|  User  |---->| API Gateway   |---->| Lambda Orchestrator |
|        |     | (REST POST    |     | (Python 3.12)       |
+--------+     |  /ask)        |     +----------+----------+
               +---------------+                |
                                                |
                        +-----------------------+-----------------------+
                        |                                               |
                        v                                               v
               +------------------+                          +-------------------+
               | Bedrock KB       |                          | Bedrock FM        |
               | (Retrieve API)   |                          | (Claude -         |
               |                  |                          |  InvokeModel)     |
               +--------+---------+                          +-------------------+
                        |                                               |
                        v                                               |
               +------------------+                                     |
               | OpenSearch       |                                     |
               | Serverless       |                                     |
               | (vector store)   |                                     |
               +------------------+                                     |
                                                                        v
               +------------------+                          +-------------------+
               | S3 Bucket        |                          | Response          |
               | (source docs)    |                          | {answer, sources} |
               +------------------+                          +-------------------+
```

**Flow**:
1. User sends POST /ask with `{ "question": "..." }` to API Gateway
2. API Gateway invokes Lambda orchestrator
3. Lambda calls Bedrock Knowledge Base Retrieve API to get relevant fragments
4. Lambda constructs augmented prompt (question + fragments)
5. Lambda calls Bedrock FM (Claude) InvokeModel with the augmented prompt
6. Lambda returns structured response with answer text and source fragment references
