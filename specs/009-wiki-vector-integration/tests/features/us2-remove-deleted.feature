# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Remove Deleted or Archived Wiki Articles from the Vector Store
  As a knowledge management administrator, I want wiki articles that are deleted
  or archived to be removed from the vector store during synchronization, so
  that the RAG assistant does not serve outdated content.

  @TS-086 @FR-004 @SC-002 @P2 @acceptance
  Scenario: Remove deleted or archived article from vector store
    Given a wiki article has been deleted or archived since the last synchronization
    When the scheduled extraction runs
    Then the corresponding indexed content is removed from the vector store

  @TS-087 @FR-004 @SC-005 @P2 @acceptance
  Scenario: RAG assistant no longer returns content from removed article
    Given a removed article's content has been removed from the vector store
    When a query related to that article is submitted to the RAG assistant
    Then the response does not include content from the removed article

  @TS-088 @FR-004 @SC-002 @P2 @validation
  Scenario: Handle deletion of article that was never indexed
    Given a wiki article is deleted but was never previously indexed
    When the scheduled extraction runs
    Then the sync completes successfully without errors from attempting to remove a non-existent entry
