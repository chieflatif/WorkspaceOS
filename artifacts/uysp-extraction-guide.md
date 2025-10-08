# UYSP Extraction Guide

## Overview

This guide covers how to extract UYSP-specific content from workspace governance and move it to appropriate project-specific locations.

## The Problem

The Cursor Workspace was originally built as a UYSP (Lead Qualification Agent) development environment. When Latif tried to generalize it into a multi-project workspace, UYSP-specific content leaked into universal governance documents.

**Result:** Project-specific rules in workspace-level governance

## What Needs Extraction

### 1. UYSP Context Check Protocol (ROOT .cursorrules)

**Location:** Root `.cursorrules` file
**Issue:** Mandatory UYSP-specific protocol in workspace-level governance
**Action:** Remove entirely (replaced by `.cursorrules-enhanced`)

**Current Content:**
```markdown
## UYSP Context Check Protocol (MANDATORY)
Before every response:
1) Read `cursor-workspace/context-engineering/memory-bank/active_context.md` to get "Last completed".
2) Read `cursor-workspace/context-engineering/memory-bank/progress.md` to understand recent progress.
3) Start your response with exactly:
Checking current state... Last completed: [value from active_context.md] About to build: [component name] Reason: [why this is next]
4) After completing a component, update both files accordingly.
```

**Why Remove:**
- Project-specific (UYSP development workflow)
- Not applicable to general workspace usage
- Forces unnecessary overhead for non-UYSP tasks
- Replaced by universal memory bank system

**Action:**
```bash
# Already handled by deploying .cursorrules-enhanced
# Verify removal:
grep -n "UYSP" .cursorrules
# Should return nothing after deployment
```

---

### 2. Airtable CRM Filing Rules (critical-always)

**Location:** `cursor-workspace/context-engineering/critical-always/airtable-crm-filing-rules.md`
**Issue:** Project-specific rules in workspace-level governance
**Action:** Move to project-specific location

**Current Location:**
```
cursor-workspace/context-engineering/critical-always/airtable-crm-filing-rules.md
```

**Target Location:**
```
cursor-workspace/development/coding-projects/airtable-crm/docs/filing-rules.md
```

**Steps:**
```bash
# Create project docs directory
mkdir -p cursor-workspace/development/coding-projects/airtable-crm/docs/

# Move file
mv cursor-workspace/context-engineering/critical-always/airtable-crm-filing-rules.md \
   cursor-workspace/development/coding-projects/airtable-crm/docs/filing-rules.md

# Update frontmatter
# Change:
#   "project": "cursor-workspace" → "project": "airtable-crm"
#   "related": [...] → Add link to airtable-crm/README.md
```

**Updated Frontmatter:**
```json
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Airtable CRM Filing Rules",
  "type": "doc",
  "project": "airtable-crm",
  "owner": "Latif Horst",
  "created": "2025-10-02",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["airtable", "filing-rules", "project-specific"],
  "related": ["cursor-workspace/development/coding-projects/airtable-crm/README.md"],
  "externalLinks": [],
  "summary": "Project-specific filing rules for Airtable CRM artifacts and documentation",
  "canonical": true
}
```

---

### 3. UYSP Memory Bank Entries

**Location:** `cursor-workspace/context-engineering/memory-bank/`
**Issue:** UYSP-specific memories mixed with general workspace memories
**Action:** Archive UYSP-specific entries

**Search for UYSP References:**
```bash
# Find UYSP-specific memory entries
grep -r "UYSP" cursor-workspace/context-engineering/memory-bank/

# Common patterns:
# - "UYSP Lead Qualification Agent"
# - "UYSP development"
# - "UYSP-specific"
# - References to Ian Koniak UYSP project
```

**Archive Process:**
```bash
# Create archive directory
mkdir -p cursor-workspace/context-engineering/memory-bank/archive/uysp-$(date +%Y%m%d)

# For each UYSP-specific memory file:
# 1. Review content
# 2. Extract any universal patterns (move to learned-patterns.md)
# 3. Archive the UYSP-specific parts

# Example:
mv cursor-workspace/context-engineering/memory-bank/decisions/uysp-architecture-decision.md \
   cursor-workspace/context-engineering/memory-bank/archive/uysp-$(date +%Y%m%d)/
```

**What to Archive:**
- UYSP-specific architectural decisions
- UYSP development workflow memories
- UYSP client-specific insights
- UYSP project status updates

**What to Keep (Extract Universal Patterns):**
- General prompt engineering techniques learned during UYSP
- Universal context engineering patterns
- Reusable automation workflows
- General best practices

---

### 4. UYSP-Specific Validation Requirements

**Location:** Various governance documents
**Issue:** Project-specific validation rules in universal governance
**Action:** Remove or generalize

**Search for Project-Specific Rules:**
```bash
# Find project-specific validation requirements
grep -r "UYSP\|airtable\|Ian Koniak" cursor-workspace/context-engineering/critical-always/
```

**Common Issues:**
- Validation scripts checking for UYSP-specific fields
- Governance rules referencing UYSP project structure
- Examples using UYSP-specific content

**Action:**
- Remove UYSP-specific examples
- Generalize validation rules
- Update examples to use generic project names

---

## Extraction Workflow

### Step 1: Identify UYSP References

```bash
# Search entire context-engineering directory
grep -r "UYSP" cursor-workspace/context-engineering/

# Search root .cursorrules
grep -n "UYSP" .cursorrules

# Search for other project-specific references
grep -r "airtable\|Ian Koniak" cursor-workspace/context-engineering/critical-always/
```

### Step 2: Categorize Findings

**Category A: Remove Entirely**
- UYSP Context Check Protocol
- Outdated UYSP-specific workflows
- Superseded UYSP documentation

**Category B: Move to Project-Specific**
- Airtable CRM filing rules
- UYSP-specific patterns (if still valuable)
- Client-specific documentation

**Category C: Extract Universal Patterns**
- Prompt engineering techniques learned during UYSP
- Context engineering patterns that apply universally
- Automation workflows that can be generalized

**Category D: Archive**
- UYSP-specific memory bank entries
- Historical UYSP decisions
- UYSP development logs

### Step 3: Execute Extraction

**For Category A (Remove):**
```bash
# Deploy .cursorrules-enhanced (already removes UYSP protocol)
cp artifacts/.cursorrules-enhanced .cursorrules

# Verify removal
grep -n "UYSP" .cursorrules
```

**For Category B (Move to Project-Specific):**
```bash
# Move Airtable rules
mv cursor-workspace/context-engineering/critical-always/airtable-crm-filing-rules.md \
   cursor-workspace/development/coding-projects/airtable-crm/docs/filing-rules.md

# Update frontmatter (change project field)
```

**For Category C (Extract Universal Patterns):**
```bash
# Open UYSP-specific document
# Extract universal patterns
# Add to cursor-workspace/context-engineering/knowledge-base/learned-patterns.md
# Archive original UYSP-specific document
```

**For Category D (Archive):**
```bash
# Create archive directory
mkdir -p cursor-workspace/context-engineering/memory-bank/archive/uysp-$(date +%Y%m%d)

# Move UYSP-specific memories
mv [uysp-specific-file.md] cursor-workspace/context-engineering/memory-bank/archive/uysp-*/
```

### Step 4: Validate Extraction

```bash
# Verify no UYSP references in critical-always
grep -r "UYSP" cursor-workspace/context-engineering/critical-always/
# Should return nothing

# Verify no UYSP references in root .cursorrules
grep -n "UYSP" .cursorrules
# Should return nothing

# Run validation scripts
./scripts/validate-frontmatter.sh
./scripts/build-doc-graph.sh

# Check for broken links
# (files moved should update related links)
```

## Universal Patterns to Extract

### From UYSP Development:

**1. Context Check Pattern (Generalized)**
- Original: UYSP-specific "Last completed" protocol
- Universal: Memory bank active_context.md pattern
- Keep: General pattern of checking current state
- Remove: UYSP-specific mandatory format

**2. Evidence-First Working Style**
- Original: Developed during UYSP for reliability
- Universal: Applies to all projects
- Keep: Evidence blocks, confidence scoring
- Remove: UYSP-specific evidence requirements

**3. Frontmatter Governance**
- Original: Created for UYSP documentation
- Universal: Applies to all workspace documents
- Keep: JSON frontmatter schema, validation
- Remove: UYSP-specific field requirements

**4. Memory Bank System**
- Original: Built for UYSP development tracking
- Universal: Applies to all projects
- Keep: Memory bank structure, categories
- Remove: UYSP-specific memory entries

## Validation Checklist

After extraction:

- [ ] No "UYSP" references in root `.cursorrules`
- [ ] No "UYSP" references in `context-engineering/critical-always/`
- [ ] Airtable CRM rules moved to project-specific location
- [ ] UYSP-specific memories archived
- [ ] Universal patterns extracted to `learned-patterns.md`
- [ ] Frontmatter validation passes
- [ ] Document graph builds successfully
- [ ] No broken links from moved files

## Success Criteria

**Clean Governance:**
- Root `.cursorrules` is project-agnostic
- `critical-always/` contains only universal rules
- No project-specific content in workspace-level governance

**Preserved Value:**
- Universal patterns extracted and documented
- UYSP-specific content archived (not deleted)
- Project-specific rules moved to appropriate locations

**Functional System:**
- Validation scripts pass
- Document graph intact
- No broken links
- Memory bank functional

## Tips

1. **Search thoroughly** - UYSP references may be subtle
2. **Extract before removing** - Preserve universal patterns
3. **Archive, don't delete** - UYSP content may have future value
4. **Update links** - Files moved need updated related links
5. **Validate frequently** - Catch broken links early
6. **Document decisions** - Why was something removed/moved/kept?
7. **Test the system** - Ensure workspace still functions after extraction
