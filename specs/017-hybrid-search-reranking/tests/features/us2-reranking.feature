# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Re-ranking Candidate Results for Maximum Relevance
  A re-ranking model scores the combined candidates for optimal ordering.

  @TS-163 @FR-002 @FR-003 @FR-004 @SC-001 @SC-002 @P2 @acceptance
  Scenario: Re-ranked results outperform individual search methods
    Given keyword and semantic search have each returned a set of candidate documents
    When the re-ranking model scores the combined candidate set
    Then the top-K results contain demonstrably more relevant documents than the top-K from either search method alone

  @TS-164 @FR-006 @SC-004 @P2 @validation
  Scenario: Fallback to merged results when re-ranker unavailable
    Given the re-ranking model is unavailable
    When a retrieval request is processed
    Then the system falls back to a merged-and-sorted candidate list without blocking the query
