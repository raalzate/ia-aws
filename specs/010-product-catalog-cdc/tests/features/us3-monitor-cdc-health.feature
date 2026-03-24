# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Monitor CDC Pipeline Health and Alert on Processing Failures
  As a platform engineer, I want visibility into the CDC pipeline's operational
  health so that I can detect and respond to pipeline degradation before it
  affects the AI assistant's accuracy.

  @TS-099 @FR-006 @SC-005 @P3 @acceptance
  Scenario: Report change events captured processed and failed
    Given the CDC pipeline is running
    When its health status is queried
    Then a report shows the number of change events captured, processed successfully, and failed within a given time window

  @TS-100 @FR-006 @FR-007 @SC-005 @P3 @acceptance
  Scenario: Record failed event with details and continue processing
    Given a change event fails to be processed
    When the failure occurs
    Then the event is recorded in a failure log with the product identifier, event type, timestamp, and error reason, and the pipeline continues processing subsequent events

  @TS-101 @FR-006 @SC-005 @P3 @validation
  Scenario: Pipeline continues after individual event failure
    Given a single change event causes a processing error
    When subsequent change events arrive
    Then the pipeline processes them normally without being halted by the earlier failure
