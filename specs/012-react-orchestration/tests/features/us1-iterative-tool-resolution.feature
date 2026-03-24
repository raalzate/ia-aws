# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Iterative Tool-Assisted Query Resolution
  The AI model reasons about what action to take, executes a tool, observes
  the result, and repeats until it can generate a final answer.

  @TS-111 @FR-001 @FR-002 @SC-001 @P1 @acceptance
  Scenario: Execute Reason-Act-Observe loop to produce grounded answer
    Given a user asks a question requiring real-world data
    When the AI model begins processing
    Then the system executes the Reason-Act-Observe loop: the model selects a tool, the system executes it, the model observes the result, and the cycle continues until the model produces a final answer grounded in tool outputs

  @TS-112 @FR-006 @SC-004 @P1 @acceptance
  Scenario: Handle tool failure gracefully with alternative reasoning
    Given a tool call returns an unexpected or empty result
    When the model observes the output
    Then the model reasons about an alternative approach and either invokes a different tool or gracefully concludes with an explanation of what data was unavailable
