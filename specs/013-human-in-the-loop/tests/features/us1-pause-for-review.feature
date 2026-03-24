# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Pausing High-Stakes Responses for Human Review
  Responses below confidence threshold or on sensitive topics are withheld
  and placed in a human review queue.

  @TS-121 @FR-001 @FR-002 @SC-001 @P1 @acceptance
  Scenario: Low confidence response routed to review queue
    Given the AI generates a response with a confidence score below the configured threshold
    When the response is evaluated by the routing logic
    Then the response is withheld from the user and placed in a human review queue with the original query, the draft response, and the confidence score

  @TS-122 @FR-001 @FR-002 @SC-001 @P1 @acceptance
  Scenario: Sensitive topic response paused regardless of confidence
    Given a response is classified as touching a sensitive topic
    When the routing logic evaluates it
    Then the response is paused regardless of confidence score and routed to the appropriate reviewer role
