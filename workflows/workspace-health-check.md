---
type: workflow
status: active
created: 2025-10-30 20:15
updated: 2025-10-30 20:15
tags: [workflow, system-health, validation, maintenance, knowledge-graph]
relations:
  - ../scripts/automated-maintenance.sh
  - ../.cursor/rules/workspace-intelligence.mdc
  - ../.cursor/rules/file-operations.mdc
  - ./session-close.md
summary: "Workflow for comprehensive workspace health check: validate files, check orphans, verify knowledge graph, system diagnostics"
---

# Workflow: Workspace Health Check

## Trigger Phrases

**Voice-driven natural language:**
- "Run health check"
- "Check system health"
- "Validate workspace"
- "How's the system looking?"
- "Any issues with filing?"

**Command (backup):**
- `/health-check`

## Purpose

Comprehensive workspace health validation to ensure system is organized, files are properly validated, knowledge graph is maintained, and no critical issues exist. Run at end of day or when system feels disorganized.

## Execution Steps

### Step 1: Determine Health Check Scope

**Ask:** "What scope for health check?"

**Options:**
1. **Quick check** (< 2 min) - Today's files only
2. **Standard check** (5-10 min) - This week's files
3. **Full check** (15-30 min) - All workspace files
4. **Custom** - Specific folder or file type

**Default:** Standard check (this week)

---

### Step 2: Run Automated Maintenance Script

**Execute:**
```bash
./scripts/automated-maintenance.sh
```

**This script checks:**
- File validation (frontmatter, timestamps)
- Orphan detection (files with no relations)
- Broken links (dead cross-references)
- README completeness (folders with files but no README)
- Duplicate files (same name in multiple locations)

**Capture output:**
- Critical issues (must fix)
- Warnings (should fix)
- Info (nice to fix)

---

### Step 3: Validate Recent .md Files

**Scan for .md files in scope:**

**Quick:** Today's files
```bash
find . -name "*.md" -type f -mtime -1
```

**Standard:** This week's files
```bash
find . -name "*.md" -type f -mtime -7
```

**Full:** All .md files
```bash
find . -name "*.md" -type f
```

**Run validation on each:**
```bash
./scripts/quick-validate.sh [file]
```

**Track results:**
- ✅ Pass: [count] files
- ❌ Fail: [count] files - [list with errors]

---

### Step 4: Check for Orphaned Documents

**Orphan definition:**
- File with NO incoming links (no other file references it)
- File with empty or missing `relations` field
- README in folder with no parent reference

**Critical folders to check:**
- `clients/` - Every client should have CLIENT-RECORD.md
- `projects/active/` - Every project should have README and STATUS
- `knowledge-new/` - All content should be cross-referenced
- `workflows/` - All workflows should be referenced by .mdc or other workflows

**Scan:**
```bash
./scripts/check-orphans.sh
```

**Report:**
```
Orphaned documents found:
- clients/b2b/[client]/analysis-file.md (NO relations field)
- projects/active/[project]/old-doc.md (NO incoming links)
- knowledge-new/research-file.md (NOT in any README)

Total orphans: [count]
```

**For each orphan:**
- Determine if should be connected (YES) or archived (NO)
- If connect: Add to appropriate README, add relations field
- If archive: Move to `.archive/` or delete

---

### Step 5: Verify Knowledge Graph Integrity

**Check critical graph connections:**

**Client work:**
- Every client has CLIENT-RECORD.md? ✅/❌
- Every CLIENT-RECORD.md has relations to transcripts/deliverables? ✅/❌
- Every client folder has README? ✅/❌

**Projects:**
- Every active project has README? ✅/❌
- Every active project has STATUS.md or equivalent? ✅/❌
- Projects cross-reference to master task list? ✅/❌

**Content:**
- LinkedIn IDEAS/ files cross-reference to CONTENT-CALENDAR.md? ✅/❌
- RESEARCH/ files have SYNTHESIS.md? ✅/❌
- SCHEDULED/ posts link to original idea files? ✅/❌

**Workflows:**
- All workflows referenced by .mdc files or other workflows? ✅/❌
- Workflows cross-reference to templates used? ✅/❌

**Report issues:**
```
Knowledge graph issues:
- Missing: clients/b2b/[client]/CLIENT-RECORD.md
- Broken link: workflows/old-workflow.md → deleted file
- Orphaned: knowledge-new/research-file.md (no README entry)
```

---

### Step 6: Check File Organization Consistency

**Verify files are in correct locations per file-organization.mdc:**

**Common misfiles to check:**
- User docs (≤400 lines) in system folders (should be in assets/, deliverables/)
- System docs in user folders
- Client deliverables NOT in DELIVERABLES-SENT/
- LinkedIn posts NOT in IDEAS/, SCHEDULED/, or POSTED/
- Transcripts NOT in CALL-TRANSCRIPTS/
- Session reports NOT in docs/session-reports/

**Scan critical folders:**
```
Checking: clients/*/
Checking: knowledge-new/content-strategy/
Checking: projects/active/*/
Checking: docs/
Checking: assets/
```

**Report misfiles:**
```
Potential misfiled documents:
- clients/[client]/random-analysis.md (should be in WORKING-DOCUMENTS/)
- knowledge-new/user-guide.md (should be in docs/ or assets/)
```

---

### Step 7: Validate Frontmatter Consistency

**Check for common frontmatter issues:**

**Missing fields:**
- Files without `type`
- Files without `status`
- Files without `created` or `updated`
- Files without `tags`
- Files without `relations` (critical)
- Files without `summary`

**Incorrect formats:**
- Timestamps not in YYYY-MM-DD HH:MM format
- Status values not in allowed list
- Type values not in allowed list

**Inconsistent values:**
- Same file type using different tag names
- Status not matching actual state (e.g., status: draft but content looks complete)

**Report:**
```
Frontmatter issues:
- 5 files missing 'relations' field
- 3 files with incorrect timestamp format
- 2 files with invalid 'type' value
```

---

### Step 8: Check Git Status

**Run:**
```bash
git status
```

**Check for:**
- Uncommitted changes (should be minimal after session close)
- Untracked files (new files not added to git)
- Branch status (ahead/behind remote)

**If uncommitted changes:**
- List what's uncommitted
- Suggest running auto-backup.sh
- Or: Auto-run backup if user approves

---

### Step 9: Storage & Performance Check

**Check workspace size:**
```bash
du -sh .
du -sh .git/
```

**Large folders to watch:**
- `.git/` (if > 500 MB, consider cleanup)
- `clients/` (if > 1 GB, check for large files)
- `projects/` (if > 1 GB, archive completed projects)

**File counts:**
```bash
find . -type f -name "*.md" | wc -l   # Total .md files
find . -type f -name "*.sh" | wc -l   # Scripts
find . -type d -name "README.md" | wc -l  # READMEs
```

**Report:**
```
Workspace size: 145 MB
Total .md files: 1,127
Scripts: 63
READMEs: 533
```

---

### Step 10: Generate Health Report

**Health score calculation:**
- Start: 100 points
- -10 per critical issue
- -5 per warning
- -1 per info issue

**Report format (conversational, NOT a document):**

```
🏥 Workspace Health Check

📅 Date: YYYY-MM-DD HH:MM
🔍 Scope: [Quick / Standard / Full]

---

Overall Health: [95/100] ✅ Excellent / ⚠️ Needs Attention / ❌ Critical Issues

---

✅ VALIDATION
- .md files checked: [count]
- Passed: [count]
- Failed: [count - if any, list errors]

✅ KNOWLEDGE GRAPH
- Orphaned documents: [count]
- Broken links: [count]
- Missing relations: [count]

✅ FILE ORGANIZATION
- Properly filed: ✅
- Misfiles detected: [count - if any, list]

✅ FRONTMATTER
- Complete: [count] files
- Issues: [count - if any, list]

✅ GIT STATUS
- Uncommitted changes: [count]
- Untracked files: [count]
- Backup status: ✅ Current / ⚠️ Needs backup

✅ STORAGE
- Workspace size: [size]
- Total .md files: [count]

---

🔴 CRITICAL ISSUES (must fix):
[List critical issues if any]

🟡 WARNINGS (should fix):
[List warnings if any]

🔵 INFO (nice to fix):
[List info items if any]

---

💡 RECOMMENDATIONS:
[Suggest fixes for top 3 issues]

✅ System is [healthy / needs attention / has critical issues]
```

---

## Context Loading

**Required:**
- Automated maintenance script
- Validation script
- File organization rules (file-organization.mdc)
- Knowledge graph rules (workspace-intelligence.mdc)

**Optional:**
- Previous health check results (for trends)
- Session reports (recent activity context)

---

## Output

**Primary:**
- Health report (conversational, in chat)
- List of issues with priorities
- Recommendations for fixes

**NO document created (unless user requests):**
- Health check is conversational summary
- If user wants doc: "Create health report doc" → then create

---

## Success Criteria

- ✅ All recent files validated
- ✅ Orphans identified and reported
- ✅ Knowledge graph integrity checked
- ✅ File organization verified
- ✅ Frontmatter consistent
- ✅ Git status checked
- ✅ User knows system health status
- ✅ Clear action items for fixes (if issues found)

---

## Auto-Fix vs. Manual Fix

**Auto-fix (if user approves):**
- Add missing frontmatter fields (with defaults)
- Fix timestamp formats
- Run auto-backup.sh (commit uncommitted changes)
- Add empty relations fields (user can populate later)

**Manual fix (require user decision):**
- File location changes (misfiles)
- Orphan document decisions (connect vs. archive)
- Broken link resolution (which file is correct?)
- Git conflict resolution

---

## Integration with Other Workflows

**Flows from:**
- Session close (optional deeper check after session)
- User request (ad-hoc health check)
- Scheduled (daily/weekly check - future automation)

**Flows into:**
- File organization fixes (refile documents)
- Validation fixes (correct frontmatter)
- Knowledge graph updates (fix orphans, add relations)
- Git backup (if uncommitted changes)

---

## Example Execution

```
User (voice): "Run health check"

Agent: "What scope? Quick (today), Standard (this week), or Full (all files)?"

User: "Standard"

Agent: "Running health check on this week's files...

[Runs automated-maintenance.sh]
[Scans .md files from last 7 days]
[Validates each file]
[Checks for orphans]
[Verifies knowledge graph]
[Checks git status]

🏥 Workspace Health Check

📅 Date: 2025-10-30 20:30
🔍 Scope: Standard (this week)

---

Overall Health: 92/100 ✅ Excellent

---

✅ VALIDATION
- .md files checked: 27
- Passed: 25
- Failed: 2
  - commands.mdc (missing frontmatter - .mdc files don't need it, false positive)
  - test-file.md (missing 'relations' field)

✅ KNOWLEDGE GRAPH
- Orphaned documents: 3
  - projects/active/old-research.md
  - knowledge-new/random-note.md
  - clients/b2b/temp-analysis.md
- Broken links: 0
- Missing relations: 3 (same as orphans)

✅ FILE ORGANIZATION
- Properly filed: ✅
- Misfiles detected: 0

✅ FRONTMATTER
- Complete: 25 files
- Issues: 2 (missing relations)

✅ GIT STATUS
- Uncommitted changes: 15 files
- Untracked files: 0
- Backup status: ⚠️ Needs backup

✅ STORAGE
- Workspace size: 147 MB
- Total .md files: 1,142 (+15 this week)

---

🔴 CRITICAL ISSUES: None

🟡 WARNINGS:
1. 3 orphaned documents (missing relations field)
2. 15 uncommitted changes (needs backup)

🔵 INFO:
1. commands.mdc flagged for frontmatter (false positive - .mdc files exempt)

---

💡 RECOMMENDATIONS:
1. Fix 3 orphaned documents: Add relations fields and link to parent READMEs
2. Run backup: ./scripts/auto-backup.sh to commit changes
3. Review orphans: Decide if should be connected or archived

✅ System is healthy with minor issues

Want me to auto-fix the orphans (add empty relations fields) and run backup?"

User: "Yes, go ahead"

Agent: [Fixes orphans, runs backup]

"✅ Fixed:
- Added relations fields to 3 orphaned files
- Backup completed (committed 15 files, pushed to remote)

System health: 100/100 ✅ Excellent

All issues resolved."
```

---

**Last Updated:** 2025-10-30  
**Status:** ACTIVE  
**Tested:** Not yet tested in production  
**Estimated Execution Time:** 
- Quick: 2-3 minutes
- Standard: 5-10 minutes  
- Full: 15-30 minutes







