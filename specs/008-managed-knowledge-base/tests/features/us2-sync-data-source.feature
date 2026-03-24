# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Keep the Knowledge Base Synchronized with the Data Source
  As a knowledge base administrator, I want the vector index to stay
  synchronized with the data source automatically, so that new or updated
  documents are reflected without manual re-indexing.

  @TS-076 @FR-004 @SC-001 @P2 @acceptance
  Scenario: Index new document added to data source after synchronization
    Given a new document is added to the data source
    When synchronization runs
    Then the new document's content is indexed and becomes searchable in the vector store

  @TS-077 @FR-004 @FR-007 @SC-003 @P2 @acceptance
  Scenario: Replace updated document content in vector index
    Given an existing document in the data source is updated
    When synchronization runs
    Then the updated content replaces the previous version in the vector index

  @TS-078 @FR-004 @SC-003 @P2 @acceptance
  Scenario: Remove deleted document content from vector store
    Given a document is removed from the data source
    When synchronization runs
    Then the corresponding indexed content is removed from the vector store

  @TS-079 @FR-004 @FR-007 @SC-003 @P2 @validation
  Scenario: No duplicate entries after updating a document
    Given an existing document has been updated in the data source
    When synchronization runs
    Then the updated content replaces the previous version with no duplicate chunks remaining
