# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Reasoning Trace Visibility
  An operator can inspect the full reasoning trace of a ReAct session.

  @TS-113 @FR-005 @SC-003 @P2 @acceptance
  Scenario: Full reasoning trace available for completed sessions
    Given a ReAct session has completed
    When an operator retrieves the session trace
    Then the trace contains an ordered list of all reasoning steps, each tool name called, the parameters passed, and the observation returned
