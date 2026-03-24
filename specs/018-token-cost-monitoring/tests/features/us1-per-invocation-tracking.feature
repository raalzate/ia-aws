# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Per-Invocation Token Tracking and Cost Calculation
  Every AI invocation is recorded with token counts and calculated cost.

  @TS-171 @FR-001 @FR-002 @SC-001 @SC-002 @P1 @acceptance
  Scenario: Record token counts and cost for each invocation
    Given a user submits a query that is processed by the AI model
    When the model returns a response
    Then the system records input token count, output token count, model identifier, calculated cost, user identifier, and timestamp

  @TS-172 @FR-002 @FR-007 @SC-002 @P1 @acceptance
  Scenario: Apply updated pricing to new invocations only
    Given a model's pricing changes
    When the updated pricing is applied to the configuration
    Then all subsequent invocations use the new pricing while historical records retain original pricing
