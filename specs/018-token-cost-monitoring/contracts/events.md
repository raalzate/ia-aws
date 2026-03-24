# Token Cost Monitoring — Contract

**Feature**: 018-token-cost-monitoring | **Date**: 2026-03-24

## Event Flow

| Event | Source | Target | Payload |
|-------|--------|--------|---------|
| Model Invoked | Bedrock | CloudWatch Logs | `{"modelId": "string", "inputTokenCount": int, "outputTokenCount": int}` |
| Log Received | CloudWatch Subscription | Lambda | Log event with token data |
| Metric Published | Lambda | CloudWatch Metrics | `{"MetricName": "TokenCost", "Value": float, "Dimensions": [{"Name": "ModelId"}]}` |
