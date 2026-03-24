# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Performance and Quality Comparison Between Production and Shadow Models
  Side-by-side metrics dashboard with regression alerting.

  @TS-193 @FR-003 @FR-004 @SC-003 @P2 @acceptance
  Scenario: Display side-by-side comparison dashboard
    Given a shadow deployment has been running for a sufficient traffic volume
    When an engineer views the comparison dashboard
    Then the dashboard shows side-by-side metrics for production and shadow models: latency distribution, error rate, quality score, and token cost

  @TS-194 @FR-005 @SC-004 @P2 @acceptance
  Scenario: Alert on statistically significant regression
    Given the shadow model shows a statistically significant regression on any tracked metric
    When the dashboard is viewed
    Then the regression is highlighted visually and an alert is surfaced
