# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Budget Alerts and Spending Threshold Enforcement
  Soft alerts notify on approaching limits; hard caps block invocations.

  @TS-175 @FR-005 @FR-006 @SC-003 @P3 @acceptance
  Scenario: Send soft alert at 80% of budget threshold
    Given a team has a configured soft alert threshold and their cumulative spend reaches 80% of that threshold
    When the next cost record is written
    Then an alert notification is sent to the configured recipients indicating the spend level and the threshold

  @TS-176 @FR-005 @FR-006 @SC-004 @P3 @acceptance
  Scenario: Block invocations when hard cap is reached
    Given a team has a configured hard spending cap and their cumulative spend reaches 100% of the cap
    When the next invocation is attempted by a member of that team
    Then the invocation is blocked before reaching the model and the user receives a clear message
