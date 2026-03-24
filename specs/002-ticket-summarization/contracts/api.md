# Ticket Summarization PoC — Contract

**Feature**: 002-ticket-summarization | **Date**: 2026-03-24

## Interface

This is a batch/notebook-driven PoC — no API endpoint exposed.

### Input Format (S3)
- Path: `s3://{bucket}/tickets/{ticket_id}.json`
- Schema: `{"ticket_id": "string", "content": "string", "timestamp": "ISO8601"}`

### Output Format (S3)
- Path: `s3://{bucket}/outputs/{ticket_id}-summary.json`
- Schema: `{"ticket_id": "string", "summary": "string", "model_id": "string", "generated_at": "ISO8601"}`
