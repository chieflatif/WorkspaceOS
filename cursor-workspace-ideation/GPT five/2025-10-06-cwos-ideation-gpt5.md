```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "CWOS Ideation - GPT-5 Track",
  "type": "doc",
  "project": "cursor-workspace-ideation",
  "owner": "GPT-5 Assistant",
  "created": "2025-10-06",
  "updated": "2025-10-06",
  "status": "draft",
  "tags": ["ideation", "architecture", "governance", "cwos"],
  "related": [
    "cursor-workspace/context-engineering/2025-10-06-cursor-workspace-os-charter.md",
    "cursor-workspace/context-engineering/memory-bank/active_context.md",
    "cursor-workspace/context-engineering/memory-bank/progress.md"
  ],
  "externalLinks": [],
  "summary": "Collaborative ideation space capturing GPT-5's proposals for the Cursor Workspace Operating System.",
  "canonical": true
}
```

### Scope & Rules (Read-Only Phase)
- Only ideation within this folder. No structural changes elsewhere.
- All edits must maintain valid frontmatter and at least one related link.
- Summarize decisions at the end of each session; no enforcement outside this sandbox.

### Problem Statement (Concise)
We need a document-first operating system to mix contexts on-the-fly (personal/business context, best practices, deep research, expert bibles) and output governed artifacts, later automatable via MCP+n8n, and exportable for other users.

### Principles (from user vision)
- Documents are the source of truth; chat is an interface that must create/modify governed docs.
- Dynamic context mixing: vertical content pillars × horizontal research areas, plus expert bibles.
- Exportable core: rules, structure, templates, validation, and onboarding interview.
- Airtable and other MCPs as integration surface; pinned node versions and single Set-node mapping for Airtable.

### Proposed Information Architecture (IA)
- Knowledge Matrix
  - Verticals: 12 sales stages, personal story
  - Horizontals: software-tools, prompt-engineering, social-selling & lead-magnets, AI-orchestration, brand voice & humor
  - Experts: LinkedIn, Email, Lead Magnets, Prompt Engineering, Research

### Read-Only Phase Deliverables (in this sandbox)
- Minimal charter alignment notes and glossary
- IA sketch and cross-reference policy
- Conversation→Document capture playbook outline
- Exportability checklist (templates, interview, deploy scripts later)

### Risks & Constraints
- Governance drift if we relax frontmatter/related requirements
- Over-scoping: keep sandbox focused on ideation only
- Cross-model merge: maintain neutral, exportable language

### Open Questions
1) Where to locate the Knowledge Matrix during build (top-level vs under `context-engineering/`)?
2) What are the minimum viable Expert Bible sections to start producing value?
3) How to version and pin n8n node versions across projects?

### Session Notes
- [2025-10-06] Initialized GPT-5 ideation track; seeded scope, IA, and constraints for read-only phase.


