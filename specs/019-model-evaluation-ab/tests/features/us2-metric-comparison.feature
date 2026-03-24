# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Automated Quality Metric Computation and Comparison Report
  Quality metrics are computed and a comparison report is generated.

  @TS-183 @FR-003 @FR-004 @SC-002 @SC-003 @P2 @acceptance
  Scenario: Produce comparison report with side-by-side metrics
    Given an evaluation run has completed and expected answers are available
    When metric computation is triggered
    Then the system calculates accuracy, relevance, and robustness scores for each model and produces a comparison report with deltas

  @TS-184 @FR-004 @SC-005 @P2 @acceptance
  Scenario: Report identifies winner per metric with recommendation
    Given a comparison report is generated
    When a decision-maker reviews it
    Then the report clearly identifies which model scores higher on each metric with a summary recommendation
