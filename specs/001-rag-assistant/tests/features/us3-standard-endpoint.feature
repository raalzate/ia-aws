# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-3
Feature: Query the Endpoint via a Standard Interface
  As a developer or integrated system, I want to call the RAG assistant through
  a well-defined endpoint, so that I can embed question-answering capabilities
  in other applications.

  @TS-010 @FR-001 @SC-005 @SC-002 @P3 @contract
  Scenario: Return structured response for valid query
    Given the endpoint is active
    When a valid query request is submitted
    Then the system responds with a structured answer within an acceptable time window

  @TS-011 @FR-006 @SC-005 @P3 @validation
  Scenario: Return clear error for malformed or empty query
    Given a malformed or empty query is submitted
    When the endpoint receives the request
    Then the system returns a clear error response without crashing or returning a hallucinated answer
