# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Reviewer Notification and Escalation on Pending Items
  Reviewers are notified promptly and items escalate if unactioned.

  @TS-126 @FR-006 @SC-002 @P3 @acceptance
  Scenario: Notify reviewer within 60 seconds of new queue item
    Given a new item enters the review queue
    When it is assigned to a reviewer
    Then the reviewer is notified within 60 seconds through the configured notification channel

  @TS-127 @FR-007 @SC-003 @P3 @acceptance
  Scenario: Escalate unactioned items to secondary reviewer
    Given an item has been in the queue without action for longer than the configured escalation window
    When the escalation check runs
    Then the item is reassigned to a secondary reviewer and both reviewers are notified of the escalation
