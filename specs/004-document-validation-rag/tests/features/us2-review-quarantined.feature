# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Review Quarantined Documents and Their Failure Reasons
  As a content manager, I want to see a list of quarantined documents along
  with the specific reasons they were rejected, so that I can correct issues
  and resubmit valid versions.

  @TS-037 @FR-005 @SC-002 @P2 @acceptance
  Scenario: List quarantined document with failure reason and timestamp
    Given a document has been quarantined
    When a content manager queries the quarantine store
    Then the document is listed with its failure reason and the timestamp of rejection

  @TS-038 @FR-001 @FR-002 @SC-004 @P2 @acceptance
  Scenario: Re-upload corrected document as independent submission
    Given a content manager corrects the issues in a rejected document and re-uploads it
    When validation runs again
    Then the corrected document is evaluated independently as a new submission

  @TS-039 @FR-005 @SC-002 @P2 @validation
  Scenario: Quarantine store returns empty list when no documents are quarantined
    Given no documents have been quarantined
    When a content manager queries the quarantine store
    Then an empty list is returned without error
