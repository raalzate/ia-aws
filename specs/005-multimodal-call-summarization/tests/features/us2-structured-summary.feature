# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Generate a Structured Summary of a Transcribed Call
  As a support team manager, I want a structured summary generated from each
  call transcript, so that I can quickly understand what the call was about,
  actions taken, and the outcome.

  @TS-046 @FR-003 @SC-002 @P2 @acceptance
  Scenario: Generate structured summary with issue actions and outcome
    Given a call transcript is available
    When summarization runs
    Then a structured summary is generated identifying the primary issue discussed, the actions taken, and the outcome of the call

  @TS-047 @FR-003 @SC-002 @P2 @acceptance
  Scenario: Reflect unresolved status accurately without fabrication
    Given a call with no clear resolution
    When summarization runs
    Then the summary accurately reflects the unresolved status rather than fabricating a resolution

  @TS-048 @FR-003 @FR-006 @SC-002 @P2 @validation
  Scenario: Store summary as part of complete call record
    Given a call has been transcribed and summarized
    When the call record is retrieved
    Then the transcript, summary, and reports are stored together as a complete call record accessible to QA and support teams
