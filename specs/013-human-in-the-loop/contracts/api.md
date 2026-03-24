# Human-in-the-Loop — Contract

**Feature**: 013-human-in-the-loop | **Date**: 2026-03-24

## Workflow Contract

### Input
```json
{"query": "string", "confidence_threshold": 0.7}
```

### Review Notification (SNS)
```json
{"request_id": "string", "response": "string", "confidence": 0.45, "task_token": "string"}
```

### Approval Callback
```json
{"task_token": "string", "approved": true, "edited_response": "string|null"}
```
