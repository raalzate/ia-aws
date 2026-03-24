# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Retrieval Quality Monitoring and Feedback
  Precision and MRR metrics are computed for evaluation.

  @TS-165 @FR-007 @SC-003 @P3 @acceptance
  Scenario: Compute retrieval quality metrics in evaluation mode
    Given a retrieval evaluation is run against a labeled query-document relevance dataset
    When the results are collected
    Then the system computes and records precision at K and mean reciprocal rank for both the pre-reranking and post-reranking result sets

  @TS-166 @FR-005 @SC-005 @P3 @validation
  Scenario: Change keyword-to-semantic weighting without redeployment
    Given a new weighting ratio configuration is applied
    When the next retrieval request is processed
    Then the new weighting is in effect without requiring a redeployment
