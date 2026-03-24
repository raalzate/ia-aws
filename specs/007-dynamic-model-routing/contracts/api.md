# Dynamic Model Routing — Contract

**Feature**: 007-dynamic-model-routing | **Date**: 2026-03-24

## API Contract

### POST /invoke
- **Request**: `{"query": "string"}`
- **Response**: `{"response": "string", "model": "A|B", "request_id": "string"}`

### Traffic Config (AppConfig)
```json
{"model_a_percentage": 70, "model_b_percentage": 30}
```
