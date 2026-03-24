# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Security Event Logging and Alerting
  Blocked queries are logged and rate-based alerts are triggered.

  @TS-146 @FR-006 @SC-004 @P3 @acceptance
  Scenario: Log blocked query with policy details
    Given a query is blocked by the security layer
    When the event is recorded
    Then the log entry contains the query identifier, the matched policy identifier, the block reason, and a timestamp

  @TS-147 @FR-003 @SC-001 @P3 @acceptance
  Scenario: Alert when block rate exceeds threshold
    Given the number of blocked queries exceeds a configurable threshold within a rolling time window
    When the alerting check evaluates the rate
    Then an alert is dispatched to the configured security notification channel
