---
type: guide
status: active
created: 2025-10-15
updated: 2025-10-15
tags: [repository, export, tier-architecture, deployment, distribution]
purpose: Document the planned repository structure for distributing WorkspaceOS and VibeOS
---

# Repository Structure & Distribution Plan

**Date:** 2025-10-15  
**Purpose:** Define how WorkspaceOS and VibeOS will be maintained and distributed via repositories

---

## Architecture Overview

```
┌─────────────────────────────────────────┐
│   Tier 1: Shared Core Repository       │
│   (Universal components)                │
└─────────────────────────────────────────┘
              ↓
    ┌─────────────────┬─────────────────┐
    ↓                 ↓                 ↓
┌─────────┐    ┌─────────┐    ┌─────────┐
│ Tier 2: │    │ Tier 2: │    │ Future  │
│Workspace│    │  VibeOS │    │   OS    │
│   OS    │    │         │    │         │
└─────────┘    └─────────┘    └─────────┘
```

---

## Repository Structure

### Repository 1: `os-core` (Tier 1 - Shared)
**Purpose:** Universal components shared across all OS variants

**Contents:**
- Core scripts (validation, backup, maintenance)
- Universal governance documents
- Shared templates
- Base `.cursorrules.core` (foundational rules)
- Installation scripts

**Examples:**
- `scripts/automated-maintenance.sh`
- `scripts/auto-backup.sh`
- `scripts/quick-validate.sh`
- `knowledge/governance/os-change-control-policy.md`
- Base document management scripts

### Repository 2: `workspaceos` (Tier 2 - Document-Centric)
**Purpose:** WorkspaceOS-specific components

**Dependencies:** Requires `os-core`

**Contents:**
- `.cursorrules.workspaceos` (document-centric AI behaviors)
- Document expert systems (linkedin, email, proposal, etc.)
- Content templates
- Sales/marketing workflows
- Document version control (NEW)

**Build Process:** `os-core` + `workspaceos` = Final WorkspaceOS

### Repository 3: `vibeos` (Tier 2 - Development-Centric)
**Purpose:** VibeOS-specific components

**Dependencies:** Requires `os-core`

**Contents:**
- `.cursorrules.vibeos` (development-centric AI behaviors)
- Development expert systems (TDD, architecture, code review)
- PRD/TRD/DP templates
- Development workflows
- Mode-based operation

**Build Process:** `os-core` + `vibeos` = Final VibeOS

---

## Working Process

### Your Development Workflow

```
┌─────────────────────────────────────────┐
│  Local Development Instances            │
│  ─────────────────────────────          │
│  1. WorkspaceOS-1 (your main instance)  │
│  2. VibeOS (when created)               │
└─────────────────────────────────────────┘
                  ↓
    ┌─────────────────────────────────┐
    │  Make changes to:               │
    │  - Tier 1 (core) components     │
    │  - Tier 2 (OS-specific)         │
    └─────────────────────────────────┘
                  ↓
    ┌─────────────────────────────────┐
    │  Document changes:              │
    │  - What changed                 │
    │  - Which tier                   │
    │  - Why changed                  │
    └─────────────────────────────────┘
                  ↓
    ┌─────────────────────────────────┐
    │  Package & Push:                │
    │  - Tier 1 → os-core repo        │
    │  - Tier 2 → workspaceos repo    │
    └─────────────────────────────────┘
                  ↓
    ┌─────────────────────────────────┐
    │  Users pull:                    │
    │  - Clone os-core                │
    │  - Clone workspaceos            │
    │  - Run install (compiles both)  │
    └─────────────────────────────────┘
```

---

## Installation Process (For End Users)

### Option A: Scripted Installation
```bash
# Clone repositories
git clone https://github.com/[user]/os-core.git
git clone https://github.com/[user]/workspaceos.git

# Run WorkspaceOS installer
cd workspaceos
./install.sh

# Installer does:
# 1. Validates os-core is present
# 2. Copies core scripts to workspace
# 3. Compiles .cursorrules from core + workspaceos
# 4. Sets up folder structure
# 5. Runs personalization
```

### Option B: Combined Package
```bash
# Single command install
curl -fsSL https://[url]/install-workspaceos.sh | bash

# This script:
# 1. Clones both repositories
# 2. Runs installation
# 3. Cleans up
```

---

## Change Tracking for Distribution

### Document Every Change With:

**1. Which Tier?**
- Tier 1 (Core) - Goes to `os-core` repo
- Tier 2 (WorkspaceOS) - Goes to `workspaceos` repo
- Tier 2 (VibeOS) - Goes to `vibeos` repo

**2. What Changed?**
- Files created/modified/deleted
- Scripts added/updated
- Documentation changes

**3. Why Changed?**
- Feature added
- Bug fixed
- Enhancement
- User request

**4. Export Notes**
- Any special installation considerations
- Dependencies
- Breaking changes

---

## Current Session Changes (2025-10-15)

### Tier 2 (WorkspaceOS) Changes
**Feature:** Document Version Control System

**New Scripts:**
- ✅ `scripts/archive-document-version.sh`
- ✅ `scripts/safe-document-edit.sh`
- ✅ `scripts/purge-old-versions.sh`

**Documentation Updates:**
- ✅ `docs/USER-GUIDE.md` (v2.0.0 → v2.1.0)
- ✅ `docs/QUICK-REFERENCE.md`
- ✅ `knowledge/governance/document-version-control-system.md` (new)
- ✅ `knowledge/governance/version-control-integration-summary.md` (new)
- ✅ `knowledge/governance/current-system-state-2025-10-15.md` (new)

**Core File Changes:**
- ✅ `.cursorrules` - Added Document Version Control Protocol

**Future Development (Not for export yet):**
- ❌ `knowledge/future-development/os-protection/` - Keep local only

**Ready to Package:** YES  
**Breaking Changes:** NO  
**Dependencies:** None (self-contained)

---

## Packaging Checklist

Before pushing to repositories:

### Tier 1 (os-core) Changes
- [ ] List all changed core files
- [ ] Update version number
- [ ] Update CHANGELOG.md
- [ ] Test installation on clean system
- [ ] Tag release

### Tier 2 (workspaceos) Changes
- [x] List all changed WorkspaceOS files (documented above)
- [ ] Update version number
- [ ] Update CHANGELOG.md
- [ ] Verify dependency on os-core version
- [ ] Test installation with os-core
- [ ] Tag release

### Documentation
- [x] Document what changed
- [x] Document why changed
- [ ] Update README.md if needed
- [ ] Update installation instructions if needed

---

## Version Numbering

### Semantic Versioning
- **Major.Minor.Patch** (e.g., 2.1.0)
- **Major**: Breaking changes
- **Minor**: New features, backward compatible
- **Patch**: Bug fixes

### Current Versions
- **WorkspaceOS**: 2.1.0 (document version control added)
- **os-core**: TBD (not yet separated)
- **VibeOS**: Not yet created

---

## Distribution Workflow

### 1. Make Changes Locally
Work in your local `WorkspaceOS-1` instance

### 2. Document Changes
Use this template:
```markdown
## Change: [Feature Name]
**Date:** YYYY-MM-DD
**Tier:** 1 (Core) or 2 (WorkspaceOS/VibeOS)
**Type:** Feature/Fix/Enhancement

**Files Changed:**
- path/to/file1.sh
- path/to/file2.md

**Description:**
What was added/changed/removed and why.

**Installation Impact:**
Any changes to installation process.

**Breaking Changes:**
YES/NO - If yes, describe what breaks.
```

### 3. Package Changes
- Separate Tier 1 from Tier 2 changes
- Update version numbers
- Update CHANGELOGs

### 4. Push to Repositories
```bash
# Push core changes
cd os-core
git add .
git commit -m "feat: [description]"
git tag v[version]
git push origin main --tags

# Push WorkspaceOS changes
cd workspaceos
git add .
git commit -m "feat: [description]"
git tag v[version]
git push origin main --tags
```

### 5. Test Installation
- Clone fresh on clean system
- Verify installation works
- Test key features
- Document any issues

---

## Future: Compilation Process

When tier separation is complete:

**Compilation Script (install.sh):**
```bash
#!/bin/bash
# WorkspaceOS Installer

# 1. Validate os-core present
if [ ! -d "../os-core" ]; then
    echo "Error: os-core not found"
    exit 1
fi

# 2. Copy core components
cp -r ../os-core/scripts/* scripts/
cp -r ../os-core/knowledge/governance/* knowledge/governance/

# 3. Compile .cursorrules
cat ../os-core/.cursorrules.core > .cursorrules
echo "\n# WorkspaceOS Specific Rules" >> .cursorrules
cat .cursorrules.workspaceos >> .cursorrules

# 4. Complete setup
./scripts/create-folders.sh
./scripts/personalize-enhanced.sh
```

---

## Questions to Answer Before Next Export

1. **Should os-core be separate now or later?**
   - Now: More complex but cleaner structure
   - Later: Simpler but harder to separate

2. **What's the versioning strategy?**
   - Independent versions for each tier?
   - Synchronized versions?

3. **How to handle updates?**
   - Users pull both repos?
   - Script to update both?

4. **What about user customizations?**
   - How to preserve when updating?
   - Tier 3 (personalization) local only?

---

## Summary

**Current State:** WorkspaceOS is monolithic  
**Goal State:** Tier 1 (core) + Tier 2 (WorkspaceOS/VibeOS)  
**Process:** Document changes → Package by tier → Push to repos  
**This Session:** Document version control added to Tier 2 (WorkspaceOS)

**Next Steps:**
1. Create packaging script for this session's changes
2. Decide when to separate os-core
3. Set up repository structure
4. Test installation process