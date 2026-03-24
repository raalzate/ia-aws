# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Register and Version Every Model Produced
  As an ML engineer, I want every model produced by the training pipeline to be
  automatically registered with a unique version, so that I can track history
  and compare models over time.

  @TS-025 @FR-002 @FR-003 @SC-001 @SC-005 @P2 @acceptance
  Scenario: Register model with unique version and metadata
    Given a training run completes successfully
    When the pipeline registers the model
    Then the registry contains a new entry with a unique version, timestamp, and training metadata

  @TS-026 @FR-002 @FR-003 @SC-005 @P2 @acceptance
  Scenario: Multiple versions are independently accessible
    Given two training runs have been completed
    When the registry is queried
    Then both versions are independently accessible and their metadata is distinct

  @TS-027 @FR-002 @SC-001 @P2 @validation
  Scenario: Reject duplicate version registration
    Given a model artifact with a version identifier already exists in the registry
    When an attempt is made to register another artifact with the same version
    Then the registration is rejected with a conflict error
