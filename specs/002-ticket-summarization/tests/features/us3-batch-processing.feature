# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Batch Processing of Multiple Tickets
  As an operations manager, I want multiple stored tickets to be summarized in
  a single run, so that backlogs of unprocessed tickets can be handled without
  manual intervention on each one.

  @TS-019 @FR-004 @SC-003 @P3 @acceptance
  Scenario: Summarize all eligible tickets in a batch run
    Given multiple tickets are stored and have not yet been summarized
    When the batch process is triggered
    Then all eligible tickets receive a generated summary

  @TS-020 @FR-005 @SC-003 @P3 @acceptance
  Scenario: Continue batch processing when one ticket fails
    Given one ticket in a batch causes a processing error
    When the batch runs
    Then the remaining tickets are still processed and the failed ticket is flagged for review without halting the entire batch

  @TS-021 @FR-004 @FR-005 @SC-003 @P3 @validation
  Scenario: Report batch processing results with failure details
    Given a batch process has completed with some failures
    When the processing report is retrieved
    Then it shows the total tickets processed, succeeded, and failed with failure reasons recorded
