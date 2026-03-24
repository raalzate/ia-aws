# Multi-Agent Orchestration — Contract

**Feature**: 011-multi-agent-orchestration | **Date**: 2026-03-24

## Agent Interface

### Invoke Supervisor
```bash
aws bedrock-agent-runtime invoke-agent --agent-id {supervisor_id} --session-id {session} --input-text "Buy and invoice item X"
```

### Response
```json
{"completion": "Purchase successful. Invoice #123 generated.", "agents_invoked": ["inventory", "billing"]}
```
