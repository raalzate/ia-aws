# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-2
Feature: Traceable Response with Source Fragments
  As an internal user, I want to see which document fragments were used to generate
  an answer, so that I can verify the information and navigate to the original source.

  @TS-006 @FR-004 @SC-004 @P2 @acceptance
  Scenario: Include source fragment identifiers in response
    Given a question was answered using retrieved fragments
    When the response is returned
    Then each fragment's source identifier is included alongside the answer

  @TS-007 @FR-004 @SC-004 @P2 @acceptance
  Scenario: Answer content is supported by cited fragments
    Given a response is generated
    When a user inspects the cited fragments
    Then the answer content is directly supported by those fragments and not contradicted by them

  @TS-008 @FR-004 @FR-007 @SC-004 @P2 @validation
  Scenario: Log query and retrieval results for auditability
    Given the system processes a user query
    When fragments are retrieved and a response is generated
    Then the query and its associated retrieval results are logged for auditability

  @TS-009 @FR-004 @SC-004 @P2 @validation
  Scenario: Response with no fragments still includes empty references field
    Given the knowledge base has no relevant content for a query
    When the system returns a no-information-found response
    Then the response includes an empty references field rather than omitting it entirely
