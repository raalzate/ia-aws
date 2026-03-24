# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Handle High-Frequency Product Updates Without Losing Changes
  As a sales operations manager, I want the system to handle rapid or concurrent
  product updates reliably, so that no change event is dropped during periods of
  high catalog activity.

  @TS-096 @FR-001 @FR-005 @SC-002 @P2 @acceptance
  Scenario: Process all updates in a burst without dropping events
    Given 100 product updates are applied to the source database within a short time window
    When the CDC pipeline processes them
    Then all 100 corresponding vector index entries are updated accurately and none are dropped

  @TS-097 @FR-005 @SC-002 @P2 @acceptance
  Scenario: Reflect most recent version after rapid successive updates
    Given the same product is updated multiple times in rapid succession
    When the CDC pipeline processes the updates
    Then the final state of the vector index reflects the most recent version of the product, not an intermediate state

  @TS-098 @FR-005 @FR-007 @SC-002 @P2 @validation
  Scenario: Maintain event ordering for same product updates
    Given multiple change events for the same product are captured
    When the CDC pipeline processes them
    Then the events are processed in order ensuring the final index state reflects the latest change
