# WebSocket Streaming — Contract

**Feature**: 016-websocket-streaming | **Date**: 2026-03-24

## WebSocket Contract

### Routes
- `$connect` — Client connects; Lambda stores connection_id
- `sendMessage` — Client sends query; Lambda streams response back
- `$disconnect` — Client disconnects; Lambda removes connection_id

### sendMessage Payload
```json
{"action": "sendMessage", "query": "string"}
```

### Stream Response (per chunk)
```json
{"chunk": "string", "index": int, "done": bool}
```
