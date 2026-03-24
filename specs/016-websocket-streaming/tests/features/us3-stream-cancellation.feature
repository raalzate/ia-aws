# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Stream Cancellation by User
  Users can cancel an in-progress streaming response.

  @TS-155 @FR-005 @FR-006 @SC-003 @P3 @acceptance
  Scenario: Cancel stream within 1 second and free resources
    Given a streaming response is in progress
    When the user sends a cancellation signal
    Then the system stops token delivery within one second, closes the stream cleanly, and frees all associated resources

  @TS-156 @FR-007 @SC-004 @P3 @validation
  Scenario: Handle concurrent streaming sessions without degradation
    Given multiple concurrent streaming sessions are active
    When additional sessions are started up to the concurrency limit
    Then no individual session exceeds a time-to-first-token increase of more than 20% compared to single-session baseline
