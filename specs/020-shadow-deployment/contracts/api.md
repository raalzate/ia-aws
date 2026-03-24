# Shadow Deployment — Contract

**Feature**: 020-shadow-deployment | **Date**: 2026-03-24

## API Contract

### POST /predict
- **Request**: `{"input": "string"}`
- **Response** (from production variant only): `{"prediction": "string", "model_version": "string"}`

### Shadow Metrics (CloudWatch)
- `ShadowLatencyP50`, `ShadowLatencyP99`
- `ProductionLatencyP50`, `ProductionLatencyP99`
- `ShadowErrorRate`, `ProductionErrorRate`
