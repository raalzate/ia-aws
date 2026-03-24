# Data Model: Product Catalog CDC

**Feature**: 010-product-catalog-cdc | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Product | DynamoDB Item | product_id, name, description, price, category |
| Change Event | DynamoDB Stream Record | event_type (INSERT/MODIFY/REMOVE), new_image, old_image |
| Product Vector | OpenSearch Document | product_id, vector, metadata, updated_at |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
