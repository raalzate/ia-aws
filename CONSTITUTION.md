<!-- SYNC IMPACT REPORT
version_change: 0.0.0 → 1.0.0
bump_rationale: Initial ratification — new constitution for AWS AI Platform project
modified_principles: none (new document)
added_sections: Core Principles, Feature Organization, Quality Gates, Governance
removed_sections: none
follow_up_todos:
  - Run /iikit-01-specify for first feature
  - Confirm teardown automation tooling preference (manual vs scripted)
-->

# AWS AI Platform Constitution

## Core Principles

### I. Feature-Driven Development (FDD) — NON-NEGOTIABLE

Each use case is an independent feature and MUST live in its own dedicated folder under the
project root. Features are the unit of planning, implementation, testing, and delivery.

- One folder per use case — no shared or mixed-feature directories
- Each feature folder MUST be self-contained: all templates, scripts, and documentation
  required to execute that feature reside inside it
- Feature folders MUST follow a consistent naming convention: `NNN-feature-slug`
  (e.g., `001-rag-assistant`, `002-ticket-summarization`)
- Cross-feature shared resources (IAM roles, VPCs) are extracted into a dedicated
  `000-shared-infrastructure` feature and treated as a dependency, not merged into features

### II. Kata-Style Instructions — NON-NEGOTIABLE

Every feature MUST include a step-by-step Kata guide that enables any team member to
independently replicate the use case from zero to a working deployment.

- The Kata MUST be self-sufficient: a reader who has never seen the feature before must
  be able to execute it end-to-end using only the Kata document
- Steps must be numbered, ordered, and unambiguous — no implicit assumptions
- Each step MUST state its expected outcome so the reader can verify progress
- The Kata MUST cover: prerequisites, setup steps, manual validation checkpoints,
  and teardown steps
- Kata documents live inside the feature folder as `KATA.md`

### III. Setup/Teardown Lifecycle — NON-NEGOTIABLE

Every feature operates on a mandatory setup→validate→teardown cycle. Infrastructure
created for a feature MUST be destroyed after the manual validation phase completes.

- **Setup**: provision all required infrastructure via the declared IaC mechanism
- **Validate**: execute the manual test scenario defined in the Kata to confirm the
  feature works as intended
- **Teardown**: destroy ALL provisioned resources — no resources may persist after teardown
- A feature Kata is NOT considered complete until teardown has been executed and verified
- Persistent resources from incomplete teardowns are a compliance violation and must be
  remediated immediately
- Teardown scripts or commands MUST be included in each feature alongside setup scripts

### IV. IaC-Only Provisioning — NON-NEGOTIABLE

All infrastructure MUST be declared and managed through Infrastructure as Code.
No resource may be created manually outside of the declared IaC mechanism.

- Manual resource creation via any cloud console is prohibited except for explicitly
  approved, documented exceptions
- Every infrastructure change must be reproducible: given the same IaC inputs, the same
  environment must be produced
- IaC templates and scripts are versioned alongside feature code — they are not separate
  artifacts
- Resources created outside IaC (e.g., bootstrap credentials, console-only configurations)
  MUST be documented with justification in the feature's `KATA.md`

### V. Manual Validation Scenario — Required per Feature

Each feature MUST define at least one explicit manual validation scenario that confirms
the feature works as expected in a provisioned environment.

- The scenario MUST be written before provisioning begins (spec-first)
- The scenario MUST specify: inputs, actions, and expected observable outcomes
- Validation is performed after setup and before teardown — this is the only window
  for manual testing
- A feature is considered validated only when the tester can confirm all expected outcomes
  were observed and documented

### VI. Phase Discipline

Features progress through defined phases in order. No phase may be skipped.

- Specification → Planning → Quality Checklist → Kata/Test Spec → Tasks → Implementation
- Each phase produces a deliverable artifact; the next phase begins only when the previous
  deliverable is complete and valid
- Specification artifacts (spec, plan, tasks) are committed before any infrastructure
  or code changes
- Retrospective documentation (writing specs after coding) is prohibited

### VII. Reproducibility and Auditability

Every feature must be fully reproducible by any team member at any time.

- Given the Kata and the IaC templates, a team member must be able to reproduce the
  entire feature from scratch with no additional knowledge
- All decisions, deviations, and approved exceptions must be recorded in the feature's
  documentation
- The teardown step is part of auditability: confirming resources were destroyed is as
  important as confirming they were created correctly

## Feature Organization Standards

- `specs/<NNN>-<feature-slug>/` — specification artifacts (spec.md, plan.md, tasks.md,
  checklist.md, .feature files)
- `features/<NNN>-<feature-slug>/` — implementation artifacts (KATA.md, IaC templates,
  setup scripts, teardown scripts, validation scripts)
- `000-shared-infrastructure/` — shared baseline resources (if required)
- Feature numbering starts at `001`; numbers are never reused even if a feature is removed

## Quality Gates

Before a feature is considered complete, ALL of the following must be satisfied:

1. Spec, plan, and tasks artifacts exist and are committed
2. `KATA.md` is present and covers: prerequisites, setup, validation scenario, teardown
3. Teardown has been executed and all provisioned resources confirmed destroyed
4. Manual validation scenario has been executed and outcomes documented
5. No resources persist in the cloud environment from this feature after teardown
6. All IaC templates pass validation (linting/schema checks) before provisioning

A feature that has not passed all quality gates MUST NOT be marked as complete.

## Governance

This Constitution supersedes all other guidance. Any practice, tool choice, or convention
that conflicts with these principles must be resolved in favor of the Constitution.

**Amendment procedure**:
- Removing or redefining a principle requires explicit approval and increments MAJOR version
- Adding a new principle increments MINOR version
- Clarifications and wording fixes increment PATCH version
- Every amendment must be recorded with date, rationale, and version bump in a commit message
- No amendment may be made without updating `LAST_AMENDED_DATE` and `CONSTITUTION_VERSION`

**Compliance**:
- All feature work is reviewed against this Constitution before merging
- Any team member may raise a constitutional violation — violations block completion
- Approved exceptions must be documented inside the relevant feature's `KATA.md`

**Version**: 1.0.0 | **Ratified**: 2026-03-24 | **Last Amended**: 2026-03-24
