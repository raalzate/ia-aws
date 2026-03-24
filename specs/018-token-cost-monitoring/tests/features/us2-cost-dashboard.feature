# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Cost Dashboard by User, Team, and Department
  Managers can view aggregated spending reports by organizational hierarchy.

  @TS-173 @FR-003 @FR-004 @SC-005 @P2 @acceptance
  Scenario: Display cost breakdown by department and date range
    Given invocations have been recorded for multiple users across different teams
    When a manager views the cost dashboard filtered by department and date range
    Then the dashboard displays the total token cost per user and per team within that department

  @TS-174 @FR-003 @SC-005 @P2 @validation
  Scenario: Prevent double-counting for multi-team users
    Given a user belongs to more than one team
    When their invocations are attributed
    Then each invocation is attributed to exactly one team based on the active team assignment at invocation time
