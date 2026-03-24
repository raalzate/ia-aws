# DO NOT MODIFY SCENARIOS
# These .feature files define expected behavior derived from requirements.
# During implementation:
#   - Write step definitions to match these scenarios
#   - Fix code to pass tests, don't modify .feature files
#   - If requirements change, re-run /iikit-04-testify

@US-1
Feature: Automatically Update the Vector Index When a Product Changes in the Source Database
  As a sales system owner, I want any product update in the source database to
  automatically trigger re-embedding and vector index update, so that the AI
  sales assistant always has current product information.

  @TS-092 @FR-001 @FR-002 @FR-003 @SC-001 @SC-004 @P1 @acceptance
  Scenario: Update vector index when product price changes
    Given a product's price is updated in the source database
    When the CDC pipeline captures the change
    Then the product's vector index entry is updated to reflect the new price, and the previous price is no longer retrievable

  @TS-093 @FR-001 @FR-002 @FR-003 @SC-001 @P1 @acceptance
  Scenario: Add new product to vector index on database insertion
    Given a new product is added to the source database
    When the CDC pipeline captures the insertion
    Then the new product is embedded and added to the vector index, making it retrievable by the AI assistant

  @TS-094 @FR-001 @FR-004 @SC-003 @P1 @acceptance
  Scenario: Remove deleted product from vector index
    Given a product is deleted from the source database
    When the CDC pipeline captures the deletion
    Then the product's entry is removed from the vector index, preventing the AI assistant from referencing a discontinued product

  @TS-095 @FR-001 @SC-001 @P1 @validation
  Scenario: Reflect product changes within acceptable time window
    Given a product is updated in the source database
    When the CDC pipeline processes the change
    Then the change is reflected in the vector index within 60 seconds under normal operating conditions
