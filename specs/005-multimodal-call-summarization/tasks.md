# Tasks: Multimodal Call Summarization

**Input**: Design documents from `/specs/005-multimodal-call-summarization/`
**Prerequisites**: plan.md ✓, spec.md ✓, research.md ✓, data-model.md ✓, contracts/ ✓, .feature files ✓

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: User story reference (US1, US2, US3)
- Explicit TS-XXX traceability per scenario

---

## Phase 1: Setup (Project Structure)

**Purpose**: Create feature directory structure and CloudFormation scaffolding

- [ ] T001 Create feature directory structure at `features/005-multimodal-call-summarization/`
- [ ] T002 [P] Create `features/005-multimodal-call-summarization/templates/main.yaml` CloudFormation template skeleton
- [ ] T003 [P] Create `features/005-multimodal-call-summarization/parameters/dev.json` with stack parameter defaults
- [ ] T004 [P] Create `features/005-multimodal-call-summarization/scripts/deploy.sh` — deploy CloudFormation stack
- [ ] T005 [P] Create `features/005-multimodal-call-summarization/scripts/teardown.sh` — delete CloudFormation stack
- [ ] T006 [P] Create `features/005-multimodal-call-summarization/scripts/validate.sh` — run manual validation checks

---

## Phase 2: Foundational (CloudFormation Infrastructure)

**Purpose**: Core IAM roles and shared infrastructure MUST be complete before story implementation

**CRITICAL**: No user story work can begin until this phase is complete

- [ ] T007 Define IAM execution roles (Lambda, Transcribe, Comprehend, Bedrock, S3) in `features/005-multimodal-call-summarization/templates/main.yaml`
- [ ] T008 [P] Add CloudFormation Parameters and Outputs sections to `features/005-multimodal-call-summarization/templates/main.yaml`
- [ ] T009 Run `cfn-lint features/005-multimodal-call-summarization/templates/main.yaml` and fix all linting errors
- [ ] T010 Validate template deploys with `bash features/005-multimodal-call-summarization/scripts/deploy.sh` reaching CREATE_COMPLETE

**Checkpoint**: CloudFormation stack creates successfully — story implementation can begin

---

## Phase 3: User Story 1 — Transcribe a Support Call Audio Recording (Priority: P1) — MVP

**Goal**: Deliver the core P1 value — first independently testable slice
**Acceptance scenarios**: [TS-042, TS-043, TS-044]

### CloudFormation Resources for US1

- [ ] T011 [US1] Add primary AWS service resources (Lambda, Transcribe, Comprehend, Bedrock, S3) to `features/005-multimodal-call-summarization/templates/main.yaml` for US1
- [ ] T012 [P] [US1] Create Lambda handler `features/005-multimodal-call-summarization/scripts/` for US1 logic (if applicable)
- [ ] T013 [US1] Wire Lambda function resource and event source in `features/005-multimodal-call-summarization/templates/main.yaml`
- [ ] T014 [US1] Deploy updated stack and verify US1 resources reach ACTIVE/AVAILABLE state (depends on T011, T012, T013)

### Validation for US1

- [ ] T015 [US1] Execute acceptance scenario TS-042 manually per `features/005-multimodal-call-summarization/KATA.md` (depends on T014)
- [ ] T016 [US1] Execute acceptance scenario TS-043 manually and document outcome (depends on T014)
- [ ] T017 [P] [US1] Execute acceptance scenario TS-044 and verify graceful handling (depends on T014)

**Checkpoint**: US1 validated — story 1 complete, system delivers primary value

---

## Phase 4: User Story 2 — Generate a Structured Summary of a Transcribed Call (Priority: P2)

**Goal**: Add P2 capability building on US1 foundation
**Acceptance scenarios**: [TS-046, TS-047]

### CloudFormation Resources for US2

- [ ] T018 [US2] Add US2 resources to `features/005-multimodal-call-summarization/templates/main.yaml` (depends on T014)
- [ ] T019 [P] [US2] Extend Lambda handler for US2 logic in `features/005-multimodal-call-summarization/scripts/`
- [ ] T020 [US2] Deploy updated stack and verify US2 resources are active (depends on T018, T019)

### Validation for US2

- [ ] T021 [US2] Execute acceptance scenario TS-046 manually (depends on T020)
- [ ] T022 [P] [US2] Execute acceptance scenario TS-047 and document outcome (depends on T020)

**Checkpoint**: US2 validated — P2 capability delivered

---

## Phase 5: User Story 3 — Generate Sentiment and Toxicity Report for a Call (Priority: P3)

**Goal**: Complete P3 capability and monitoring
**Acceptance scenarios**: [TS-049, TS-050]

### CloudFormation Resources for US3

- [ ] T023 [US3] Add US3 resources (monitoring, alerting, logging) to `features/005-multimodal-call-summarization/templates/main.yaml` (depends on T020)
- [ ] T024 [P] [US3] Extend Lambda handler for US3 logic in `features/005-multimodal-call-summarization/scripts/`
- [ ] T025 [US3] Deploy updated stack and verify US3 resources are active (depends on T023, T024)

### Validation for US3

- [ ] T026 [US3] Execute acceptance scenario TS-049 manually (depends on T025)
- [ ] T027 [P] [US3] Execute acceptance scenario TS-050 and document outcome (depends on T025)

**Checkpoint**: US3 validated — all user stories complete

---

## Phase 6: Kata and Teardown (Constitutional Requirement)

**Purpose**: Complete setup/teardown lifecycle — NON-NEGOTIABLE per Constitution Principle III

- [ ] T028 Write `features/005-multimodal-call-summarization/KATA.md` covering: prerequisites, numbered setup steps, all validation scenarios, teardown steps
- [ ] T029 Execute full Kata end-to-end as a new team member would (no prior knowledge)
- [ ] T030 Run `bash features/005-multimodal-call-summarization/scripts/teardown.sh` and confirm stack reaches DELETE_COMPLETE
- [ ] T031 Verify zero AWS resources persist after teardown (check CloudFormation console)
- [ ] T032 [P] Document any approved exceptions in `features/005-multimodal-call-summarization/KATA.md` under "Approved Exceptions"

**Checkpoint**: Teardown complete — no resources persist — feature lifecycle satisfied

---

## Phase 7: Polish & Cross-Cutting Concerns

- [ ] T033 [P] Run final `cfn-lint features/005-multimodal-call-summarization/templates/main.yaml` — zero warnings
- [ ] T034 [P] Add CloudFormation stack tags (feature, environment, owner)
- [ ] T035 [P] Update `features/005-multimodal-call-summarization/parameters/dev.json` with all required parameters documented
- [ ] T036 Verify quickstart.md deploy/validate/teardown commands match actual scripts

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies — start immediately, all tasks [P]
- **Foundational (Phase 2)**: Depends on Phase 1 — BLOCKS all user stories
- **US1 (Phase 3)**: Depends on Phase 2 completion
- **US2 (Phase 4)**: Depends on US1 Phase 3 T014 (stack deployed)
- **US3 (Phase 5)**: Depends on US2 Phase 4 T020 (stack deployed)
- **Kata/Teardown (Phase 6)**: Depends on all story phases complete
- **Polish (Phase 7)**: Parallel with Phase 6

### Parallel Opportunities

- Phase 1: T002, T003, T004, T005, T006 all parallel
- Phase 2: T008 parallel with T007
- Phase 3: T012 parallel with T011; T016, T017 parallel after T014
- Phase 4: T019 parallel with T018; T022 parallel after T020
- Phase 5: T024 parallel with T023; T027 parallel after T025
- Phase 7: T033, T034, T035 all parallel

### Critical Path

T001 → T007 → T009 → T010 → T011 → T013 → T014 → T015 → T018 → T020 → T021 → T023 → T025 → T026 → T028 → T029 → T030 → T031

### MVP Scope (minimum to demonstrate US1)

Complete through T017 (Phase 3) for a working P1 demonstration with validated US1.

---

## Notes

- [P] tasks = different files, no dependencies — safe to run in parallel
- Each phase ends with a Checkpoint — stop and verify before proceeding
- Constitution Principle III mandates teardown — T030/T031 are non-negotiable
- Constitution Principle IV mandates IaC-only — no manual console changes
- Kata (T028–T031) must be executable by any team member with no prior knowledge
