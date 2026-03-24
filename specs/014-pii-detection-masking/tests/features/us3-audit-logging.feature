# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: PII Detection Audit Logging
  PII detection events are logged without storing raw PII values.

  @TS-135 @FR-005 @SC-005 @P3 @acceptance
  Scenario: Audit log records entity types without raw PII
    Given a message containing PII is processed
    When the audit log is queried for that session
    Then the log entry records the entity types detected, the count of each type, the session identifier, and a timestamp but contains no raw PII values
