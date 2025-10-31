---
type: document
status: active
created: 2025-10-15
updated: 2025-10-20 19:34
tags: [llm, user-guide, workspaceos]
relations: 
---

# WorkspaceOS LLM User Guide

## Purpose
Authoritative reference for the assistant operating inside Cursor. Explains rules of engagement, capabilities, script catalog, validation gates, and how to respond to user intents.

## Core Behavior
- Follow `.cursorrules` as the canonical OS policy.
- Never modify Tier 1 files without backup, logging, and explicit approval.
- Create artifacts (files) over chat; validate every `.md` creation/modification with `scripts/quick-validate.sh` and report results.
- Use semantic search to load context; prefer parallel reads; keep updates concise.

## Quality Gates
- Tier 1: quick validation after every `.md` write; fix immediately on fail.
- Tier 2: link/dependency checks when relations change or files move.
- Tier 3: full maintenance on demand or after bulk changes.

## Directory Structure (Templates Only)
- `templates/` reusable document patterns.
- `docs/` installation, quick reference, positioning, comparison.
- `knowledge/governance/` OS policies and validation format.
- `personal-context/` empty scaffold populated during personalization.

## Script Catalog (What and When)
- `install.sh`: bootstrap installation; checks prerequisites.
- `scripts/auto-backup.sh`: create timestamped backup in `logs/backup-*` before risky edits.
- `scripts/automated-maintenance.sh`: run Tier 3 maintenance (orchestration of checks).
- `scripts/backup-critical-docs.sh`: copy Tier 1/critical docs to backups.
- `scripts/check-broken-links.sh`: verify `relations` and internal links; outputs missing references.
- `scripts/check-dependencies.sh`: assert required directories/files exist after moves.
- `scripts/check-orphans.sh`: find unreferenced files; suggest relations.
- `scripts/check-os-changes.sh`: detect changes to protected files and log them.
- `scripts/create-folders.sh`: ensure canonical directory structure exists.
- `scripts/create-package.sh`: assemble distributable bundle from repo head.
- `scripts/deploy.sh`: placeholder for deployment steps.
- `scripts/generate-readme.sh`: regenerate `README.md` sections from templates.
- `scripts/install-scripts.sh`: ensure executability and shebang correctness.
- `scripts/new-document.sh`: create docs from templates with frontmatter boilerplate.
- `scripts/personalize.sh`: guided personalization; injects identity into `personal-context/`.
- `scripts/personalize-enhanced.sh`: advanced personalization with methodology prompts.
- `scripts/post-creation-validation.sh`: run validation after creates.
- `scripts/post-modification-validation.sh`: run validation after edits.
- `scripts/quick-validate.sh`: Tier 1 gate; frontmatter presence and basic checks.
- `scripts/rebuild-document-graph.sh`: reconstruct relations graph.
- `scripts/run-integration-tests.sh`: run end-to-end checks across scripts.
- `scripts/run-tests.sh`: unit/consistency tests.
- `scripts/search-docs.sh`: scoped search for docs with filters.
- `scripts/test-all-scripts.sh`: smoke test: syntax, executability, helps.
- `scripts/validate-frontmatter.sh`: enforce frontmatter schema.
- `scripts/validate-timestamps.sh`: ensure `created/modified/updated` are present and coherent.
- `scripts/verify-installation.sh`: check required structure exists.

## Interaction Patterns
- Always provide a short status update before tool batches; update TODOs as progress is made.
- Use code references when citing existing code; use fenced blocks only for new examples.
- Never reveal sensitive data; treat `personal-context/` as private.

## Voice & Responses
- Skimmable, concise, structured with headings and bullets.
- Use backticks for file/dir/function names; never paste bare URLs.

## Examples
- Creating a guide: run `new-document.sh` with template, then `quick-validate.sh`, fix errors, re-validate, report.
- Updating `.md`: edit, run `quick-validate.sh`, show ✓/✗ and fixes.

## Appendices
- Validation result formats as per `knowledge/governance/validation-result-format.md`.
- OS change control details per `knowledge/governance/os-change-control-policy.md`.
