# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Combined Keyword and Semantic Retrieval for RAG Queries
  Keyword and semantic search run in parallel for comprehensive retrieval.

  @TS-161 @FR-001 @SC-001 @P1 @acceptance
  Scenario: Semantic search surfaces documents missed by keyword search
    Given a user submits a query whose meaning matches a document but shares no keywords with it
    When the hybrid search runs
    Then the semantic search component surfaces the relevant document and it is included in the candidate set

  @TS-162 @FR-001 @SC-001 @P1 @acceptance
  Scenario: Keyword search surfaces exact-match documents
    Given a user submits a query containing precise technical terms
    When the hybrid search runs
    Then the keyword search component ensures that document appears in the candidate set even if its semantic embedding is not the closest match
