# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Complex Query Resolution via Specialized Agents
  A user submits a query requiring multiple domain expertise and receives
  a single coherent response aggregated from specialized sub-agents.

  @TS-101 @FR-001 @FR-003 @FR-004 @SC-001 @P1 @acceptance
  Scenario: Aggregate responses from multiple specialized agents
    Given a user submits a query requiring both inventory and billing information
    When the supervisor agent receives it
    Then the system delegates sub-tasks to the Inventory Agent and the Billing Agent, aggregates their responses, and returns a single coherent answer to the user

  @TS-102 @FR-006 @SC-004 @P1 @acceptance
  Scenario: Return partial results when one sub-agent fails
    Given one sub-agent returns an error or empty result
    When the supervisor collects all sub-agent responses
    Then the final answer clearly indicates which domain data is unavailable while still providing results from the other agents

  @TS-103 @FR-001 @FR-004 @SC-002 @P1 @acceptance
  Scenario: Respond within acceptable time for multi-agent queries
    Given the system has two registered sub-agents
    When a user submits a multi-domain query
    Then the end-to-end response time does not exceed 10 seconds under normal load
