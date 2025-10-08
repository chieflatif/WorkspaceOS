```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "CWOS Phase 1 — Requirements, Design, Implementation (GPT‑5 Synthesis)",
  "type": "doc",
  "project": "cursor-workspace-ideation",
  "owner": "GPT-5 Assistant",
  "created": "2025-10-08",
  "updated": "2025-10-08",
  "status": "draft",
  "tags": ["cwos","phase-1","requirements","design","implementation","context-engineering"],
  "related": [
    "cursor-workspace-ideation/GPT five/2025-10-06-cwos-ideation-gpt5.md",
    "cursor-workspace/context-engineering/memory-bank/active_context.md",
    "cursor-workspace/context-engineering/memory-bank/progress.md",
    "cursor-workspace/context-engineering/2025-10-06-cursor-workspace-os-charter.md",
    "cursor-workspace/context-engineering/critical-always/documentation-governance.md",
    "cursor-workspace/context-engineering/critical-always/agent-protocols.md",
    "cursor-workspace/transcripts/OWS-inbox/cursor_building_a_dynamic_cursor_worksp.md",
    "cursor-workspace/transcripts/OWS-inbox/cursor_building_a_dynamic_cursor_worksp2.md",
    "cursor-workspace/transcripts/OWS-inbox/cursor_building_a_dynamic_cursor_worksp3.md",
    "cursor-workspace/transcripts/OWS-inbox/cursor_organizing_documentation_and_pro.md"
  ],
  "externalLinks": [],
  "summary": "Unified Phase 1 spec for the Cursor Workspace OS: requirements, architecture, and implementation plan centered on hybrid conversation capture, hybrid context selection, and governed artifacts.",
  "canonical": true
}
```

### Executive summary
Documents are the brain; chat is the interface. Phase 1 locks governance, a hybrid conversation→document pipeline, and a hybrid context selection workflow so you can combine persistent, functional, and task contexts to produce governed artifacts on demand—fast, searchable, and export‑ready.

### Scope and constraints
- IDE: Start in Cursor; write rules IDE‑agnostically (portable later). “IDE profile: Cursor” notes where needed.
- Single workspace: Keep work/personal/clients here. Use external build workspaces only for large dev builds; link via a project portal doc.
- MVP excludes: roles/permissions, advanced semantic search, non‑text media handling, multi‑IDE parity beyond wording.
- Interactive agent behavior: ask 1–3 clarifying questions on uncertainty/high‑impact tasks; show a short plan; prefer tools; report unavailability and propose options before proceeding.

## 1) Requirements
- Hybrid conversation capture
  - Manual: you decide when to “file it.”
  - Assistant‑suggest: propose captures at safe checkpoints (time/keyword/task boundaries), never auto‑file.
- Hybrid context selection
  - Manual: you can explicitly name contexts (paths).
  - Assistant‑suggest: proposes ≤5 relevant contexts based on task + dependency matrix; you approve.
- Governed artifacts only
  - All significant outputs are documents with valid frontmatter and ≥1 `related` link.
- Centralized transcript intake
  - Raw exports centralized; each gets a summary linking into the graph (keep raw centralized, don’t duplicate).
- Exportability foundation
  - Rules, structure, templates, and onboarding stay generic; personalization later.

## 2) Context model and matrix
- Persistent anchors: brand voice, comms preferences, personal/business canonicals.
- Functional knowledge: best‑practice libraries and expert bibles (LinkedIn, email, lead magnets, prompt‑eng, research).
- Task‑based: target, objective, subject, constraints for the current task.
- Matrix = Verticals (12 stages + personal story) × Horizontals (software/tools, prompt‑eng, social selling/lead magnets, AI orchestration, brand voice/humor) × Experts (LinkedIn, Email, Lead‑Magnets, Prompt‑Eng, Research).

## 3) Conversation→document pipeline (hybrid)
- Triggers (assistant suggests; you approve)
  - End of a scoped task (“draft complete”, “plan ready”)
  - 10+ minutes or ~30 turns since last capture
  - Keywords: “finalize”, “ship”, “ready to file”, “artifact”
  - High‑impact changes: requirements, design, decisions
- Create vs update
  - Create: new asset (strategy, plan, spec, email/post)
  - Update: improving canonicals (brand voice, best practices, client overviews)
  - If unclear, assistant proposes [create new] vs [append to X] with pros/cons
- Template selection
  - Strategy/Plan/Spec → `type: doc`, `status: in_progress`, tag `artifact` when final
  - Decision → `type: decision`, `status: approved`
  - Notes/Logs → `type: log`, later `archived`
- Approval surface (assistant shows; you OK)
  - Title, path, frontmatter, `related`, 4–6 bullet summary
- Partial vs full
  - Partial: bullets + TODOs + link to transcript
  - Full: artifact body + references + `related`

## 4) Context selection (hybrid)
- Invocation
  - Manual: “Use: `cursor-workspace/context/brand-voice.md`, `best-practices/email-excellence.md`”
  - Intent: “Task: LinkedIn post on context engineering; use relevant LinkedIn + prompt‑eng + brand voice (+ anything else you deem relevant).”
- Assistant proposal (≤5 items)
  - Rationale for each; you add/remove; then proceed.
- Priority when overlapping
  1) Governance (`critical-always/*`)
  2) Task best practices (LinkedIn/Email/etc.)
  3) Personal brand voice/preferences
  4) Subject research excerpts/snippets (summarized)
  5) General references
- Token budgeting
  - Use excerpts/summaries from long docs; assistant estimates token use and asks before loading.
- Conflict handling
  - Preference chain above; assistant flags conflicts and asks for a ruling before high‑impact outputs.
- Output contract
  - Assistant prints “Contexts in use:” with paths + 1‑line rationale before major outputs.

## 5) Information architecture and governance
- Placement
  - Ideation artifacts: `cursor-workspace-ideation/GPT five/`
  - Rules/protocols/schemas: `cursor-workspace/context-engineering/critical-always/`
  - Anchors/Canonicals: `cursor-workspace/context/*` and `.../knowledge-base/*`
  - Transcripts: `cursor-workspace/transcripts/` (raw in inbox; summaries in processed)
- Frontmatter and linking
  - Required schema; `updated` on each edit; ≥1 `related` (prefer inbound/outbound pairs)
  - Date‑prefixed filenames when chronological; lowercase kebab‑case
- Document “weight” without schema changes
  - Use `type`, `status`, `canonical` + tags: `artifact` (final), `archive` (low weight)

## 6) IDE profile: Cursor (notes)
- MCP servers available: prefer tools; if missing/unavailable → explicitly report and propose options.
- Transcript intake: centralized `transcripts/`; use summary template; keep raw centralized.
- Non‑text formats: deprioritized for Phase 1; consider integrations later.

## 7) Version control & backup (usable now)
- Natural‑language triggers
  - “Backup now” → commit all changes; push
  - “Snapshot before restructure” → tag `snapshot-YYYYMMDD-HHMM`
- Schedule
  - Nightly at 02:00 local: commit+push if changes >0 (“Nightly backup”)
- Branching (minimal)
  - `main` for governed docs; `ideation/*` for model tracks (squash‑merge when finalized)
- Commit message template
  - “{scope}: {short summary} — files:{N} orphans:{0/num} validation:{PASS/FAIL}”

## 8) Search & discovery (Phase 1)
- Rely on strict `related` links + graph integrity; assistant proposes candidate contexts from the matrix and asks you to confirm.
- Defer semantic search/index implementation to later.

## 9) Implementation plan — Phase 1 (4 weeks)
- Week 1: Anchors & policies
  - Expand/verify personal/business canonicals (brand voice, comms prefs, methodology)
  - Adopt hybrid Conversation Capture and Context Selection rules
  - Add “backup now” cadence and nightly schedule
- Week 2: Matrix scaffolding
  - Ensure stubs for 12 stages and horizontals (or outline ToC); add initial cross‑links
  - Define 10–15 intersections and link exemplars
- Week 3: Best practices + first expert ToC
  - Normalize best practices (email, LinkedIn, meeting follow‑up)
  - Draft LinkedIn Expert Bible ToC; pick top 5 sections to populate next phase
- Week 4: Pilot & playbook
  - Write brief playbook page (checkpoints, template choice, approval UI)
  - Pilot from one transcript → summary → governed artifact(s); validate graph; record in `progress.md`

## 10) Daily operating checklist
- ✅ Declare task + desired contexts (or ask assistant for proposals)
- ✅ Approve “Contexts in use:” list
- ✅ Produce artifact; when done, say “file it”
- ✅ Approve capture (title/path/frontmatter/related)
- ✅ “Backup now” or rely on nightly backup

## 11) Acceptance criteria (Phase 1)
- 100% frontmatter compliance on touched docs; validator passes
- 0 orphans after graph build
- One end‑to‑end pilot from transcript to governed artifact(s)
- Daily checklist in use; assistant follows interactive behaviors

## 12) Risks & mitigations
- Drift/fragmentation → strict linking + approval flow; nightly backups
- Token overload → excerpts/summaries; pre‑flight token check
- Over‑scope → only one expert ToC in Phase 1; depth later

## 13) References
- `cursor-workspace-ideation/GPT five/2025-10-06-cwos-ideation-gpt5.md`
- `cursor-workspace/transcripts/OWS-inbox/cursor_building_a_dynamic_cursor_worksp.md`
- `cursor-workspace/transcripts/OWS-inbox/cursor_building_a_dynamic_cursor_worksp2.md`
- `cursor-workspace/transcripts/OWS-inbox/cursor_building_a_dynamic_cursor_worksp3.md`
- `cursor-workspace/transcripts/OWS-inbox/cursor_organizing_documentation_and_pro.md`
- `cursor-workspace/context-engineering/2025-10-06-cursor-workspace-os-charter.md`
- `cursor-workspace/context-engineering/critical-always/documentation-governance.md`
- `cursor-workspace/context-engineering/critical-always/agent-protocols.md`

