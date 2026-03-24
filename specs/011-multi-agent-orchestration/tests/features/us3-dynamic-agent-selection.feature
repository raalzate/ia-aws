# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Dynamic Agent Selection Based on Query Content
  The supervisor selects only the relevant sub-agents based on the query
  content, avoiding unnecessary invocations.

  @TS-105 @FR-002 @FR-003 @SC-005 @P3 @acceptance
  Scenario: Only invoke relevant agents for single-domain queries
    Given a query that only mentions billing topics
    When the supervisor analyzes the request
    Then only the Billing Agent is invoked and no other agents are triggered unnecessarily

  @TS-106 @FR-007 @SC-002 @P3 @validation
  Scenario: Enforce maximum response time per request
    Given a configured maximum response time
    When a sub-agent exceeds the time limit
    Then the supervisor terminates the slow agent and returns available results
