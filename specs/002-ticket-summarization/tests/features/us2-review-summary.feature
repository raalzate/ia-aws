# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Review Summary Alongside Original Ticket
  As a support analyst, I want to view both the generated summary and the full
  original ticket, so that I can validate the summary's accuracy.

  @TS-016 @FR-002 @FR-007 @SC-002 @P2 @acceptance
  Scenario: Access both original content and summary together
    Given a ticket has been summarized
    When an analyst accesses the ticket record
    Then both the original interaction history and the generated summary are accessible

  @TS-017 @FR-002 @SC-001 @P2 @acceptance
  Scenario: Summary does not contradict or omit core issue
    Given an analyst reads the summary
    When they compare it to the original
    Then the summary does not contradict or omit the core issue and resolution described in the original

  @TS-018 @FR-007 @SC-002 @P2 @validation
  Scenario: Unauthorized user cannot access ticket records
    Given a user without support analyst authorization
    When they attempt to access a ticket record
    Then access is denied and no ticket data is returned
