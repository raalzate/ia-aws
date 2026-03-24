# Implementation Plan: Hybrid Search and Re-ranking

**Branch**: `017-hybrid-search-reranking` | **Date**: 2026-03-24 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `/specs/017-hybrid-search-reranking/spec.md`

## Summary

Optimized retrieval combining BM25 keyword search and k-NN semantic vector search in OpenSearch, executed in parallel. A Lambda orchestrator merges the candidate sets and sends them to a Bedrock re-ranking model that selects the top-K most relevant results.

## Technical Context

**Language/Version**: Python 3.12 (Lambda runtime), YAML (CloudFormation templates)
**Primary Dependencies**: boto3 (AWS SDK), aws-cli, cfn-lint (CloudFormation linter)
**Storage**: Lambda, OpenSearch (hybrid search), Bedrock (re-ranker model)
**Testing**: Manual validation via Kata; cfn-lint for template validation
**Target Platform**: AWS Cloud
**Project Type**: IaC-first (CloudFormation stacks per feature)
**Performance Goals**: Per spec success criteria
**Constraints**: Full teardown after validation; no persistent resources; IaC-only provisioning
**Scale/Scope**: Single-feature Kata; isolated CloudFormation stack

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Status | Evidence |
|-----------|--------|----------|
| I. FDD | PASS | Feature lives in `features/017-hybrid-search-reranking/` with all artifacts self-contained |
| II. Kata-Style | PASS | `KATA.md` provides numbered steps: prerequisites, deploy, validate, teardown |
| III. Setup/Teardown | PASS | `deploy.sh` creates stack; `teardown.sh` deletes stack; no resources persist |
| IV. IaC-Only | PASS | All resources defined in CloudFormation YAML templates |
| V. Manual Validation | PASS | Validation scenario defined in `KATA.md` and `quickstart.md` |
| VI. Phase Discipline | PASS | spec.md → plan.md → tasks.md → implementation (current: plan phase) |
| VII. Reproducibility | PASS | Any team member can run the Kata end-to-end with no external knowledge |

## Architecture

```
Query ──> Lambda (Orchestrator)
               │
      ┌────────┼────────┐
      ▼                 ▼
 OpenSearch          OpenSearch
 (BM25 keyword)     (k-NN vector)
      │                 │
      └────────┬────────┘
               ▼
        Merge candidates (50)
               │
        Bedrock Re-ranker
               │
               ▼
        Top-K results (5)
```

## Project Structure

### Documentation (this feature)

```text
specs/017-hybrid-search-reranking/
  spec.md              # Feature specification
  plan.md              # This file
  research.md          # Technology decisions
  data-model.md        # Entity-to-resource mapping
  quickstart.md        # Kata quick reference
  contracts/           # API/event contracts
  tasks.md             # Task breakdown (next phase)
```

### Source Code

```text
features/017-hybrid-search-reranking/
  KATA.md                    # Step-by-step execution guide
  templates/
    main.yaml                # Root CloudFormation stack
  scripts/
    deploy.sh                # Setup: deploy CloudFormation stack
    teardown.sh              # Teardown: delete CloudFormation stack
    validate.sh              # Run manual validation checks
  parameters/
    dev.json                 # Stack parameters
```

**Structure Decision**: IaC-first single-stack per feature, consistent with all other features in this project.
