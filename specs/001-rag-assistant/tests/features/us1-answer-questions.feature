# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Answer Questions from Organizational Knowledge
  As an internal user, I want to ask a question in natural language and receive
  a grounded, accurate answer drawn from the organization's private documents.

  @TS-001 @FR-001 @FR-002 @FR-003 @SC-001 @P1 @acceptance
  Scenario: Return grounded answer from knowledge base documents
    Given the knowledge base contains documents about an internal policy
    When a user submits a question about that policy
    Then the system returns an answer that accurately reflects the content of those documents

  @TS-002 @FR-005 @SC-003 @P1 @acceptance
  Scenario: Acknowledge absence when no relevant documents exist
    Given the knowledge base does not contain any document relevant to the question
    When a user submits the question
    Then the system returns a response indicating that no relevant information was found rather than inventing an answer

  @TS-003 @FR-002 @FR-003 @SC-001 @P1 @acceptance
  Scenario: Retrieve relevant fragments before generating response
    Given the knowledge base contains multiple documents on different topics
    When a user submits a question on a specific topic
    Then the system retrieves the most relevant document fragments for that topic before generating the response

  @TS-004 @FR-006 @SC-005 @P1 @validation
  Scenario: Handle retrieval errors gracefully
    Given the retrieval service is temporarily unavailable
    When a user submits a question
    Then the system returns a structured error response to the caller without crashing

  @TS-005 @FR-001 @SC-002 @P1 @acceptance
  Scenario: Respond within acceptable time window
    Given the knowledge base is populated and the endpoint is active
    When a user submits a valid question
    Then the system returns a response within 10 seconds under normal operating load
