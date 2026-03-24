# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Approve a Model Before Production Deployment
  As a risk manager or authorized approver, I want to review and approve a
  candidate model before it is deployed to production, so that only validated
  models serve live financial use cases.

  @TS-028 @FR-004 @FR-005 @SC-002 @P3 @acceptance
  Scenario: Block unapproved model from production deployment
    Given a new model version is registered
    When it is submitted for approval review
    Then it is placed in a pending state and cannot be deployed to production until explicitly approved

  @TS-029 @FR-004 @FR-006 @SC-002 @SC-004 @P3 @acceptance
  Scenario: Approve model and make it eligible for deployment
    Given an approver reviews a candidate model
    When they approve it
    Then the model's status is updated to approved and it becomes eligible for production deployment

  @TS-030 @FR-004 @FR-006 @SC-004 @P3 @acceptance
  Scenario: Reject model and record rejection reason
    Given an approver rejects a candidate model
    When they record the rejection
    Then the model is marked as rejected with the reason recorded and it is never deployed to production

  @TS-031 @FR-005 @SC-002 @P3 @validation
  Scenario: Prevent bypassing approval gate
    Given a model has not been approved
    When an attempt is made to deploy it to production directly
    Then the deployment is blocked and an unauthorized deployment attempt is logged
