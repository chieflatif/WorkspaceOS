```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Project/Gem Framework for Context-Scoped Mini-Projects",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-10-03",
  "updated": "2025-10-03",
  "status": "in_progress",
  "tags": ["patterns", "context-engineering", "projects", "gems", "custom-gpt"],
  "related": [
    "cursor-workspace/context-engineering/critical-always/documentation-governance.md",
    "cursor-workspace/context-engineering/memory-bank/decisions/2025-10-03-project-gem-framework-decision.md"
  ],
  "externalLinks": [],
  "summary": "Standard for creating focused, governed mini-projects (Projects/Gems) that layer global and local context for reliable, repeatable outcomes in Cursor.",
  "canonical": true
}
```

### Purpose
Establish a single, governed way to create and operate context-scoped mini-projects (Projects/Gems/Custom GPTs) inside this workspace, ensuring consistent context layering, filing, validation, and repeatability.

### Concept Overview
- A Project/Gem is a small, goal-oriented context pack with: scoped objectives, curated documents, and operational checklists.
- It layers on top of global context (brand, communication, MCP usage) without duplicating it.
- It produces validated, filed deliverables with zero-orphan guarantees.

### Context Layering Model
1. Global context (always-on)
   - `cursor-workspace/context/*` (about-latif, brand-voice, communication-style)
   - `cursor-workspace/context-engineering/master-context.md`
   - Critical policies under `context-engineering/critical-always/*`
2. Project/Gem context (scoped)
   - Lives under `cursor-workspace/projects/active/<project-name>/`
   - Includes a Project README, Status Log, and any project-specific docs
3. Task/Episode context (ephemeral but filed)
   - Daily status entries and execution notes go to the project’s `status.md` and related docs

Rule of composition (never duplication):
- Reference global docs; do not copy them. Mention as backticked paths in body and include in `related`.

### Directory & Naming Standard
- Root: `cursor-workspace/projects/active/<project-name>/`
  - `README.md` (project overview)
  - `status.md` (serial log using the status template)
  - `docs/` (scoped research, specs, assets references)
  - Optional: `automation/` (scripts, scaffolds)

Filenames: lowercase kebab-case; chronological where appropriate (`YYYY-MM-DD-title.md`).

### Required Documents per Project/Gem
1. Project README (`type: readme`) using `critical-always/templates/project-readme-template.md`
2. Status Log (`type: status`) using `critical-always/templates/status-update-template.md`
3. At least one scoped doc (`type: doc`) defining objectives, inputs, outputs
4. Decision record(s) (`type: decision`) for major choices

All documents: must pass frontmatter validation and maintain at least one `related` link.

### Operational Checklists
Creation (once per Project/Gem):
- ✅ Create `projects/active/<project-name>/` with `README.md`, `status.md`, `docs/`
- ✅ Fill frontmatter; set `project` to `<project-name>`; add `related` links to global policies
- ✅ Add a dated ADR for initial scope and success criteria
- ✅ Run `scripts/validate-frontmatter.sh` and `scripts/build-doc-graph.sh`

Daily Operation:
- ✅ Start with UYSP line from `memory-bank/active_context.md`
- ✅ Update the project `status.md` for every execution
- ✅ File outputs in `docs/` and link in `related`
- ✅ Rebuild doc graph; ensure zero orphans

Closure:
- ✅ Record final ADR with outcomes, metrics, lessons
- ✅ Change project docs to `status: archived` when complete

### Execution in Cursor (Context Discipline)
- Open the project’s `README.md` and `status.md` alongside global context docs.
- Keep search scoped to the project directory unless explicitly broadening.
- Always cite governed paths in body text as backticked paths (e.g., `cursor-workspace/context/brand-voice.md`).

### Automation (Scaffolding)
Introduce a script `scripts/scaffold-project.sh` to:
- Create directory tree
- Instantiate governed templates with filled frontmatter
- Auto-insert `related` links to global docs and this framework
- Run validation and graph rebuild

Example call:
```
bash scripts/scaffold-project.sh projects/active/email-sequence-optimizer "Email Sequence Optimizer"
```

### Governance Hooks
- On create/update: run `scripts/validate-frontmatter.sh` and `scripts/build-doc-graph.sh`.
- Block merges/commits that fail validation (local pre-commit optional).

### Metrics of Success
- Zero orphan docs; all docs validated
- Measurable outcomes recorded in project ADRs and status logs
- Reusability: new project setup in <2 minutes via scaffold

### References
- `cursor-workspace/context-engineering/critical-always/documentation-governance.md`
- `cursor-workspace/context-engineering/memory-bank/active_context.md`
- `cursor-workspace/context/brand-voice.md`




