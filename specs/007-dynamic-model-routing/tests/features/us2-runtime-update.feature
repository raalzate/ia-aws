# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Update the Traffic Split Without Code Changes or Redeployment
  As a product manager or platform engineer, I want to change the traffic split
  percentage at runtime through configuration, so that I can adjust the
  experiment without deploying new code.

  @TS-066 @FR-003 @SC-002 @P2 @acceptance
  Scenario: Reflect updated traffic split without service restart
    Given the system is routing 50%/50% between two models
    When the configuration is updated to 90%/10%
    Then traffic distribution for new requests reflects the new ratio without any service restart

  @TS-067 @FR-003 @SC-002 @P2 @acceptance
  Scenario: No dropped requests during configuration update
    Given a configuration update is applied
    When the update takes effect
    Then there is no period of dropped requests or increased error rates as a result of the change

  @TS-068 @FR-003 @SC-002 @P2 @validation
  Scenario: Configuration change takes effect within time limit
    Given a traffic split configuration change is submitted
    When the change is applied
    Then new requests reflect the updated split within 30 seconds of the update
