# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Prevent Duplicate or Redundant Documents from Being Indexed
  As a knowledge base administrator, I want the validation pipeline to detect
  and reject documents that are exact duplicates of already-indexed content.

  @TS-040 @FR-007 @SC-001 @P3 @acceptance
  Scenario: Reject exact duplicate document with duplicate detection reason
    Given a document identical to an already-indexed document is uploaded
    When the validation pipeline runs
    Then the duplicate is rejected and quarantined with a duplicate detection reason

  @TS-041 @FR-007 @SC-004 @SC-005 @P3 @acceptance
  Scenario: Allow similar but non-identical document through validation
    Given a document that is similar but not identical to an existing document is uploaded
    When the validation pipeline runs
    Then it proceeds through normal validation without being blocked by duplicate detection
