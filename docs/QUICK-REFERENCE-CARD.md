---
type: quick-reference
status: active
created: 2025-10-31 01:20
updated: 2025-10-31 01:20
tags: [quick-reference, workflows, commands, printable]
relations:
  - ../scripts/README.md
  - ./system-guide.md
summary: "One-page printable quick reference - main workflows and essential commands"
---

# WorkspaceOS Quick Reference Card

**Print this page for easy reference** • Last Updated: 2025-10-31

---

## DAILY WORKFLOWS

### 📝 After Creating/Editing Any .md File
```bash
./scripts/quick-validate.sh path/to/file.md
```
✓ Validates frontmatter, filing location, naming

### 🔚 At End of Every Conversation
```bash
./scripts/session-close.sh
```
Creates complete audit trail:
• Document compliance check
• Agent behavior audit  
• Conversation archive (appends to existing)
• OS changes log
• Git backup

### 🏥 Daily Health Check
```bash
./scripts/automated-maintenance.sh
```
Runs 14 checks:
• Orphan documents • Broken links • Frontmatter
• Misfiling detection • Knowledge graph • Recently changed docs

---

## ESSENTIAL COMMANDS

### Validation
```bash
./scripts/quick-validate.sh <file>              # Validate single file
./scripts/check-orphans.sh                      # Find orphaned docs
./scripts/check-broken-links.sh                 # Find broken relations
```

### Backup & Protection
```bash
./scripts/auto-backup.sh                        # Git backup now
./scripts/safe-document-edit.sh <file>          # Archive before editing
```

### Health Monitoring
```bash
./scripts/automated-maintenance.sh              # Full health check
./scripts/check-synthesis-health.sh             # Synthesis staleness
```

---

## KNOWLEDGE WORKFLOWS

### Import Research
```bash
# 1. Drop files in knowledge-intake/raw/
# 2. Run classification:
./scripts/ingest-knowledge.sh
```

### Archive Transcripts
```bash
./scripts/archive-processed-transcript.sh "<filename>"
```

---

## PRODUCT RELEASE WORKFLOW

### When Ready for New Release
```bash
# 1. Prepare clean export
./scripts/prepare-release.sh 2.3.0

# 2. Create distribution package
./scripts/create-package.sh 2.3.0

# Output:
# → dist/WorkspaceOS-v2.3.0.tar.gz (ready for GitHub)
```

---

## FILE ORGANIZATION RULES

**Q1: Standalone reference docs?** → `/knowledge/best-practices/`  
**Q2: Client-facing deliverable?** → `/assets/`  
**Q3: Part of project work?** → `/projects/active/[project]/`  
**Q4: Project planning?** → `/projects/active/[project]/`

**All .md files need:**
- `type:` [value]
- `status:` [value]
- `created:` YYYY-MM-DD HH:MM
- `updated:` YYYY-MM-DD HH:MM
- `tags:` [at least one]
- `relations:` [at least one link]

**Naming:** kebab-case (lowercase-with-hyphens.md)

---

## QUICK TROUBLESHOOTING

**Problem:** Don't know where to file a document  
**Solution:** `./scripts/route-file.sh` (interactive decision tree)

**Problem:** Document validation failed  
**Solution:** Check error message, add missing frontmatter fields

**Problem:** Need to edit protected file (.mdc, core scripts)  
**Solution:** `./scripts/request-protected-edit.sh <file> "<reason>"`

**Problem:** Conversation getting long, need to wrap up  
**Solution:** `./scripts/session-close.sh`

---

## SESSION CLOSE CHECKLIST

When wrapping up a conversation:

- [ ] Run `./scripts/session-close.sh`
- [ ] Review compliance report (if issues found)
- [ ] Check conversation archive created/updated
- [ ] Verify git backup completed
- [ ] Review OS changes log (if system files modified)

---

## MOST COMMON TASKS

| Task | Command |
|------|---------|
| Validate file | `./scripts/quick-validate.sh <file>` |
| End session | `./scripts/session-close.sh` |
| Health check | `./scripts/automated-maintenance.sh` |
| Git backup | `./scripts/auto-backup.sh` |
| Find orphans | `./scripts/check-orphans.sh` |

---

## REMEMBER

**✓ Validate** after every file operation  
**✓ Session close** at end of conversations  
**✓ Health check** daily or when needed  
**✓ Follow filing rules** (file-organization.mdc)  
**✓ Complete frontmatter** on all .md files

---

**WorkspaceOS v2.3.0** • For complete docs: `/docs/system-guide.md` • Scripts: `/scripts/README.md`

