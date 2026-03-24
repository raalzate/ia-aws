# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Ingest Documents from a Data Source into a Searchable Knowledge Base Automatically
  As a knowledge base administrator, I want documents from a designated data
  source to be automatically chunked, embedded, and indexed into a searchable
  vector store.

  @TS-072 @FR-001 @FR-002 @FR-003 @SC-001 @P1 @acceptance
  Scenario: Chunk embed and index documents from data source
    Given documents are present in the designated data source
    When the ingestion pipeline runs
    Then those documents are chunked, embedded, and indexed in the vector store, making their content retrievable by semantic search

  @TS-073 @FR-003 @SC-005 @P1 @acceptance
  Scenario: Return relevant chunks for semantic search query
    Given the ingestion pipeline runs
    When a query semantically related to the ingested document content is submitted
    Then the relevant chunks are returned as search results

  @TS-074 @FR-001 @SC-001 @P1 @acceptance
  Scenario: Complete ingestion without errors when no new documents exist
    Given the data source contains no new documents
    When the ingestion pipeline runs
    Then the pipeline completes successfully without errors and makes no unnecessary changes to the index

  @TS-075 @FR-006 @SC-002 @P1 @validation
  Scenario: Skip unsupported document format and continue pipeline
    Given the data source contains a document in an unsupported format
    When the ingestion pipeline runs
    Then the unsupported document is skipped and logged, and remaining documents are processed normally
