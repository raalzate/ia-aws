# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Pre-Inference Query Interception and Blocking
  All queries are evaluated against security policies before reaching the model.

  @TS-141 @FR-001 @FR-002 @SC-001 @P1 @acceptance
  Scenario: Block query matching a blocked-topic policy
    Given a user submits a query that matches a configured blocked-topic policy
    When the security layer evaluates it
    Then the query is rejected, a safe refusal message is returned to the user, and the model is never invoked

  @TS-142 @FR-001 @FR-002 @SC-001 @P1 @acceptance
  Scenario: Block prompt injection attempts
    Given a user submits a query containing a prompt injection pattern
    When the security layer evaluates it
    Then the query is blocked and a refusal is returned without the model seeing any part of the malicious instruction

  @TS-143 @FR-001 @SC-002 @P1 @acceptance
  Scenario: Forward safe queries without latency impact
    Given a user submits a query that does not violate any security policy
    When the security layer evaluates it
    Then the query is forwarded to the model without modification and without any noticeable latency impact

  @TS-144 @FR-007 @SC-005 @P1 @validation
  Scenario: Fail closed when security service is unavailable
    Given the security evaluation service is unavailable
    When a user submits a query
    Then the query is blocked rather than forwarded to the model
