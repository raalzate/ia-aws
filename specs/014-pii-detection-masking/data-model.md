# Data Model: PII Detection and Masking

**Feature**: 014-pii-detection-masking | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| User Input | API Gateway request | text, request_id |
| PII Entity | Comprehend detection | type (NAME/EMAIL/PHONE), offset, score |
| Masked Text | Lambda output | original_length, entities_masked, masked_text |
| Response | Bedrock output | response_text (PII-free) |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
