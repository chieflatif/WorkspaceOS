```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Documentation Governance Policy",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-10-02",
  "updated": "2025-10-02",
  "status": "in_progress",
  "tags": ["governance", "documentation", "graph"],
  "related": [
    "cursor-workspace/context-engineering/memory-bank/active_context.md",
    "cursor-workspace/context-engineering/memory-bank/progress.md"
  ],
  "externalLinks": [],
  "summary": "Strict rules for documentation organization, cross-referencing, and validation across the workspace.",
  "canonical": true
}
```

### Purpose
Ensure all documents are consistently structured, discoverable, validated, and connected as a knowledge graph across multiple projects.

### Non-Negotiable Rules
- Must include JSON frontmatter at line 1 using the workspace schema.
- Must define `project`, `type`, and `status` correctly.
- Must include at least one `related` document.
- Must update `updated` on every edit.
- Must use lowercase kebab-case filenames; date prefix when chronological.
- Do not keep raw notes scattered; summarize and file governed docs.

### Placement
- File under the most specific project directory; avoid duplications.
- Cross-project content lives in `cursor-workspace/context-engineering/knowledge-base/` with explicit `related` links to each project.

### Cross-Referencing
- Maintain a minimum of one inbound and one outbound link per canonical doc where feasible.
- Use relative paths in `related`; mention paths in body using backticks.

### Lifecycles
- `draft` → `in_progress` → `approved` → `deprecated` → `archived`.
- Major policy changes require a dated Decision Record referencing prior versions.

### Quality Gates
- Frontmatter validation passes against `document-frontmatter.schema.json`.
- Graph validation shows zero orphans and no broken links.
- Summaries present, concise, and accurate.

### Checklists
- ✅ Frontmatter valid
- ✅ Correct directory and filename
- ✅ At least one `related` link
- ✅ Summary present
- ✅ Status appropriate
- ✅ Graph rebuilt and zero orphans

### Enforcement
- On save, run `scripts/validate-frontmatter.sh` and `scripts/build-doc-graph.sh`.
- Fail the operation if validation fails; fix before proceeding.

### Exceptions
- Assets and transcripts exempt but require timely summarization into governed docs.

