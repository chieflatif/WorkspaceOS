---
type: reference
status: active
created: 2025-10-30 22:00
updated: 2025-10-31 01:00
tags: [scripts, reference, quick-guide, essential]
relations:
  - ../docs/SCRIPT-AUDIT-INVENTORY.md
  - ../docs/SCRIPT-EVALUATION-DECISIONS.md
  - ../docs/SCRIPT-AUDIT-PROGRESS-SUMMARY.md
  - ../.cursor/rules/file-operations.mdc
summary: "Complete reference for 35 essential scripts - validation, session workflow, deployment, knowledge flow"
doc-type: system-context
---

# WorkspaceOS Scripts - Complete Reference

**Total Scripts:** 35 essential (down from 67)  
**Archived:** 32 scripts (redundant/obsolete)  
**Last Audit:** 2025-10-31

---

## QUICK START

**Most Used:**
```bash
./scripts/quick-validate.sh <file>     # After creating/editing any .md file
./scripts/session-close.sh             # At end of conversation
./scripts/automated-maintenance.sh     # Daily health check
```

---

## 🔴 CORE SYSTEM (7 scripts)

### 1. quick-validate.sh ⭐
**Purpose:** Validate frontmatter, filing, naming  
**Usage:** `./scripts/quick-validate.sh path/to/file.md`  
**When:** After creating/editing ANY .md file  
**Time:** <2 seconds  
**Referenced by:** All workflows, SOP§3.1

### 2. auto-backup.sh
**Purpose:** Git commit + push with health check  
**Usage:** `./scripts/auto-backup.sh`  
**When:** Session close, after major changes  
**Time:** ~10-30 seconds  
**Referenced by:** session-close.sh, os-protection.mdc

### 3. automated-maintenance.sh ⭐ ENHANCED
**Purpose:** Comprehensive health check (14 checks total)  
**Usage:** `./scripts/automated-maintenance.sh`  
**When:** Daily or on-demand  
**Time:** ~30-60 seconds  
**Output:** logs/maintenance-report-YYYY-MM-DD.md  
**NEW FEATURES (2025-10-31):**
- CHECK 11: Recently changed documents (24hrs) with misfiling detection
- CHECK 12: Enhanced frontmatter validation (5 required fields)
- CHECK 13: Knowledge graph integrity (relations validation)
- CHECK 14: Workspace intelligence summary

### 4. check-orphans.sh
**Purpose:** Find documents with no cross-references  
**Usage:** `./scripts/check-orphans.sh`  
**When:** Health checks, graph validation  
**Status:** ✅ Working

### 5. check-broken-links.sh
**Purpose:** Find broken relations in frontmatter  
**Usage:** `./scripts/check-broken-links.sh`  
**When:** Health checks, after reorganization  
**Status:** ✅ Working

### 6. rebuild-document-graph.sh
**Purpose:** Build relationship graph JSON  
**Usage:** `./scripts/rebuild-document-graph.sh [directory] [output.json]`  
**When:** Knowledge graph analysis  
**Output:** document-graph.json

### 7. safe-document-edit.sh
**Purpose:** Archive version before editing  
**Usage:** `./scripts/safe-document-edit.sh path/to/file.md`  
**When:** Before editing important documents  
**Referenced by:** os-protection.mdc

---

## 📝 SESSION WORKFLOW (5 scripts) - NEW

### 8. session-close.sh ⭐ NEW (2025-10-31)
**Purpose:** Master session wrap-up orchestrator  
**Usage:** `./scripts/session-close.sh`  
**When:** At end of every conversation  
**What it runs:**
1. session-health-check.sh (document compliance)
2. analyze-session-compliance.sh (agent behavior)
3. process-cursor-conversations.sh (conversation archive)
4. check-os-changes.sh (OS change audit)
5. auto-backup.sh (git backup)

**Complete audit trail for conversation**

### 9. session-health-check.sh - UPDATED
**Purpose:** Validate documents from THIS session  
**Usage:** Called by session-close.sh  
**Checks:**
- Frontmatter completeness (5 required fields)
- Filing location (per file-organization.mdc)
- Knowledge graph relations
- Naming conventions

### 10. analyze-session-compliance.sh - UPDATED
**Purpose:** Agent behavior compliance audit  
**Usage:** Called by session-close.sh  
**Creates:** Compliance report template for manual review  
**Checks:** User Rules, filing compliance, document standards

### 11. process-cursor-conversations.sh - UPDATED
**Purpose:** Create/append conversation audit trail  
**Usage:** Called by session-close.sh  
**Behavior:**
- If conversation exists → APPENDS new session
- If new → CREATES conversation file
- Never lose conversation history

### 12. check-os-changes.sh - UPDATED
**Purpose:** Track changes to protected system files  
**Usage:** Called by session-close.sh  
**Monitors:** .mdc files, scripts, governance docs  
**Output:** logs/os-changes-audit.log (auto-append)

---

## 📦 DEPLOYMENT & RELEASE (5 scripts)

### 13. prepare-release.sh - UPDATED
**Purpose:** Prepare clean export for GitHub release  
**Usage:** `./scripts/prepare-release.sh 2.3.0`  
**What it does:**
1. Runs pre-export validation
2. Creates clean export in /tmp/WorkspaceOS-v{VERSION}-EXPORT
3. Copies ONLY production files (excludes /projects/, /personal-context/)
4. Validates export structure
5. Tests installation
6. Generates export checklist

**Critical for product releases**

### 14. create-package.sh - UPDATED
**Purpose:** Package export into .tar.gz for distribution  
**Usage:** `./scripts/create-package.sh 2.3.0`  
**What it does:**
- Validates export structure
- Creates .tar.gz archive
- Saves to dist/
- Creates unpacked version

**Use after prepare-release.sh**

### 15. validate-export-structure.sh - NEW (2025-10-31)
**Purpose:** Validate export before GitHub deployment  
**Usage:** `./scripts/validate-export-structure.sh`  
**Checks:**
- Root file count (7-8 files)
- All required directories present
- Script count (22+ scripts)
- .cursor structure (12 .mdc files)
- Documentation complete
- install.sh executable

**Prevents "v2.1.0 disaster" style errors**

### 16. deploy.sh - UPDATED
**Purpose:** Deploy WorkspaceOS to user workspace  
**Usage:** `./scripts/deploy.sh`  
**For:** Users who download WorkspaceOS  
**What it does:**
- Verifies package structure
- Runs install.sh
- Verifies system health

### 17. install-workspaceos.sh - UPDATED
**Purpose:** Installation script for new users  
**Usage:** Included in public package  
**What it does:**
- Installs .cursor/rules/
- Guides Memory setup
- Guides User Rules setup
- Verifies installation

### 18. verify-installation.sh - UPDATED
**Purpose:** Verify WorkspaceOS installation complete  
**Usage:** `./scripts/verify-installation.sh`  
**Checks:**
- Required folders exist
- Essential scripts executable
- .cursor structure complete
- Documentation present

---

## 📚 KNOWLEDGE FLOW (3 scripts)

### 19. ingest-knowledge.sh
**Purpose:** Auto-classify research by keywords  
**Usage:** `./scripts/ingest-knowledge.sh`  
**Workflow:**
- Scans knowledge-intake/raw/
- Classifies by keywords
- Files to knowledge-new/[pillar]/

### 20. audit-knowledge-intake.sh
**Purpose:** Track processed vs unprocessed files  
**Usage:** `./scripts/audit-knowledge-intake.sh`

### 21. archive-processed-transcript.sh
**Purpose:** Move transcripts from intake to archive  
**Usage:** `./scripts/archive-processed-transcript.sh [filename]`  
**Referenced by:** intake-workflows.mdc

---

## 🎯 SYNTHESIS WORKFLOW (Sophisticated - 8 scripts)

**Complete synthesis generation with voice preservation:**

### smart-synthesis-generator.py ⭐
**Purpose:** Generate synthesis with voice + quality metrics  
**Usage:** `./scripts/smart-synthesis-generator.py [pillar]`  
**Features:**
- Voice preservation (loads brand voice)
- Quality metrics (voice similarity ≥80%)
- Citation enforcement (3 per 100 words)
- Incremental updates (only NEW research)

### approve-synthesis.sh
**Purpose:** Diff review and approval  
**Usage:** `./scripts/approve-synthesis.sh [pillar]`

### reject-synthesis.sh
**Purpose:** Reject draft, keep current

### rollback-synthesis.sh
**Purpose:** Revert to previous version

### save-synthesis-response.sh
**Purpose:** Save LLM response (internal)

### check-synthesis-health.sh
**Purpose:** Monitor synthesis staleness  
**Usage:** `./scripts/check-synthesis-health.sh`  
**Output:** Which syntheses need regeneration

### generate-synthesis.py
**Purpose:** Basic template generator

---

## 🛠️ UTILITIES (2 scripts)

### 22. route-file.sh
**Purpose:** Interactive filing decision tree  
**Usage:** `./scripts/route-file.sh`  
**When:** Unsure where to file a document

### 23. generate-readme.sh
**Purpose:** Auto-generate folder READMEs  
**Usage:** `./scripts/generate-readme.sh [directory]`

---

## 🔧 TESTING & VALIDATION (2 scripts)

### 24. test-all-scripts.sh
**Purpose:** Test all scripts for syntax + executability  
**Usage:** `./scripts/test-all-scripts.sh`  
**When:** Before releases, after script updates

### 25. lint-sop-references.py
**Purpose:** Validate SOP§ tags in .mdc files  
**Usage:** `./scripts/lint-sop-references.py`  
**When:** Before modifying .mdc files

---

## 📊 FINAL COUNT

**Total Essential Scripts: 35**
- 7 Core system
- 5 Session workflow (NEW)
- 6 Deployment & release
- 3 Knowledge flow
- 2 Utilities
- 2 Testing & validation
- 8 Synthesis workflow
- 2 Project management & document utilities

**Archived: 32 scripts**
- Obsolete architecture: 6
- Mechanical/redundant: 10
- AI does better: 7
- One-time setup: 5
- Experimental: 4

---

## SCRIPT CATEGORIES

### By Function
- **Validation**: quick-validate.sh, test-all-scripts.sh, lint-sop-references.py
- **Health**: automated-maintenance.sh, session-health-check.sh
- **Backup**: auto-backup.sh, safe-document-edit.sh
- **Graph**: check-orphans.sh, check-broken-links.sh, rebuild-document-graph.sh
- **Session**: session-close.sh + 4 components
- **Deployment**: 5 scripts for product release
- **Knowledge**: ingest-knowledge.sh, audit-knowledge-intake.sh, archive-processed-transcript.sh
- **Synthesis**: 8-script sophisticated workflow

### By Usage Frequency
**Daily:**
- quick-validate.sh (every file operation)
- session-close.sh (every session end)
- automated-maintenance.sh (daily health)

**Weekly:**
- check-orphans.sh
- check-broken-links.sh

**Per Release:**
- prepare-release.sh
- create-package.sh
- validate-export-structure.sh

**As Needed:**
- All others

---

## WORKFLOW INTEGRATION

**Session Workflow:**
```bash
# At conversation end:
./scripts/session-close.sh

# Runs automatically:
# 1. Document compliance check
# 2. Agent behavior audit
# 3. Conversation archive
# 4. OS changes log
# 5. Git backup
```

**Release Workflow:**
```bash
# 1. Prepare clean export
./scripts/prepare-release.sh 2.3.0

# 2. Create distribution package
./scripts/create-package.sh 2.3.0

# Output:
# - /tmp/WorkspaceOS-v2.3.0-EXPORT/ (validated)
# - dist/WorkspaceOS-v2.3.0.tar.gz (package)
# - dist/workspaceos-v2.3.0/ (unpacked)
```

**Knowledge Flow:**
```bash
# 1. Ingest research
./scripts/ingest-knowledge.sh

# 2. Generate synthesis
./scripts/smart-synthesis-generator.py [pillar]

# 3. Review and approve
./scripts/approve-synthesis.sh [pillar]

# 4. Monitor staleness
./scripts/check-synthesis-health.sh
```

---

## RECENT UPDATES (2025-10-31)

**Created:**
- session-close.sh (master session orchestrator)
- validate-export-structure.sh (export validation)

**Enhanced:**
- automated-maintenance.sh (4 new intelligence checks)
- session-health-check.sh (session-focused validation)
- analyze-session-compliance.sh (simplified compliance)
- process-cursor-conversations.sh (append functionality)
- check-os-changes.sh (audit log system)

**Updated:**
- prepare-release.sh (current architecture)
- create-package.sh (simplified packaging)
- deploy.sh (removed broken references)
- install-workspaceos.sh (renamed from install-three-tier)
- verify-installation.sh (current system)

**Archived This Session:** 11 scripts
- Obsolete Tier 1 architecture scripts
- AI prompt generators (redundant)
- Experimental features
- Broken test scripts

---

## REFERENCE DOCUMENTS

**Complete Audit:**
- [SCRIPT-AUDIT-INVENTORY.md](../docs/SCRIPT-AUDIT-INVENTORY.md) - All 67 scripts documented
- [SCRIPT-EVALUATION-DECISIONS.md](../docs/SCRIPT-EVALUATION-DECISIONS.md) - Keep vs Archive decisions
- [SCRIPT-WORKFLOW-MAPPING.md](../docs/SCRIPT-WORKFLOW-MAPPING.md) - Deep-dive analysis
- [SCRIPT-CONTEXT-ANALYSIS.md](../docs/SCRIPT-CONTEXT-ANALYSIS.md) - Context understanding

**Progress:**
- [SCRIPT-AUDIT-PROGRESS-SUMMARY.md](../docs/SCRIPT-AUDIT-PROGRESS-SUMMARY.md) - Audit completion status

---

## ARCHIVED SCRIPTS

Location: `scripts/.archive/`

**Total Archived:** 45 scripts

**Categories:**
- Obsolete architecture (6) - Old Tier 1 system scripts
- Mechanical utilities (13) - AI does better with context
- Deployment/setup (6) - One-time installation complete
- Experimental (7) - Features not in active use
- Redundant (13) - Duplicate functionality

**View archive:** `ls -1 scripts/.archive/`

---

**Last Updated:** 2025-10-31  
**Script Audit:** Complete  
**Final Count:** 35 essential scripts (all categories)
