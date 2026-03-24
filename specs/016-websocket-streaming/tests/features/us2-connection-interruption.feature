# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Connection Interruption Handling and Graceful Degradation
  Disconnected clients can reconnect and receive buffered content.

  @TS-153 @FR-004 @SC-002 @P2 @acceptance
  Scenario: Deliver remaining response after reconnection
    Given a streaming response is in progress and the client connection drops
    When the client reconnects within the configured reconnection window
    Then the system delivers the remainder of the response so the user receives the complete answer

  @TS-154 @FR-006 @SC-005 @P2 @acceptance
  Scenario: Clean session closure after reconnection timeout
    Given the client does not reconnect within the reconnection window
    When the session expires
    Then the system releases all buffered content and the session is closed cleanly without resource leaks
