# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Evaluation History and Trend Tracking
  Past evaluation runs are queryable with metric trend charts.

  @TS-185 @FR-005 @FR-007 @SC-004 @P3 @acceptance
  Scenario: View evaluation history with metric trends
    Given multiple evaluation runs have been completed for a model configuration
    When a user views the evaluation history for that configuration
    Then all past runs are listed in chronological order with their metric scores and a trend direction
