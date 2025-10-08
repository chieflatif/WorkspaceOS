```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Meeting Recorder Integration Setup",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["integrations", "meeting-recorder", "setup"],
  "related": ["cursor-workspace/development/integrations/README.md"],
  "externalLinks": [],
  "summary": "Setup guide for automatic meeting recording ingestion with hashing, transcript processing, and evidence logging.",
  "canonical": true
}
```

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
