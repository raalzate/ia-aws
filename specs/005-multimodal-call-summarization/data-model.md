# Data Model: Multimodal Call Summarization

**Feature**: 005-multimodal-call-summarization | **Date**: 2026-03-24

## Entity-to-Resource Mapping

| Entity | AWS Resource | Key Attributes |
|--------|-------------|----------------|
| Audio Recording | S3 Object (`/audio/`) | call_id, duration, format, upload_time |
| Transcript | S3 Object (`/transcripts/`) | call_id, text, language, confidence |
| Summary | S3 Object (`/summaries/`) | call_id, summary_text, key_topics |
| Sentiment Report | S3 Object (`/analysis/`) | call_id, sentiment, toxicity_score |

## State Transitions

| State | Trigger | Next State |
|-------|---------|------------|
| Not Provisioned | `deploy.sh` | Active |
| Active | Manual validation | Validated |
| Validated | `teardown.sh` | Destroyed |
| Destroyed | — | Terminal |
