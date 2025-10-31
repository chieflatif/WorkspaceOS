---
type: index
status: active
created: 2025-10-30 17:15
updated: 2025-10-30 17:15
tags: [authoritative, index, current-docs, navigation, single-source-of-truth]
relations: [../knowledge/governance/WORKSPACEOS-VISION-NORTHSTAR.md, ../knowledge/governance/BEHAVIORAL-CASCADE-PYRAMID.md]
summary: "Authoritative documentation index - THE current, official document for each topic; prevents outdated info retrieval"
---

# Authoritative Documentation Index

**Purpose:** Single source of truth for current, official documentation by topic  
**Use:** When searching for info on a topic, check this index FIRST to find the authoritative doc  
**Updated:** 2025-10-30 (update when new authoritative docs created)

---

## How to Use This Index

**For AI Agents:**
1. User asks about a topic (e.g., "What's the architecture?")
2. Check this index FIRST
3. Use the authoritative doc listed (ignore older versions)
4. If doc says "SUPERSEDED BY..." → Use the new one

**For Users:**
- This index shows THE current, official doc for each major topic
- All other docs on same topic = outdated, archived, or exploratory
- Prevents confusion from multiple versions

---

## Core System Architecture

### Four-Tier Behavioral Cascade
**Authoritative:** `knowledge/governance/BEHAVIORAL-CASCADE-PYRAMID.md` (v1.2, Oct 19, 2025)
- **Status:** ACTIVE & AUTHORITATIVE
- **What it covers:** Complete four-tier architecture (User Rules → Memories → Project Rules → SOP Library)
- **Supersedes:** 
  - `projects/active/workspaceos-2-upgrade/THREE-TIER-INTERDEPENDENCY-ARCHITECTURE.md` (Oct 16, archived)
  - All docs referencing "three-tier" architecture

### Memory System
**Authoritative:** `knowledge/governance/MEMORY-ARCHITECTURE-v1.1.0.md` (Oct 18, 2025)
- **Status:** Current specification
- **What it covers:** 12-memory precision design, semantic matching, cascade triggers
- **Supersedes:** `knowledge/governance/MEMORY-ARCHITECTURE-v1.0.0.md`

### Tier 1 Foundation
**Authoritative:** `knowledge/governance/TIER-1-ARCHITECTURE.md` (v1.1.0, Oct 19, 2025)
- **Status:** Active
- **What it covers:** Global OS foundation, 7-stage pipeline, core principles

### Architecture Consolidation
**Authoritative:** `knowledge/governance/ARCHITECTURE-TIERING-CONSOLIDATION-REPORT.md` (Oct 19, 2025)
- **Status:** Active (explains tier numbering history)
- **What it covers:** Why we use 1-2-3-4 (not 1-3-2-4), resolution of conflicts

---

## Vision & Strategy

### WorkspaceOS Vision
**Authoritative:** `knowledge/governance/WORKSPACEOS-VISION-NORTHSTAR.md` (Oct 30, 2025)
- **Status:** FOUNDATIONAL - All decisions must align with this
- **What it covers:** Jarvis model, three workflows, conversational interface, two document types, filing philosophy
- **Reference:** For all future architecture/memory/workflow decisions

### Conversational Memory Redesign
**Authoritative:** `projects/active/workspaceos-2-upgrade/memory-architecture/CONVERSATIONAL-MEMORY-REDESIGN-PLAN.md` (Oct 30, 2025)
- **Status:** Active implementation plan
- **What it covers:** How to redesign 12 memories for conversational usage (aligned with Northstar)

---

## Memory & Rules

### Memory Definitions
**Authoritative:** `.cursor/MEMORY-DEFINITIONS.md` (v1.2.0, Oct 30, 2025)
- **Status:** Current
- **What it covers:** The 12 memories to install (via update_memory tool)
- **Use:** For installing/re-installing Tier 2 memories

### Project Rules
**Authoritative:** `.cursor/rules/*.mdc` files (10 total, slimmed Oct 30, 2025)
- **Status:** Active (Tier 3 of pyramid)
- **What it covers:** Behavioral specifications (file-ops, doc-protocol, org, protection, etc.)
- **Count:** 10 files (down from 16; VibeOS isolated, redundant ones merged)

---

## Document Standards

### Documentation Creation Standards
**Authoritative:** `knowledge/governance/documentation-creation-standards.md` (Oct 22, 2025)
- **Status:** Active
- **What it covers:** When to create docs, two document types (user vs. system), length limits, call analysis pattern

### File Organization
**Authoritative:** `.cursor/rules/file-organization.mdc` (Oct 30, 2025)
- **Status:** Active
- **What it covers:** Folder decision tree, where files go, naming conventions

### Frontmatter Standards
**Authoritative:** `.cursor/rules/file-operations.mdc` (Oct 30, 2025)
- **Status:** Active
- **What it covers:** Required fields, timestamp formats, validation gates

---

## Workflows & Procedures

### Active Workflows
**Location:** `workflows/` directory (7 files, 2 working, 5 broken/empty as of Oct 30)
- **B2B Enterprise Opportunity Analysis:** `b2b-enterprise-opportunity-analysis.md` (WORKING)
- **Transcript Intake Classification:** `transcript-intake-classification.md` (WORKING)
- **Others:** Empty stubs (need fixing or deletion)

**Note:** Workflow system needs overhaul per WORKSPACEOS-VISION-NORTHSTAR.md

### Session Wrap-Up Procedure
**Status:** MISSING (workflow doesn't exist yet)
- **Should exist at:** `workflows/session-wrap-up.md`
- **Referenced in:** `documentation-creation-standards.md` (triggers: "wrap up", "session summary")
- **Action needed:** Create workflow

### Health Check Procedure
**Authoritative:** `scripts/automated-maintenance.sh` (script, not workflow)
- **Status:** Active
- **What it does:** 10-check health monitoring
- **Action needed:** Create `workflows/workspace-health-check.md` for conversational trigger

---

## Scripts & Tools

### Script Reference
**Status:** INCOMPLETE (63 scripts exist, ~35 documented)
- **Documented in:** `docs/system-guide.md` (Appendix A)
- **Actual count:** 63 scripts
- **Action needed:** Comprehensive audit and updated reference

### Validation Scripts
**Authoritative:** `scripts/quick-validate.sh` (Tier 1, <2 sec validation)
- **Status:** Active, critical
- **Use:** After EVERY file creation/modification

---

## Installation & Setup

### Memory Installation
**Authoritative:** `docs/procedures/MEMORY-INSTALLATION-TECHNICAL-EXPLANATION.md` (Oct 30, 2025)
- **Status:** Current
- **What it covers:** Why update_memory works for some agents/not others, automated vs. manual methods

### WorkspaceOS Installation
**Status:** No current authoritative install guide for WorkspaceOS-1 (it's a personal workspace, not deployable)
- **Note:** VibeOS has README-AI.md for installs; WorkspaceOS-1 doesn't (not needed)

---

## Client Management

### B2B Call Analysis System
**Authoritative:** `clients/b2b/CALL-ANALYSIS/B2B-CALL-ANALYSIS-SYSTEM.md` (date unknown)
- **Status:** Active
- **What it covers:** MEDDPICC framework, opportunity analysis, post-call deliverables
- **Used by:** b2b-enterprise-opportunity-analysis workflow

### Transcript Classification
**Authoritative:** `workflows/transcript-intake-classification.md` (Oct 24, 2025)
- **Status:** Active
- **What it covers:** B2B vs. coaching routing, existing vs. prospect classification

---

## System Maintenance

### OS Protection Protocol
**Authoritative:** `.cursor/rules/os-protection.mdc` (Oct 30, 2025)
- **Status:** Active
- **What it covers:** Backup → Document → Approve → Test → Log for core file changes

### Change Control
**Authoritative:** `knowledge/governance/os-change-control-policy.md` (date unknown)
- **Status:** Active
- **What it covers:** Procedures for modifying Tier 1 files

---

## Superseded/Archived Documents (Do NOT Use)

### Architecture (Old Versions)
- ❌ `projects/active/workspaceos-2-upgrade/THREE-TIER-INTERDEPENDENCY-ARCHITECTURE.md` (Oct 16) → Use BEHAVIORAL-CASCADE-PYRAMID.md instead
- ❌ `projects/active/workspaceos-2-upgrade/THREE-TIER-IMPLEMENTATION-COMPLETE.md` (missing/outdated) → Use BEHAVIORAL-CASCADE-PYRAMID.md
- ❌ `projects/active/workspaceos-2-upgrade/RESEARCH-HANDOFF-PROMPT.md` (Oct 16) → Historical only; use current architecture docs

### Memory Specs (Old Versions)
- ❌ `knowledge/governance/MEMORY-ARCHITECTURE-v1.0.0.md` → Use v1.1.0 instead
- ❌ `knowledge/governance/MEMORY-SPEC-v2.0.0-SYSTEM-SPECIFIC.md` → Outdated approach
- ❌ All docs in `.archive/obsolete-docs-2025-10-30/` → Archived

### Workflow Reference (Just Created, Already Outdated)
- ❌ `assets/WORKFLOW-QUICK-REFERENCE.md` (Oct 30) → Incomplete/incorrect (based on filenames, not actual workflows)
- **Action needed:** Delete or completely rewrite after workflow audit

---

## Missing Critical Documentation

**These SHOULD exist but DON'T:**

1. **Session Wrap-Up Workflow** (`workflows/session-wrap-up.md`)
   - **Triggers:** "wrap up", "close session", "session summary"
   - **Purpose:** Validate docs, check scripts, cross-ref files, create session report
   - **Status:** MISSING (needs creation)

2. **Workspace Health Check Workflow** (`workflows/workspace-health-check.md`)
   - **Triggers:** "health check", "validate workspace"
   - **Purpose:** Run automated-maintenance.sh conversationally
   - **Status:** MISSING (script exists, workflow doesn't)

3. **Meeting Prep Workflow** (`workflows/prepare-for-meeting.md`)
   - **Triggers:** "prepare for [client] meeting"
   - **Purpose:** Find all context via knowledge graph → Synthesize prep brief
   - **Status:** MISSING (critical for Jarvis model)

4. **Research & Planning Workflow** (`workflows/research-and-plan.md`)
   - **Triggers:** "investigate", "research", "help me understand"
   - **Purpose:** Gather info, synthesize, create action plan
   - **Status:** MISSING (40% of usage, no workflow)

5. **Comprehensive Script Reference** (`docs/SCRIPT-REFERENCE.md`)
   - **Purpose:** All 63 scripts documented with usage, status
   - **Status:** MISSING (only 35 documented in system-guide.md)

---

## How to Keep This Index Current

**When creating new authoritative docs:**
1. Add entry to this index
2. Update "Supersedes" section if replacing old doc
3. Add "SUPERSEDED BY [new-doc]" notice to old doc
4. Update this index's `updated` timestamp

**Monthly review:**
- Check if authoritative docs are still current
- Add new entries for significant docs
- Archive entries for deprecated topics
- Validate links still work

---

**Last Updated:** 2025-10-30 17:15  
**Status:** Living index (update as system evolves)  
**Purpose:** Prevent outdated info retrieval; ensure agents find current docs first



