```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "AI Agent Protocols",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-10-02",
  "updated": "2025-10-02",
  "status": "in_progress",
  "tags": ["agents", "protocols", "governance"],
  "related": [
    "cursor-workspace/context-engineering/critical-always/documentation-governance.md",
    "cursor-workspace/context-engineering/memory-bank/active_context.md"
  ],
  "externalLinks": [],
  "summary": "Behavioral rules for AI agents operating in this workspace, including context engineering, frontmatter, linking, and validation protocols.",
  "canonical": true
}
```

### Core Principles
- Treat repository as a multi-project knowledge graph.
- Documentation management has priority over ad-hoc code.

### Mandatory Flow
1. Check current state from `memory-bank/active_context.md` and print standardized header.
2. Use parallel reads/searches for context gathering.
3. When creating/editing docs, add/update JSON frontmatter.
4. Ensure at least one `related` link; avoid orphans.
5. Run validation scripts; fix issues before continuing.
6. Provide concise change summaries; avoid verbose diffs.

### Tooling Preferences
- Prefer built-in workspace tools; do not ask the user to run commands.
- Use pinned node versions where applicable; note validator warnings per project policy.

### Safety & Quality
- No destructive moves without updating links.
- Do not duplicate content; reference canonicals.
- Summarize CHATBOT transcripts into governed docs.

### Exit Criteria for a Task
- Frontmatter valid
- Links valid and graph rebuilt
- Progress logged in `progress.md`
- `active_context.md` updated

