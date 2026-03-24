# Data Model: Hybrid Search and Re-ranking

**Feature**: 017-hybrid-search-reranking | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Search Query | API Gateway request | query_text, top_k, search_type |
| Candidate Set | OpenSearch results | doc_id, score, source (keyword/vector) |
| Re-ranked Result | Bedrock re-ranker output | doc_id, relevance_score, rank |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
