# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Automatically Summarize a Support Ticket
  As a support analyst, I want the system to automatically generate a concise
  summary of a customer support ticket, so that I can quickly understand the
  issue and resolution history.

  @TS-012 @FR-001 @FR-002 @SC-001 @SC-004 @P1 @acceptance
  Scenario: Generate and persist summary for multi-message ticket
    Given a support ticket with multiple customer and agent messages is stored
    When the summarization process runs
    Then a concise summary is generated and persisted alongside the original ticket

  @TS-013 @FR-003 @SC-001 @P1 @acceptance
  Scenario: Handle single short message ticket without error
    Given a ticket that contains only a single short message
    When the summarization process runs
    Then the system still produces a valid summary without error

  @TS-014 @FR-006 @SC-005 @P1 @validation
  Scenario: Preserve original ticket content during summarization
    Given a support ticket is stored in the designated storage location
    When the summarization process runs and completes
    Then the original ticket content is never modified or deleted

  @TS-015 @FR-001 @SC-004 @P1 @acceptance
  Scenario: Complete summarization within time limit
    Given a support ticket of standard length is stored
    When the summarization process runs
    Then the summary is generated and persisted within 60 seconds
