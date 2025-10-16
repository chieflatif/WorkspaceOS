# Quick Reference Guide - Context Engineering Operating System

**Purpose:** Fast lookup for key information

---

## The Three Phases (At a Glance)

### Phase 1: Operating System (60 seconds)
```bash
./install.sh
```
**Result:** Complete framework deployed, ready for personalization

### Phase 2: Personalization (15-30 minutes)
```bash
./personalize.sh
```
**Result:** Customized with your context, ready for content

### Phase 3: Content Population (ongoing)
**Result:** Knowledge matrix filled, production-ready

---

## The Knowledge Matrix (At a Glance)

### 13 Vertical Pillars
1. Personal Story
2. Prospecting
3. Qualification
4. Discovery
5. Solution Design
6. Proposal
7. Negotiation
8. Closing
9. Onboarding
10. Adoption
11. Expansion
12. Advocacy
13. Retention

**Target:** 5,000-10,000 words each

### 5 Horizontal Research Areas
1. Software & Tools Ecosystem
2. Prompt Engineering & AI
3. Social Selling & Lead Magnets
4. AI Orchestration & Automation
5. Brand Voice & Humor

**Target:** 10,000-25,000 words each

### 5 Expert Systems
1. LinkedIn Expert
2. Email Expert
3. Lead Magnet Expert
4. Prompt Engineering Expert
5. Research Expert

**Target:** 25,000+ words each

---

## Key Scripts

```bash
# Health check
./scripts/workspace-health-check.sh

# Validate frontmatter
./scripts/validate-frontmatter.sh

# Build document graph
./scripts/build-doc-graph.sh

# Backup
./scripts/commit-and-backup.sh

# Document Version Control
./scripts/safe-document-edit.sh <file>           # Archive before editing
./scripts/archive-document-version.sh list <file> # List versions
./scripts/archive-document-version.sh restore <archive> <file> # Restore version
./scripts/purge-old-versions.sh                   # Cleanup old versions

# Create new document
./scripts/new-document.sh

# Search documents
./scripts/search-docs.sh "query"

# Update intelligence docs
./scripts/update-intelligence.sh
```

---

## Frontmatter Template

```markdown
---
title: Document Title
created: 2025-01-08
updated: 2025-01-08
tags: [tag1, tag2, tag3]
related:
  - path/to/related-doc.md
summary: One-paragraph summary.
---
```

---

## Folder Structure (Top Level)

```
/personal-context/     # WHO you are
/knowledge/            # WHAT you know
/projects/             # WHAT you're working on
/templates/            # HOW to create things
/scripts/              # Automation
/assets/               # Generated content
/logs/                 # System logs
/.archive/             # Archived content
```

---

## Intelligence Documents

1. `prompt-engineering-system.md` - Dr. Morgan's 5 techniques
2. `context-hierarchy.md` - Which contexts for which tasks
3. `topic-classification.md` - High vs low relevance
4. `hierarchy-of-needs-decision-tree.md` - Conflict resolution
5. `mcp-integration-guide.md` - MCP + Jarvis
6. `cursor-rules-vs-documents-analysis.md` - Hybrid architecture
7. `documentation-governance.md` - Document rules
8. `document-frontmatter.schema.json` - Validation schema

---

## Dr. Morgan's 5 Techniques

1. **Mandatory Knowledge Base Search** - Search workspace first
2. **Source Citation Requirements** - Cite all sources
3. **Automatic Validation** - Validate before responding
4. **Confidence Scoring** - Include confidence assessment
5. **Evidence-First Working Style** - Plan → Execute → Evidence → Conclude

---

## MCP Two-Tier Architecture

**Tier 1 (Direct):**
- Gmail, Calendar, Apollo, Airtable
- AI calls directly

**Tier 2 (Jarvis):**
- Proactive monitoring, Slack notifications
- AI creates task in `logs/jarvis-tasks.md`

---

## Validation Checklist

- [ ] Frontmatter at line 1
- [ ] Required fields present (title, created, updated)
- [ ] Date format correct (YYYY-MM-DD)
- [ ] Related paths valid
- [ ] No orphan documents
- [ ] Health check passes

---

## Common Commands

```bash
# Install
./install.sh

# Personalize
./personalize.sh

# Create document
./scripts/new-document.sh

# Validate
./scripts/workspace-health-check.sh

# Backup
./scripts/commit-and-backup.sh

# Search
./scripts/search-docs.sh "query"
```

---

## Documentation Map

- `00-INDEX.md` - Master index
- `01-USER-REQUIREMENTS.md` - What it does
- `02-TECHNICAL-ARCHITECTURE.md` - How it's built
- `03-DEPLOYMENT-GUIDE.md` - How to deploy
- `DEPLOYMENT-STRATEGY.md` - Strategic analysis
- `DOCUMENTATION-COMPLETE.md` - Summary
- `QUICK-REFERENCE.md` - This document

---

## Performance Targets

- Installation: < 60 seconds
- Validation (1000 docs): < 10 seconds
- Search (1000 docs): < 2 seconds
- Backup: < 10 seconds

---

## Success Metrics

**Phase 1 Complete:**
- All folders created
- All intelligence documents deployed
- All scripts executable
- Health check passes

**Phase 2 Complete:**
- Personal context created
- .cursorrules customized
- MCP tools configured
- Validation passes

**Phase 3 Milestones:**
- 25% verticals populated
- 50% verticals populated
- 100% verticals populated
- 1+ expert at 25K words
- 3+ experts at 25K words
- 5 experts at 25K words

---

**For complete details, see the full documentation.**
