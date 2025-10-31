---
type: documentation
status: active
created: 2025-10-16
updated: 2025-10-20 19:34
tags: [import, quick-guide, getting-started]
relations: [./README.md]
---

# Quick Import Guide

**How to import scattered documents and Claude artifacts into WorkspaceOS-1**

---

## 3-Step Process

### Step 1: Save Files (30 seconds per file)

**Drop files here:** `import-intake/raw/`

**Naming tip:** Add category prefix for better auto-categorization
```
[DEV] app-name.md          → Development project
[CONTENT] strategy.md      → Content strategy
[CLIENT] proposal.md       → Client work
[IDEA] early-concept.md    → Early idea
```

**No prefix?** AI will figure it out from content (just takes slightly longer)

---

### Step 2: Run Import (1 command)

```bash
./scripts/process-imports.sh
```

**AI will:**
- Read all files
- Categorize each one
- Add frontmatter
- Show you the decisions
- Ask for confirmation

---

### Step 3: Review & Confirm (2 minutes)

**AI shows:**
```
Processed 10 files:

Development Projects (3):
✅ [DEV] deal-tracker-app.md → projects/backlog/development/apps/
✅ [DEV] email-automation.md → projects/backlog/development/automations/
✅ [DEV] api-service.md → projects/backlog/development/services/

Content Work (4):
✅ [CONTENT] linkedin-strategy.md → knowledge/content-strategies/
✅ brand-voice-claude.md → knowledge/content-strategies/brand-voice-artifacts/
...

Confirm? (y/n)
```

**You:** Hit 'y' to accept or adjust specific items

---

## Where Things Go

**Development Projects:**
- Apps → `projects/backlog/development/apps/`
- Services → `projects/backlog/development/services/`
- Automations → `projects/backlog/development/automations/`
- Just ideas → `projects/ideas/development/`

**Content Work:**
- Strategies → `knowledge/content-strategies/`
- Brand artifacts → `knowledge/content-strategies/brand-voice-artifacts/`
- Campaigns → `projects/backlog/content/campaigns/`
- Platform strategies → `knowledge/content-strategies/platform-strategies/`

**Client Work:**
- Proposals → `projects/backlog/client-work/proposals/`
- Deliverables → `projects/backlog/client-work/deliverables/`
- Active client work → `projects/active/[client-name]/`

**Business/Process:**
- Processes → `projects/backlog/business/processes/`
- Strategies → `projects/backlog/business/strategies/`
- Methodologies → `knowledge/methodologies/`

**Early Ideas:**
- Any category → `projects/ideas/[category]/`

---

## Examples

### Example 1: App Idea from Claude

**You have:** Claude artifact about a deal tracking app

**Save as:** `import-intake/raw/[DEV] deal-tracker-app-spec.md`

**Run:** `./scripts/process-imports.sh`

**AI categorizes:**
```
File: [DEV] deal-tracker-app-spec.md
Type: Development project
Category: App
Destination: projects/backlog/development/apps/
Tags: [app, sales, crm, deal-tracking]
Relations: Found similar project: sales-ai-deal-strategist-mvp.md
```

**Result:** Organized, tagged, linked to related work

---

### Example 2: Content Strategy

**You have:** LinkedIn content strategy from Claude

**Save as:** `import-intake/raw/linkedin-engagement-strategy.md`

**Run:** `./scripts/process-imports.sh`

**AI categorizes:**
```
File: linkedin-engagement-strategy.md
Type: Content strategy
Category: Platform strategy
Destination: knowledge/content-strategies/platform-strategies/
Tags: [linkedin, engagement, social-media, strategy]
Relations: personal-context/communication/brand-voice.md
```

---

### Example 3: Mixed Batch

**You have:** 15 scattered documents

**Save all:** `import-intake/raw/` (any names, any order)

**Run:** `./scripts/process-imports.sh`

**AI shows:** Summary of all 15 categorizations for your review

**You:** Quick scan, confirm, done!

---

## Tips

**Good Filenames:**
- Descriptive: `deal-tracker-app-mvp-spec.md`
- With prefix: `[DEV] deal-tracker-app.md`
- With context: `linkedin-lead-gen-automation.md`

**Less Good:**
- Too vague: `app.md`, `idea.md`, `notes.md`
- No context: `project1.md`, `thing.md`

**AI can work with any filename, but descriptive ones help accuracy.**

---

## Ready to Import?

**Your workspace is ready! ✅**

1. Drop files in `import-intake/raw/`
2. Run `./scripts/process-imports.sh`
3. Review AI's categorization
4. Confirm

**Estimated time:** 3-5 minutes per batch of 10 files

---

**See full strategy:** PROJECT-IMPORT-STRATEGY.md

