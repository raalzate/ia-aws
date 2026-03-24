# ReAct Orchestration — Contract

**Feature**: 012-react-orchestration | **Date**: 2026-03-24

## ReAct Loop Contract

### Input
```json
{"query": "What is the weather in NY?", "max_iterations": 5}
```

### Tool Schema
```json
{"tool_name": "GetWeather", "parameters": {"city": "string"}, "returns": {"temperature": "string"}}
```

### Output
```json
{"answer": "The weather in NY is 20°C", "iterations": 2, "tools_used": ["GetWeather"]}
```
