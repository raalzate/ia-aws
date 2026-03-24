# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Monitor Synchronization Health and Report Extraction Failures
  As a platform engineer, I want visibility into each scheduled synchronization
  run's outcome so that I can detect extraction or embedding failures before
  they silently degrade the knowledge base.

  @TS-089 @FR-005 @SC-003 @P3 @acceptance
  Scenario: Report articles extracted upserted removed and failed
    Given a scheduled synchronization has completed
    When the run status is queried
    Then a report is available showing the number of articles extracted, upserted, removed, and any that failed to process

  @TS-090 @FR-006 @SC-004 @P3 @acceptance
  Scenario: Flag failed article and continue processing remaining
    Given a synchronization run encounters an article that cannot be processed
    When the run completes
    Then the article is flagged in the status report with an error reason and the rest of the articles are processed normally

  @TS-091 @FR-005 @SC-003 @P3 @validation
  Scenario: Status report accessible within time limit after completion
    Given a scheduled synchronization has completed
    When a platform engineer queries the run status
    Then the report is accessible within 5 minutes of run completion
