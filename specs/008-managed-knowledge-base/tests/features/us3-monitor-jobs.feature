# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Monitor the Status of Ingestion and Synchronization Jobs
  As a platform engineer, I want visibility into the status of ingestion and
  synchronization runs so that I can detect and investigate issues without
  inspecting internal infrastructure directly.

  @TS-080 @FR-005 @SC-004 @P3 @acceptance
  Scenario: Query job status showing times documents and outcome
    Given an ingestion or synchronization job has run
    When its status is queried
    Then a record exists showing the start time, end time, number of documents processed, and outcome (success or failure)

  @TS-081 @FR-005 @FR-006 @SC-002 @SC-004 @P3 @acceptance
  Scenario: Report per-document failures without marking entire job as failed
    Given an ingestion job encounters a document it cannot process
    When the job completes
    Then the status record lists the failed document identifiers and error reasons without marking the entire job as failed if other documents were processed successfully
