# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Supervisor Delegation Transparency
  An operator can review the execution log to see which sub-agents were
  invoked and what inputs/outputs they processed.

  @TS-104 @FR-005 @SC-003 @P2 @acceptance
  Scenario: Execution log shows complete delegation chain
    Given a query has been processed by the multi-agent system
    When an operator retrieves the execution log for that query
    Then the log lists each sub-agent invoked, the input it received, and the output it produced
