# Document Validation for RAG — Contract

**Feature**: 004-document-validation-rag | **Date**: 2026-03-24

## Event Flow

| Event | Source | Target | Payload |
|-------|--------|--------|---------|
| Document Uploaded | S3 PutObject | Lambda | `{"bucket": "string", "key": "string", "size": int}` |
| Validation Passed | Lambda | KB Sync | `{"doc_id": "string", "quality_score": float}` |
| Validation Failed | Lambda | S3 Move | `{"doc_id": "string", "failures": ["string"]}` |
