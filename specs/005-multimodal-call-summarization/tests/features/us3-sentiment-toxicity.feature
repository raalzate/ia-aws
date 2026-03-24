# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Generate Sentiment and Toxicity Report for a Call
  As a QA analyst, I want a sentiment and toxicity report generated for each
  call, so that I can identify calls with frustrated customers or inappropriate
  interactions.

  @TS-049 @FR-004 @SC-003 @P3 @acceptance
  Scenario: Flag negative sentiment for frustrated customer
    Given a call transcript with expressed customer frustration
    When sentiment analysis runs
    Then the report indicates negative sentiment for the relevant portions of the call

  @TS-050 @FR-005 @SC-004 @P3 @acceptance
  Scenario: Flag toxic language segments with toxicity indicator
    Given a call transcript containing language that violates communication standards
    When toxicity analysis runs
    Then the report flags the relevant segments and assigns a toxicity indicator

  @TS-051 @FR-004 @FR-005 @SC-003 @P3 @acceptance
  Scenario: Record neutral sentiment and absent toxicity for routine call
    Given a routine, neutral support call
    When the report is generated
    Then sentiment is recorded as neutral and toxicity is flagged as absent
