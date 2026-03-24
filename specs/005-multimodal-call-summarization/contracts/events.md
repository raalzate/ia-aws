# Multimodal Call Summarization — Contract

**Feature**: 005-multimodal-call-summarization | **Date**: 2026-03-24

## Pipeline Events

| Step | Input | Output | Format |
|------|-------|--------|--------|
| Upload | Audio file | S3 event | `{"bucket": "string", "key": "audio/{call_id}.wav"}` |
| Transcribe | S3 audio path | Transcript JSON | `{"call_id": "string", "transcript": "string"}` |
| Summarize | Transcript text | Summary JSON | `{"call_id": "string", "summary": "string", "topics": []}` |
| Analyze | Transcript text | Analysis JSON | `{"call_id": "string", "sentiment": "string", "toxicity": float}` |
