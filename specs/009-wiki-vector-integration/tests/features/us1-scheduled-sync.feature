# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Synchronize Updated Wiki Articles to the Vector Store on a Schedule
  As a knowledge management administrator, I want updated articles from the
  corporate wiki to be automatically extracted, embedded, and upserted into
  the vector store on a regular schedule.

  @TS-082 @FR-001 @FR-002 @FR-003 @SC-001 @P1 @acceptance
  Scenario: Re-embed and upsert updated wiki articles
    Given one or more wiki articles have been updated since the last synchronization
    When the scheduled extraction runs
    Then the updated articles are re-embedded and upserted into the vector store, replacing any previous versions

  @TS-083 @FR-002 @SC-001 @P1 @acceptance
  Scenario: Skip sync when no articles have been updated
    Given no wiki articles have been updated since the last synchronization
    When the scheduled extraction runs
    Then the sync completes without making unnecessary changes to the vector store

  @TS-084 @FR-001 @FR-003 @SC-001 @P1 @acceptance
  Scenario: Embed and add newly published wiki article
    Given a new wiki article is published
    When the scheduled extraction runs
    Then the new article is embedded and added to the vector store, making it retrievable by the RAG assistant

  @TS-085 @FR-007 @SC-001 @P1 @validation
  Scenario: No duplicate embeddings after sync for same article
    Given a wiki article has been updated and synced multiple times
    When the vector store is queried
    Then no duplicate embeddings exist for the same wiki article
