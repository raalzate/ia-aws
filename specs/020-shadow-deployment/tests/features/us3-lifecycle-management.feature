# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Shadow Deployment Lifecycle Management
  Operators can promote, pause, resume, and stop shadow deployments.

  @TS-195 @FR-006 @SC-005 @P3 @acceptance
  Scenario: Promote shadow model to production
    Given a shadow deployment is active and an operator initiates a promotion
    When the promotion is confirmed
    Then the shadow model becomes the new production model, the previous model is retired, and the promotion event is logged

  @TS-196 @FR-006 @SC-005 @P3 @acceptance
  Scenario: Pause shadow deployment preserving historical data
    Given an operator pauses a shadow deployment
    When production traffic continues
    Then no requests are mirrored during the pause period but all historical shadow data is preserved and the deployment can be resumed
