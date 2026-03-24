# Implementation Plan: Token Cost Monitoring

**Branch**: `018-token-cost-monitoring` | **Date**: 2026-03-24 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `/specs/018-token-cost-monitoring/spec.md`

## Summary

Cost tracking system that processes Bedrock model invocation logs from CloudWatch. A Lambda function parses token usage (input/output tokens), calculates cost based on model pricing tables, and publishes custom CloudWatch metrics for spending dashboards and budget alerts.

## Technical Context

**Language/Version**: Python 3.12 (Lambda runtime), YAML (CloudFormation templates)
**Primary Dependencies**: boto3 (AWS SDK), aws-cli, cfn-lint (CloudFormation linter)
**Storage**: Bedrock (invocation logging), CloudWatch Logs, Lambda, CloudWatch Metrics/Dashboard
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
| I. FDD | PASS | Feature lives in `features/018-token-cost-monitoring/` with all artifacts self-contained |
| II. Kata-Style | PASS | `KATA.md` provides numbered steps: prerequisites, deploy, validate, teardown |
| III. Setup/Teardown | PASS | `deploy.sh` creates stack; `teardown.sh` deletes stack; no resources persist |
| IV. IaC-Only | PASS | All resources defined in CloudFormation YAML templates |
| V. Manual Validation | PASS | Validation scenario defined in `KATA.md` and `quickstart.md` |
| VI. Phase Discipline | PASS | spec.md → plan.md → tasks.md → implementation (current: plan phase) |
| VII. Reproducibility | PASS | Any team member can run the Kata end-to-end with no external knowledge |

## Architecture

```
Bedrock Invocations ──> CloudWatch Logs
                              │
                         Lambda (processor)
                              │
                    Parse tokens (in/out)
                    Calculate cost per model
                              │
                              ▼
                    CloudWatch Custom Metrics
                              │
                              ▼
                    Cost Dashboard + Alarms
```

## Project Structure

### Documentation (this feature)

```text
specs/018-token-cost-monitoring/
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
features/018-token-cost-monitoring/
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
