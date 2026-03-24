# Managed Knowledge Base — Contract

**Feature**: 008-managed-knowledge-base | **Date**: 2026-03-24

## Sync Interface

### Trigger Sync (API)
```bash
aws bedrock-agent start-ingestion-job --knowledge-base-id {kb_id} --data-source-id {ds_id}
```

### Query (API)
```bash
aws bedrock-agent-runtime retrieve --knowledge-base-id {kb_id} --retrieval-query '{"text": "query"}'
```
