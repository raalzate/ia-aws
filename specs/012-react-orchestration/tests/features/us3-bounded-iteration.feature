# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Bounded Iteration to Prevent Infinite Loops
  The system enforces a maximum number of reasoning iterations.

  @TS-114 @FR-004 @SC-002 @P3 @acceptance
  Scenario: Terminate after maximum iterations with partial answer
    Given the system is configured with a maximum of 5 reasoning iterations
    When a session reaches 5 iterations without a final answer
    Then the system terminates the loop and returns the best available partial answer along with a notice that the maximum iteration limit was reached

  @TS-115 @FR-007 @SC-005 @P3 @validation
  Scenario: Add new tool without changing orchestration logic
    Given a new tool is registered in the tool registry
    When a query requiring that tool is submitted
    Then the model can select and invoke the new tool without any changes to the core orchestration loop
