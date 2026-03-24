# PII Detection and Masking — Contract

**Feature**: 014-pii-detection-masking | **Date**: 2026-03-24

## API Contract

### POST /invoke
- **Request**: `{"text": "My name is John, email john@example.com"}`
- **Response**: `{"response": "string", "pii_detected": [{"type": "NAME", "count": 1}, {"type": "EMAIL", "count": 1}]}`

### Masking Format
`NAME` → `[NAME]`, `EMAIL` → `[EMAIL]`, `PHONE` → `[PHONE]`, `SSN` → `[SSN]`
