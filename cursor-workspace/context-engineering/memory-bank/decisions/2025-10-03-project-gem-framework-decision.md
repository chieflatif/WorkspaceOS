```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "2025-10-03 Project/Gem Framework Decision",
  "type": "decision",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-10-03",
  "updated": "2025-10-03",
  "status": "approved",
  "tags": ["adr", "context-engineering"],
  "related": [
    "cursor-workspace/context-engineering/memory-bank/patterns/2025-10-03-project-gem-framework.md",
    "cursor-workspace/context-engineering/critical-always/documentation-governance.md"
  ],
  "externalLinks": [],
  "summary": "Approve a governed Project/Gem pattern to create context-scoped mini-projects with layered global context, validation, and zero-orphan guarantees.",
  "canonical": true
}
```

### Context
We need a reliable, governed way to operate focused mini-projects (akin to Custom GPTs, Claude Projects, or Gemini Gems) within `cursor-workspace`. The approach must leverage our context-engineering rules, frontmatter validation, cross-referencing, and the UYSP protocol to maintain integrity at scale.

### Decision
Adopt the Project/Gem Framework described in `cursor-workspace/context-engineering/memory-bank/patterns/2025-10-03-project-gem-framework.md` as the standard for all new scoped initiatives. Each Project/Gem will live under `cursor-workspace/projects/active/<project-name>/` with a governed `README`, `status.md`, and `docs/`, link to global context, and pass frontmatter plus graph validation.

### Consequences
- Consistent, reusable project scaffolds that enforce context discipline.
- Faster onboarding and setup (<2 minutes) via a scaffold script (to be added).
- Zero orphan documents and explicit lineage through `related` links.
- Clear separation of global vs. project scope; no duplication of context.

### Alternatives Considered
- Unstructured folders per initiative — rejected due to drift and orphan risk.
- Single monolithic context file per project — rejected as brittle and hard to validate.
- External tool-specific configs only — rejected; we need workspace-native governance and portability.




