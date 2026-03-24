# Implementation Plan: Security Guardrails

**Branch**: `015-security-guardrails` | **Date**: 2026-03-24 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `/specs/015-security-guardrails/spec.md`

## Summary

Defense-in-depth pre-inference filter using Bedrock Guardrails. All queries are evaluated against security policies (blocked topics, prompt injection detection, harmful content) before reaching the FM. Policy-violating queries receive a safe refusal without model invocation.

## Technical Context

**Language/Version**: Python 3.12 (Lambda runtime), YAML (CloudFormation templates)
**Primary Dependencies**: boto3 (AWS SDK), aws-cli, cfn-lint (CloudFormation linter)
**Storage**: Bedrock Guardrails, Bedrock FM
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
| I. FDD | PASS | Feature lives in `features/015-security-guardrails/` with all artifacts self-contained |
| II. Kata-Style | PASS | `KATA.md` provides numbered steps: prerequisites, deploy, validate, teardown |
| III. Setup/Teardown | PASS | `deploy.sh` creates stack; `teardown.sh` deletes stack; no resources persist |
| IV. IaC-Only | PASS | All resources defined in CloudFormation YAML templates |
| V. Manual Validation | PASS | Validation scenario defined in `KATA.md` and `quickstart.md` |
| VI. Phase Discipline | PASS | spec.md → plan.md → tasks.md → implementation (current: plan phase) |
| VII. Reproducibility | PASS | Any team member can run the Kata end-to-end with no external knowledge |

## Architecture

```
User Query ──> Bedrock Guardrail
                     │
            Evaluate security policies
                     │
            ┌────────┼────────┐
            │ Violation       │ Safe
            ▼                 ▼
    "Cannot respond"    Bedrock FM (generate)
                              │
                              ▼
                         Response
```

## Project Structure

### Documentation (this feature)

```text
specs/015-security-guardrails/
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
features/015-security-guardrails/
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
