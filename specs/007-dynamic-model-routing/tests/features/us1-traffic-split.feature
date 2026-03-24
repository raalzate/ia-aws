# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Split Traffic Between Two Models According to a Configured Percentage
  As a product manager, I want to configure what percentage of live user traffic
  is sent to each of two models, so that I can run a controlled A/B comparison.

  @TS-062 @FR-001 @FR-006 @SC-001 @P1 @acceptance
  Scenario: Distribute traffic according to configured 80/20 split
    Given the routing configuration is set to send 80% of traffic to Model A and 20% to Model B
    When 1000 requests are submitted
    Then approximately 800 requests are served by Model A and approximately 200 by Model B, within a 5% tolerance

  @TS-063 @FR-001 @FR-007 @SC-001 @P1 @acceptance
  Scenario: Route all traffic to single model at 100/0 split
    Given the routing configuration is set to 100% to one model
    When requests are submitted
    Then all requests are served exclusively by that model with none going to the other

  @TS-064 @FR-001 @FR-007 @SC-001 @P1 @acceptance
  Scenario: Disable a model by setting its traffic to 0%
    Given the routing configuration is set to 0%/100%
    When requests are submitted
    Then no requests are routed to the 0% model, effectively disabling it without code changes

  @TS-065 @FR-002 @SC-001 @P1 @validation
  Scenario: Reject configuration with percentages not summing to 100
    Given a traffic split configuration where percentages do not sum to 100%
    When the configuration is submitted
    Then the system rejects the invalid configuration with an error
