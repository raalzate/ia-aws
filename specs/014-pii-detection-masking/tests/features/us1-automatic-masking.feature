# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Automatic PII Masking Before AI Processing
  User inputs are scanned for PII and masked before reaching the AI model.

  @TS-131 @FR-001 @FR-002 @FR-003 @SC-001 @SC-002 @P1 @acceptance
  Scenario: Mask PII entities with labeled placeholders
    Given a user submits a message containing a full name, email address, and phone number
    When the input passes through the PII detection layer
    Then each entity is replaced with a labeled placeholder and the masked text is what reaches the AI model

  @TS-132 @FR-006 @SC-004 @P1 @acceptance
  Scenario: Pass through text unchanged when no PII detected
    Given a user submits a message with no PII
    When the detection layer processes it
    Then the text is passed through unchanged without modification and without any performance penalty beyond the detection scan

  @TS-133 @FR-007 @SC-002 @P1 @validation
  Scenario: Block input when PII detection service fails
    Given the PII detection service is unavailable
    When a user submits a message
    Then the input is not forwarded to the AI model and the user receives an error message
