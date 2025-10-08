```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Cursor Workspace Overview",
  "type": "readme",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-10-02",
  "updated": "2025-10-02",
  "status": "in_progress",
  "tags": ["overview", "governance"],
  "related": [
    "cursor-workspace/context-engineering/critical-always/documentation-governance.md",
    "cursor-workspace/context-engineering/critical-always/agent-protocols.md"
  ],
  "externalLinks": [],
  "summary": "How to work in this multi-project knowledge graph with strict documentation rules.",
  "canonical": true
}
```

### What this is
A multi-project knowledge graph: your business, clients, and projects are organized as governed documents with strict frontmatter, linking, and validation.

### How to work
- Start each response with the UYSP header.
- Create docs using templates under `cursor-workspace/context-engineering/critical-always/templates/`.
- Include JSON frontmatter exactly as specified and maintain `updated`.
- Add at least one `related` link to avoid orphans.
- After edits: run `scripts/validate-frontmatter.sh` and `scripts/build-doc-graph.sh`.

### Key Policies
- See `cursor-workspace/context-engineering/critical-always/documentation-governance.md`.
- See `cursor-workspace/context-engineering/critical-always/agent-protocols.md`.

### Utilities
- `scripts/validate-frontmatter.sh`
- `scripts/build-doc-graph.sh`

### Status
This governance is live and will evolve via decision records.

