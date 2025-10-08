# Meeting Recorder Setup

## Goal
Automatically ingest, hash, and file meeting recordings with transcripts.

## Steps
1. Save local recording to client folder
2. Compute SHA-256 and store in analysis doc
3. Upload transcript
4. Append Evidence Block to logs/evidence-log.md

## Evidence Block Template
```
**Recording Processing:**
> Tool: meeting_recorder_integration
> File: [name]
> Hash: [sha256]
> Transcript: [path]
> Confidence: High
```
