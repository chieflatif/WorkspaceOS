```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Transcripts Intake Area",
  "type": "readme",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-10-06",
  "updated": "2025-10-06",
  "status": "in_progress",
  "tags": ["transcripts", "intake", "chat-exports"],
  "related": [
    "cursor-workspace/context-engineering/critical-always/documentation-governance.md",
    "cursor-workspace/context-engineering/critical-always/agent-protocols.md"
  ],
  "externalLinks": [],
  "summary": "Centralized drop zone for exported chats; summarized and filed into governed docs.",
  "canonical": true
}
```

### Purpose
One place to drop every exported chat from Cursor sessions or other LLMs. Keep raw transcripts here; summarize and link them into governed documents.

### Structure
- `cursor-workspace/transcripts/inbox/` — raw, timestamped uploads
- `cursor-workspace/transcripts/processed/` — summarized + linked to governed docs
- `cursor-workspace/transcripts/templates/` — summary template

### Workflow
1. Drop transcript file into `inbox/`.
2. Create a summary using the template; include `related` links to governed docs.
3. Move transcript and summary into `processed/`.
4. Update `progress.md` and `active_context.md` as needed.
5. Run `scripts/validate-frontmatter.sh` and `scripts/build-doc-graph.sh`.

### Notes
- Prefer a single centralized intake to avoid fragmentation.
- Summaries must include clear `related` links to final home docs.

