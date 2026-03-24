# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Consistent Placeholder Mapping Within a Session
  The same PII entity receives the same placeholder across messages.

  @TS-134 @FR-004 @SC-003 @P2 @acceptance
  Scenario: Same name gets same placeholder across messages
    Given a user mentions the same person's name twice in different messages within the same session
    When both messages are processed
    Then the same placeholder identifier is assigned to that name in both messages
