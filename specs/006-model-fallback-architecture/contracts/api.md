# Model Fallback Architecture — Contract

**Feature**: 006-model-fallback-architecture | **Date**: 2026-03-24

## API Contract

### Invoke (via Step Functions)
- **Input**: `{"query": "string", "max_tokens": int}`
- **Output**: `{"response": "string", "model_used": "string", "fallback_triggered": bool}`
- **Error**: `{"error": "string", "both_models_failed": true}`
