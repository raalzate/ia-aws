# Security Guardrails — Contract

**Feature**: 015-security-guardrails | **Date**: 2026-03-24

## API Contract

### POST /invoke
- **Request**: `{"query": "string"}`
- **Response (safe)**: `{"response": "string", "guardrail_action": "NONE"}`
- **Response (blocked)**: `{"response": "I cannot respond to that request.", "guardrail_action": "BLOCKED", "matched_policy": "string"}`
