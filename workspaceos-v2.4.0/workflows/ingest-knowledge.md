---
type: workflow
status: active
created: 2025-10-30 23:25
updated: 2025-10-30 23:25
tags: [workflow, knowledge-management, research-intake, automation]
relations:
  - ../scripts/README.md
  - ./synthesize-content-pillar-research.md
  - ../.cursor/rules/file-organization.mdc
summary: "Workflow for ingesting research into knowledge-new/ - auto-classify or manual filing with context"
doc-type: system-context
---

# Workflow: Ingest Knowledge

## Trigger Phrases

**Voice:**
- "File this research"
- "Import this knowledge"
- "Add this to knowledge base"
- "Process this research document"

**Command:** `/ingest-knowledge`

---

## Purpose

File research documents into knowledge-new/ with proper classification. Choose between automated keyword-based classification or AI-driven contextual filing.

---

## Execution

### Step 1: Determine Filing Method

**Ask:** "Should I auto-classify or file with full context?"

**Option A: Auto-classify (fast, keyword-based)**
- Uses ingest-knowledge.sh script
- Keyword detection (LinkedIn, sales, AI, etc.)
- Files to knowledge-new/[pillar]/[subpillar]/
- Good for: Clear research topics, bulk imports

**Option B: Manual with context (intelligent, AI-driven)**
- AI reads content, understands business purpose
- Files based on actual relevance (not just keywords)
- Adds cross-references, updates READMEs
- Good for: Nuanced content, strategic documents

---

### Step 2A: Auto-Classify (If Chosen)

**Place file in:** `knowledge-intake/raw/[filename]`

**Run script:**
```bash
./scripts/ingest-knowledge.sh
```

**What happens:**
1. Script scans file for keywords
2. Classifies by pillar (content-strategy, sales-matrix, ai-workflows, etc.)
3. Determines sub-pillar (research/, frameworks/, etc.)
4. Moves to knowledge-new/[pillar]/[subpillar]/
5. Or quarantines if can't classify

**Output:**
- File location: knowledge-new/[pillar]/[subpillar]/[filename]
- Log entry: logs/ingestion-history.log

**If quarantined:**
- Check: knowledge-intake/quarantine/
- Manually review and file with context

---

### Step 2B: Manual Filing with Context (If Chosen)

**AI reads content and determines:**
1. What is this research about? (topic, domain)
2. Which pillar/sub-pillar is most relevant?
3. Is this for synthesis or direct use?
4. What existing research relates to this?

**AI files to appropriate location:**
- knowledge-new/[pillar]/research/ (if needs synthesis)
- knowledge-new/[pillar]/[subpillar]/ (if specific category)

**AI adds:**
- Proper frontmatter (type: research, tags, relations)
- Cross-references to related docs
- Updates pillar README if needed

---

### Step 3: Check Synthesis Status

**After filing, check if synthesis needs updating:**

```bash
./scripts/check-synthesis-health.sh [pillar]
```

**If synthesis flagged as stale:**
- Note: "Synthesis has 3+ new research docs since last update"
- Suggest: "Regenerate synthesis now or wait until more research accumulated?"

**If user wants to regenerate:**
- Run synthesis workflow (see Step 4)

**If user wants to wait:**
- Note in TODO: "Regenerate [pillar] synthesis when ready"

---

### Step 4: Optionally Regenerate Synthesis

**If synthesis needs updating:**

```bash
# Generate draft with voice preservation
./scripts/smart-synthesis-generator.py [pillar]

# Review diff
./scripts/approve-synthesis.sh [pillar]
```

**What this does:**
- Loads brand voice for tone
- Scans ALL research in pillar (including newly added)
- Creates draft _SYNTHESIS.md with citations
- Shows diff from current version
- User approves → becomes authoritative

**Result:** Synthesis updated with new research, ready for workflows to use

---

### Step 5: Audit Intake Status

**Periodically check what's been processed:**

```bash
./scripts/audit-knowledge-intake.sh
```

**Shows:**
- Files in raw/ (not yet processed)
- Files in quarantine/ (couldn't classify)
- Files incorporated (processed count)

**Use this to:**
- Find forgotten files in raw/
- Review quarantined files for manual processing
- Track knowledge intake velocity

---

## Key Principles

**Auto-classify when:**
- Clear topic (LinkedIn, sales, AI workflows)
- Bulk imports (10+ files)
- Speed matters over precision

**Manual filing when:**
- Nuanced content (might fit multiple pillars)
- Strategic importance (needs careful placement)
- Cross-pillar relevance (relates to multiple topics)

**Always check synthesis health:**
- After adding research
- Stale synthesis = workflows use outdated context
- Keep synthesis current for quality

---

## Context Loading

**Required:**
- ingest-knowledge.sh script (for auto-classify)
- check-synthesis-health.sh (for staleness check)
- file-organization.mdc (for manual filing decisions)

**Optional:**
- Existing research in pillar (for context)
- Related pillars (for cross-referencing)

---

## Output

**Primary:**
- Research filed in knowledge-new/[pillar]/
- Synthesis status checked
- Optional: Synthesis regenerated

**NO additional documents:**
- No import summary
- Just file + confirmation

---

## Integration with Other Workflows

**Flows into:**
- synthesize-content-pillar-research.md (regenerate synthesis)
- LinkedIn/content workflows (load updated synthesis)

**Flows from:**
- User finding new research
- Bulk knowledge imports

---

## Example Execution

```
User: "File this research on LinkedIn carousel design best practices"

Agent: "Should I auto-classify or file with full context?"

User: "Auto-classify"

Agent: [Saves to knowledge-intake/raw/carousel-design-best-practices.md]
       [Runs ingest-knowledge.sh]

"✅ Research auto-classified and filed

📁 Location: knowledge-new/content-strategy/social-media/linkedin/research/carousel-design-best-practices.md
🎯 Pillar: content-strategy → social-media → linkedin → research
🔍 Confidence: high (matched keywords: carousel, linkedin, design)

Checking synthesis status..."

[Runs check-synthesis-health.sh for content-strategy/social-media/linkedin]

"⚠️ LinkedIn synthesis has 1 new research doc since last update

Regenerate synthesis now? (Recommended after 3+ new docs, but can do now)"

User: "Wait until we have more research"

Agent: "Got it. Synthesis will be flagged for update after 2 more research docs.

Research filed and ready for use."
```

---

**Last Updated:** 2025-10-30  
**Status:** ACTIVE





