# Hybrid Search and Re-ranking — Contract

**Feature**: 017-hybrid-search-reranking | **Date**: 2026-03-24

## API Contract

### POST /search
- **Request**: `{"query": "string", "top_k": 5}`
- **Response**: `{"results": [{"doc_id": "string", "content": "string", "score": float, "rank": int}], "candidates_evaluated": 50}`
