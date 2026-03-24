# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Security Policy Configuration and Management
  Policies can be updated at runtime without redeployment.

  @TS-145 @FR-004 @FR-005 @SC-003 @P2 @acceptance
  Scenario: New blocked topic takes effect without restart
    Given a new blocked topic is added to the active policy set
    When a query matching that topic is submitted immediately after the policy update
    Then the query is blocked without requiring a restart or redeployment
