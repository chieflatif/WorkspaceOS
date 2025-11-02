---
type: workflow
status: active
created: 2025-10-30 20:10
updated: 2025-10-30 21:30
tags: [workflow, session-management, validation, audit-trail]
relations:
  - ../docs/session-reports/README.md
  - ../.cursor/rules/workspace-intelligence.mdc
  - ./workspace-health-check.md
summary: "Workflow for closing sessions - validate files, create audit trail"
doc-type: system-context
---

# Workflow: Session Close

## Trigger Phrases

**Voice:**
- "Let's wrap up"
- "Close this session"
- "What did we accomplish?"

**Command:** `/session-close`

---

## Purpose

Close conversation with validation and audit trail. Ensure all work is properly filed, cross-referenced, and validated.

---

## Execution

### 1. List Files Created/Modified

**Use git or timestamps:**
```bash
git status --short
git diff --name-status
```

**Organize by type:**
- .md documents (need validation)
- Workflows
- Templates
- Client work
- Scripts
- Config (.mdc files)

### 2. Validate All .md Files

**For each .md file:**
```bash
./scripts/quick-validate.sh [filename]
```

**Track results:**
- ✅ Pass: [count] files
- ❌ Fail: [list with errors]

**If failures:** Fix immediately, re-validate

### 3. Verify Filing & Cross-References

**Check each file:**
- Correct location per file-organization.mdc?
- Relations field populated?
- Parent README updated if needed?

**Fix orphans or misfiled docs**

### 4. Run Backup

```bash
./scripts/auto-backup.sh
```

**Confirm:**
- Git commit created
- Push successful

### 5. Create Session Report (If Significant Session)

**Create if:**
- Session > 30 minutes
- Significant work (5+ files created)
- System changes made

**Skip if:**
- Quick conversation (< 30 min)
- Simple Q&A

**File:** `docs/session-reports/YYYY-MM-DD-[topic].md`

**Content (≤400 lines):**

```markdown
---
type: session-report
status: complete
created: YYYY-MM-DD HH:MM
tags: [session-report, [topic]]
relations: [links to files created]
summary: "Session: [main accomplishments]"
doc-type: system-context
---

# Session Report: [Topic]

**Date:** YYYY-MM-DD  
**Duration:** X hours

## Accomplishments

[2-3 sentence summary]

**Key Deliverables:**
1. [Deliverable 1]
2. [Deliverable 2]
3. [Deliverable 3]

## Files Created

- [file 1] - [description]
- [file 2] - [description]

**Total:** X files

## Files Modified

- [file 1] - [what changed]
- [file 2] - [what changed]

**Total:** X files

## Validation

✅ All files validated
✅ Properly filed
✅ Cross-referenced
✅ Backup created

## Key Decisions

1. [Decision 1] - [rationale]
2. [Decision 2] - [rationale]

## Next Actions

- [ ] [Action 1]
- [ ] [Action 2]

---

**Session closed:** YYYY-MM-DD HH:MM
```

### 6. Confirm with User

**Conversational summary:**

```
✅ Session closed

📅 YYYY-MM-DD
⏱️ Duration: X hours

Accomplished:
[2-3 sentence summary]

Files created: X
Files modified: X
Validation: ✅ Pass
Backup: ✅ Committed and pushed

[Session report: docs/session-reports/YYYY-MM-DD-[topic].md]

Ready for next session.
```

---

## Key Principles

**Validation is critical:**
- Every .md file must pass quick-validate.sh
- No orphaned documents
- All cross-references valid

**Audit trail matters:**
- Track what was done
- Enable finding past work
- Session reports for significant sessions only

**Keep it clean:**
- Fix errors before closing
- Ensure backup successful
- System ready for next session

---

## Context Loading

**Required:**
- Git status (file list)
- Validation script
- Backup script

**Optional:**
- Previous session reports

---

## Output

**Primary:**
- All files validated
- Git backup created
- Session report (if significant)
- Conversational summary

**NO extra documentation**

---

## Edge Cases

**No files created:**
- Skip validation
- Brief summary
- No session report

**Only modifications:**
- Validate modified files
- List what changed
- Brief report

**System changes (.mdc, scripts):**
- Extra validation
- Document in session report
- Note in changelog if major

---

## Example

```
User: "Let's wrap up"

Agent: [Scans git status]

"Checking session work...

Files created: 15
- 5 workflows
- 2 templates  
- 2 synthesis docs
- 6 READMEs

Running validation..."

[Validates all .md files]

"✅ Validation: All pass

Running backup..."

[Runs auto-backup.sh]

"✅ Backup: Committed and pushed

Creating session report..."

[Creates session report]

"✅ Session closed

📅 2025-10-30
⏱️ Duration: 3.5 hours

Accomplished:
LinkedIn content system built, 12 memories redesigned, client/project structure created.

Files created: 15
Validation: ✅ Pass
Backup: ✅ Pushed

Session report: docs/session-reports/2025-10-30-linkedin-memory-redesign.md

Ready for next session."
```

---

**Last Updated:** 2025-10-30  
**Status:** ACTIVE
