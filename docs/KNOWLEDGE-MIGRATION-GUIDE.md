---
type: documentation
status: active
created: 2025-10-20
updated: 2025-10-20 19:34
tags: [migration, knowledge-management]
relations: [./README.md]
---

# Knowledge Migration Guide

## Overview

This guide explains how to migrate existing content from `/knowledge/` to the new expert knowledge system in `/knowledge-new/`.

---

## Migration Strategy

### Option 1: Automated Ingestion (Recommended)

Drop existing files into `/knowledge-intake/raw/` and let the ingestion script classify and file them automatically.

```bash
# Copy all markdown files to intake
cp knowledge/**/*.md import-intake/raw/

# Run ingestion
./scripts/ingest-knowledge.sh

# Review placement
./scripts/check-ingestion-results.sh
```

### Option 2: Manual Migration

For files that need careful placement or have special considerations.

---

## Existing Content Mapping

### From `/knowledge/best-practices/` 

**Current content:**
- linkedin-posting-strategy.md

**Destination:**
- → `/knowledge-new/content-strategy/social-media/linkedin/posting-strategies/`

**Action:**
```bash
cp knowledge/best-practices/linkedin-posting-strategy.md \
   import-intake/raw/
```

### From `/knowledge/expert-systems/`

**Current content:**
- Various expert system documents

**Destination:**
- Analyze and route to appropriate pillars
- AI-related → `/knowledge-new/ai-literacy-governance/` or `/knowledge-new/ai-workflows-agents/`
- Content-related → `/knowledge-new/content-strategy/`

**Action:**
```bash
# Let ingestion script classify these
cp knowledge/expert-systems/*.md import-intake/raw/
./scripts/ingest-knowledge.sh
```

### From `/knowledge/foundational-research/`

**Current content:**
- Research documents from various domains

**Destination:**
- Will be classified by content analysis
- May go to multiple pillars

**Action:**
```bash
cp knowledge/foundational-research/*.md import-intake/raw/
./scripts/ingest-knowledge.sh
```

### From `/knowledge/governance/`

**Current content:**
- Governance policies and architecture docs

**Decision:** Keep in `/knowledge/governance/` (NOT part of expert knowledge system)

**Reason:** These are system governance docs, not domain expertise

### From `/knowledge/methodologies/`

**Current content:**
- Behavioral analysis and tuning methodology

**Destination:**
- → `/knowledge-new/ai-literacy-governance/governance-frameworks/` (if AI-related)
- → `/knowledge-new/content-strategy/` (if content-related)

**Action:**
```bash
cp knowledge/methodologies/*.md import-intake/raw/
```

### From `/knowledge/research/`

**Current content:**
- General research documents

**Destination:**
- Will be classified by ingestion script
- Likely destinations: Various pillars based on content

### From `/knowledge/specialized/`

**Current content:**
- Specialized knowledge documents

**Destination:**
- Analyze content and route appropriately

---

## Migration Workflow

### Phase 1: Backup

```bash
# Create backup of existing knowledge/
cp -r knowledge/ knowledge-backup-$(date +%Y%m%d)/
```

### Phase 2: Selective Migration

```bash
# Migrate best-practices (LinkedIn content)
cp knowledge/best-practices/linkedin-posting-strategy.md import-intake/raw/

# Migrate expert-systems
cp knowledge/expert-systems/*.md import-intake/raw/

# Migrate foundational-research
cp knowledge/foundational-research/*.md import-intake/raw/

# Migrate methodologies
cp knowledge/methodologies/*.md import-intake/raw/

# Migrate research
cp knowledge/research/*.md import-intake/raw/

# Migrate specialized
cp knowledge/specialized/*.md import-intake/raw/
```

### Phase 3: Run Ingestion

```bash
./scripts/ingest-knowledge.sh
```

### Phase 4: Review Results

```bash
# Check where files were placed
find knowledge-new/ -name "*.md" -not -name "_SYNTHESIS*"

# Check quarantined files (need manual review)
ls -la import-intake/quarantine/
```

### Phase 5: Handle Quarantined Files

For any files in quarantine:

```bash
# Review analysis
cat import-intake/quarantine/[filename].analysis.txt

# Manually move to correct location
mv import-intake/quarantine/[filename] \
   knowledge-new/[correct-pillar]/[correct-subpillar]/
```

### Phase 6: Generate Syntheses

After migration, generate syntheses for each pillar:

```bash
# Generate all syntheses
./scripts/generate-synthesis.py --all

# OR generate specific pillars
./scripts/generate-synthesis.py content-strategy
./scripts/generate-synthesis.py ai-literacy-governance
./scripts/generate-synthesis.py sales-matrix
```

### Phase 7: Review and Refine

1. Open each `_SYNTHESIS.md` file
2. Review generated structure
3. Add inline citations
4. Refine content
5. Update frontmatter (set status to "authoritative" when ready)

### Phase 8: Update System References

Update any system files that reference old paths:

```bash
# Search for references to old paths
grep -r "knowledge/" .cursor/rules/*.mdc

# Update to new paths
# Old: knowledge/best-practices/linkedin-posting-strategy.md
# New: knowledge-new/content-strategy/social-media/linkedin/_SYNTHESIS-LINKEDIN.md
```

---

## Special Considerations

### Documents That Don't Fit Content Pillars

Some documents are system-level, not domain expertise:

**Keep in original `/knowledge/` location:**
- Governance policies (`/knowledge/governance/`)
- System architecture docs
- WorkspaceOS-specific docs

**Migrate to `/knowledge-new/`:**
- Domain expertise
- Research findings
- Best practices
- Methodologies

### Documents That Span Multiple Pillars

If a document contains insights for multiple pillars:

**Option A:** Let ingestion script place in primary pillar, then create cross-reference

```bash
# Document auto-filed to primary pillar
# Create cross-reference
echo "[Link to main doc](../primary-pillar/research/doc.md)" > \
     knowledge-new/secondary-pillar/research/cross-ref-to-doc.md
```

**Option B:** Split document into multiple domain-specific docs

```bash
# Extract LinkedIn-specific content
# Save as linkedin-insights.md → goes to content-strategy

# Extract AI-specific content  
# Save as ai-insights.md → goes to ai-literacy-governance
```

### Preserving History

If you want to preserve migration history:

```bash
# Add migration note to frontmatter
---
type: research
source: [original source]
migrated-from: /knowledge/best-practices/linkedin-posting-strategy.md
migrated-date: 2025-10-20
---
```

---

## Validation Checklist

After migration, verify:

- [ ] All important content has been migrated
- [ ] No files remaining in old location (except governance/)
- [ ] Quarantine folder is empty (or reviewed)
- [ ] Each pillar has research files
- [ ] Syntheses generated for active pillars
- [ ] System references updated to new paths
- [ ] Knowledge graph relations added
- [ ] Backup of old structure exists

---

## Rollback Plan

If migration fails or causes issues:

```bash
# Restore from backup
rm -rf knowledge-new/
mv knowledge-backup-[date]/ knowledge/

# Clean up intake
rm -rf import-intake/raw/*
rm -rf import-intake/processing/*
rm -rf import-intake/ready/*
rm -rf import-intake/quarantine/*
```

---

## Post-Migration

### Update Documentation

1. Update SYSTEM-GUIDE.md with new knowledge paths
2. Update .cursor/rules/*.mdc with synthesis references
3. Create memories for synthesis loading

### Test AI Integration

```bash
# Test WorkspaceOS with new syntheses
# Ask it to create LinkedIn content
# Verify it loads correct syntheses
```

### Archive Old Structure

Once migration is verified successful:

```bash
# Move old knowledge/ to archive
mkdir -p projects/archive/
mv knowledge/ projects/archive/knowledge-v1-archived-$(date +%Y%m%d)/

# Rename knowledge-new/ to knowledge/
mv knowledge-new/ knowledge/
```

---

## Migration Script

For automated migration, create a script:

```bash
#!/bin/bash
# migrate-knowledge.sh

echo "Starting knowledge migration..."

# Backup
cp -r knowledge/ knowledge-backup-$(date +%Y%m%d)/

# Migrate selectively
cp knowledge/best-practices/*.md import-intake/raw/ 2>/dev/null
cp knowledge/expert-systems/*.md import-intake/raw/ 2>/dev/null
cp knowledge/foundational-research/*.md import-intake/raw/ 2>/dev/null
cp knowledge/methodologies/*.md import-intake/raw/ 2>/dev/null
cp knowledge/research/*.md import-intake/raw/ 2>/dev/null
cp knowledge/specialized/*.md import-intake/raw/ 2>/dev/null

# Run ingestion
./scripts/ingest-knowledge.sh

echo "Migration complete. Review results in knowledge-new/"
echo "Quarantined files (if any): import-intake/quarantine/"
```

---

## Support

If you encounter issues:

1. Check ingestion logs: `/logs/ingestion-history.log`
2. Review quarantine analysis files
3. Consult EXPERT-KNOWLEDGE-SYSTEM.md
4. Test with small batch first before full migration

