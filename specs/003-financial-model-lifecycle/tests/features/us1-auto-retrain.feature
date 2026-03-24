# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Automatically Re-train a Financial Domain Model
  As an ML engineer, I want the system to automatically execute a re-training
  pipeline for the financial domain model when triggered, so that the model
  stays current with new data.

  @TS-022 @FR-001 @FR-002 @SC-001 @SC-003 @P1 @acceptance
  Scenario: Produce versioned model artifact from training run
    Given new training data is available and a training run is triggered
    When the pipeline executes
    Then a new model artifact is produced, versioned, and registered in the model registry

  @TS-023 @FR-001 @FR-007 @SC-003 @P1 @acceptance
  Scenario: Halt and log failure without producing partial artifact
    Given the training pipeline encounters an error
    When the failure occurs
    Then the pipeline halts, logs the failure with sufficient detail, and does not produce a partially trained artifact

  @TS-024 @FR-001 @FR-007 @SC-003 @P1 @validation
  Scenario: Log all pipeline events for auditability
    Given a training run is triggered
    When the pipeline executes from start to completion
    Then all pipeline events including training start, completion, and registration are logged
