# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Reviewer Approval, Edit, and Rejection Workflow
  Reviewers can approve, edit, or reject AI-generated responses.

  @TS-123 @FR-004 @FR-005 @SC-004 @P2 @acceptance
  Scenario: Reviewer approves response as-is
    Given a response is pending in the review queue
    When a reviewer approves it
    Then the original AI-generated response is delivered to the end user and the review action is logged

  @TS-124 @FR-004 @FR-005 @SC-004 @P2 @acceptance
  Scenario: Reviewer edits response before approving
    Given a reviewer edits the AI draft before approving
    When the edited response is submitted
    Then the user receives the reviewer-edited version, and the system records both the original AI draft and the final edited text

  @TS-125 @FR-004 @FR-005 @SC-004 @P2 @acceptance
  Scenario: Reviewer rejects response with reason
    Given a reviewer rejects a response
    When the rejection is submitted with a reason
    Then the user receives a safe fallback message, no AI content is delivered, and the rejection reason is logged
