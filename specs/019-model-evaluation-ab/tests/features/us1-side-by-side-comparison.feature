# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Side-by-Side Model Comparison on a Standardized Test Dataset
  Both models are evaluated against every question in the test dataset.

  @TS-181 @FR-001 @FR-002 @SC-001 @P1 @acceptance
  Scenario: Complete evaluation run with no skipped items
    Given an evaluation is configured with two model versions and a test dataset
    When the evaluation run is triggered
    Then the system submits every question to both models independently, records each response, and completes the run with no skipped items

  @TS-182 @FR-006 @SC-001 @P1 @acceptance
  Scenario: Handle model failure without halting evaluation
    Given one model fails to respond to a test question due to an error
    When the evaluation run processes that question
    Then the failure is recorded with an error status, the other model's response is preserved, and the run continues
