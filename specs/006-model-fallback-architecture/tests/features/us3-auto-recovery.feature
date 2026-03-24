# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Automatically Recover and Route Back to the Primary Model
  As a platform engineer, I want the system to resume routing requests to the
  primary model once it recovers, so that the fallback model is only used when
  necessary.

  @TS-059 @FR-005 @SC-004 @P3 @acceptance
  Scenario: Resume routing to primary model after recovery
    Given the system has been routing to the fallback model due to primary model failure
    When the primary model becomes available again
    Then new requests are routed back to the primary model automatically

  @TS-060 @FR-005 @FR-004 @SC-004 @P3 @acceptance
  Scenario: Record recovery event in monitoring log
    Given the system has recovered routing to the primary model
    When a request is submitted
    Then the response originates from the primary model and a recovery event is recorded in the monitoring log

  @TS-061 @FR-005 @SC-004 @P3 @validation
  Scenario: Recover routing within acceptable time window
    Given the primary model has just become available again
    When the health check detects the recovery
    Then routing resumes to the primary model within 60 seconds without manual intervention
