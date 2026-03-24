# RAG Assistant — API Contract

**Feature**: 001-rag-assistant | **Date**: 2026-03-24

## REST API

### POST /query
- **Request**: `{"query": "string"}`
- **Response**: `{"answer": "string", "sources": [{"fragment_id": "string", "doc_id": "string", "text": "string"}], "request_id": "string"}`
- **Error (no context)**: `{"answer": "No relevant information found in the knowledge base.", "sources": [], "request_id": "string"}`
- **Error (auth)**: `401 {"message": "Unauthorized"}`
