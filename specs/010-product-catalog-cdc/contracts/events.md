# Product Catalog CDC — Contract

**Feature**: 010-product-catalog-cdc | **Date**: 2026-03-24

## CDC Event Flow

| Event | Source | Target | Payload |
|-------|--------|--------|---------|
| Product Changed | DynamoDB Streams | Lambda | `{"eventName": "INSERT|MODIFY|REMOVE", "dynamodb": {"NewImage": {}, "OldImage": {}}}` |
| Vector Updated | Lambda | OpenSearch | `{"product_id": "string", "action": "upsert|delete"}` |
