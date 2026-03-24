# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Record Which Model Served Each Request for Performance Comparison
  As a data analyst, I want each request to be tagged with which model served
  it, so that I can compare response quality, latency, and other metrics.

  @TS-069 @FR-004 @FR-005 @SC-003 @P3 @acceptance
  Scenario: Tag each request log with serving model identifier
    Given traffic is being split between two models
    When a request is served
    Then the request log includes a field identifying which model produced the response

  @TS-070 @FR-005 @SC-005 @P3 @acceptance
  Scenario: Query request logs filtered by model for metric comparison
    Given a set of logged requests from an A/B period
    When an analyst queries the logs filtered by model
    Then the two model groups are independently queryable for metric comparison

  @TS-071 @FR-004 @FR-005 @SC-003 @SC-004 @P3 @validation
  Scenario: Routing layer latency stays within acceptable threshold
    Given the routing layer is active with an A/B configuration
    When requests are served
    Then the routing layer adds no more than 50 milliseconds of additional latency per request compared to direct model invocation
