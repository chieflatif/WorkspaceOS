---
type: documentation
status: active
created: 2025-10-20
updated: 2025-10-20 19:34
tags: [expert-knowledge, architecture, knowledge-management]
relations: 
---

# Expert Knowledge System

## Overview

The Expert Knowledge System is a structured repository of domain expertise designed for maximum AI leverage. It enables you to build deep, authoritative knowledge repositories that AI agents can reference efficiently.

**Key Innovation:** Synthesis-first architecture where AI loads ONLY authoritative synthesis documents (not hundreds of research files), while maintaining full traceability to source materials.

---

## Architecture

### Three-Layer Design

```
1. INTAKE LAYER (/knowledge-intake/)
   ↓ Automatic analysis and classification
   
2. RESEARCH LAYER (/knowledge-new/[pillar]/research/)
   ↓ Synthesis generation
   
3. SYNTHESIS LAYER (/knowledge-new/[pillar]/_SYNTHESIS.md)
   ↓ AI agent loads this
```

### Content Pillars

Your knowledge universe organized into 6 core pillars:

1. **Personal Story** - Journey, experiences, authentic narrative
2. **Sales & GTM Technology** - Vendor landscape, 4000+ tools, tech chaos
3. **AI Literacy & Governance** - Coaching expertise, prompt engineering
4. **AI Workflows & Agents** - Custom GPTs, automation, agent builds
5. **Sales Matrix** - 7-stage pipeline + execution toolkit + skills
6. **Content Strategy** - Social media (LinkedIn/Instagram/TikTok), copywriting, brand voice

---

## Workflows

### Workflow 1: Adding New Knowledge

```bash
# 1. Drop document in intake
cp my-research.md import-intake/raw/

# 2. Run ingestion (automatic classification)
./scripts/ingest-knowledge.sh

# 3. Verify placement
# Document auto-filed to: knowledge-new/[pillar]/[subpillar]/research/

# 4. Generate synthesis (when ready)
./scripts/generate-synthesis.py [pillar-name]

# 5. Review and refine synthesis
# Edit: knowledge-new/[pillar]/_SYNTHESIS.md
```

### Workflow 2: Using Knowledge with AI

When you say: **"Create a LinkedIn post about prompt engineering"**

WorkspaceOS automatically loads:
1. `/knowledge-new/content-strategy/social-media/linkedin/_SYNTHESIS-LINKEDIN.md`
2. `/knowledge-new/ai-literacy-governance/prompt-engineering/_SYNTHESIS-PROMPT-ENGINEERING.md`
3. `/knowledge-new/content-strategy/brand-voice/_SYNTHESIS-BRAND-VOICE.md`
4. `/knowledge-new/personal-story/_SYNTHESIS.md`

**Total:** 4 synthesis files (NOT 47 research documents)

### Workflow 3: Building Domain Expertise

```bash
# Example: Building LinkedIn expertise

# Step 1: Gather research
# - Algorithm reports
# - Strategy guides
# - Case studies
# - Performance data

# Step 2: Drop all in intake
cp *.md import-intake/raw/

# Step 3: Ingest (auto-files to content-strategy/social-media/linkedin/research/)
./scripts/ingest-knowledge.sh

# Step 4: Generate synthesis
./scripts/generate-synthesis.py content-strategy/social-media/linkedin

# Step 5: Review synthesis
# Opens: knowledge-new/content-strategy/social-media/linkedin/_SYNTHESIS-LINKEDIN.md

# Step 6: Refine and add citations
# Edit synthesis to add inline citations like:
# "Median reach is down 65% [[1]](#source-1)"

# Step 7: Test with AI
# Ask WorkspaceOS to create LinkedIn content
```

---

## File Structure

### Synthesis File Template

Every `_SYNTHESIS.md` follows this structure:

```markdown
---
type: synthesis
domain: pillar/subpillar
status: draft | authoritative
version: 1.0.0
created: YYYY-MM-DD
updated: YYYY-MM-DD
sources:
  - research/document-1.md
  - research/document-2.md
relations:
  - ../related-pillar/_SYNTHESIS.md
tags: [relevant, tags]
summary: "One-sentence description"
---

# Topic (Synthesis)

## Overview
High-level summary

## Key Insights
Content with inline citations

Example: Median reach is down 65% [[1]](#source-1).

## Citations
<a id="source-1"></a>
**[1]** [Document Title](research/filename.md) - Details

## Related Knowledge
- [Related Synthesis](../other/_SYNTHESIS.md)
```

### Research File Guidelines

Research files should have frontmatter:

```yaml
---
type: research
source: Author/Organization
date: YYYY-MM-DD
tags: [relevant, tags]
summary: "Brief description"
---
```

---

## Ingestion System

### How Classification Works

The ingestion script analyzes document content using keyword detection:

**LinkedIn / Content Strategy:**
- Keywords: linkedin, algorithm, social media, content strategy, post, engagement, carousel, hook
- Auto-files to: `content-strategy/social-media/linkedin/research/`

**Sales & GTM Technology:**
- Keywords: sales tool, CRM, martech, vendor, tech stack, GTM
- Auto-files to: `sales-gtm-technology/[subfolder]/`

**AI Literacy & Governance:**
- Keywords: prompt engineering, AI literacy, governance, AI ethics
- Auto-files to: `ai-literacy-governance/[subfolder]/`

**AI Workflows & Agents:**
- Keywords: custom GPT, workflow, automation, agent, autonomous
- Auto-files to: `ai-workflows-agents/[subfolder]/`

**Sales Matrix:**
- Keywords: prospect, qualification, negotiation, sales stage, pipeline
- Auto-files to: `sales-matrix/pipeline-stages/[stage]/`

**Personal Story:**
- Keywords: personal, journey, story, experience, interview, reflection
- Auto-files to: `personal-story/[subfolder]/`

### Manual Review (Quarantine)

If classification fails, documents go to `import-intake/quarantine/` with an analysis report explaining why.

Manual steps:
1. Review document
2. Check `.analysis.txt` file
3. Manually move to correct location OR
4. Add more keywords and re-run ingestion

---

## Synthesis Generation

### Manual Synthesis (Current)

```bash
# Generate synthesis template with citations
./scripts/generate-synthesis.py [pillar-name]

# Review and manually refine
# The script creates structure; you add insights
```

### Future: AI-Powered Synthesis

Future enhancement will use LLM to:
1. Read all research documents
2. Extract key themes and insights
3. Generate authoritative synthesis with citations
4. Update version automatically

---

## Knowledge Graph

### Relations Field

Every document should link to related documents:

```yaml
relations:
  - ../parent-doc/_SYNTHESIS.md
  - ../../related-pillar/_SYNTHESIS.md
  - ./sibling-doc.md
```

### Cross-References

For insights that span multiple pillars, create cross-reference documents in:

```
/knowledge-new/_CROSS-REFERENCES/
├── personal-story-integration-map.md
└── pillar-interconnections.md
```

---

## Best Practices

### 1. Synthesis-First Thinking

- Synthesis is THE authoritative document
- Research accumulates underneath
- AI loads synthesis, not research
- Synthesis cites research with inline links

### 2. Version Control

- Bump version when major insights change
- Keep backup of old syntheses
- Document what changed in each version

### 3. Citation Standards

**Inline citations:**
```markdown
Median reach is down 65% [[1]](#source-1).
```

**Citation section:**
```markdown
<a id="source-1"></a>
**[1]** [Q3 Algorithm Report](research/q3-report.md) - Chris Donnelly, 318K posts
```

### 4. Regular Maintenance

- **Weekly:** Add new research via intake
- **Bi-weekly:** Regenerate syntheses for active pillars
- **Monthly:** Review knowledge graph integrity
- **Quarterly:** Archive outdated content

---

## Integration with WorkspaceOS

### .mdc Rules Integration

Update `.cursor/rules/*.mdc` files to reference synthesis paths:

```markdown
When creating LinkedIn content:
1. Load: /knowledge-new/content-strategy/social-media/linkedin/_SYNTHESIS-LINKEDIN.md
2. Load: /knowledge-new/content-strategy/brand-voice/_SYNTHESIS-BRAND-VOICE.md
3. Load: /knowledge-new/personal-story/_SYNTHESIS.md
```

### Memory Triggers

Create memories that activate synthesis loading:

```
"When creating LinkedIn posts, load LinkedIn synthesis, brand voice synthesis, and personal story synthesis"
```

---

## Scripts Reference

### Ingestion Script

```bash
# Process all files in raw/
./scripts/ingest-knowledge.sh

# Watch mode (continuous)
./scripts/ingest-knowledge.sh --watch
```

**What it does:**
1. Analyzes document content
2. Classifies by pillar/subpillar
3. Files in correct location
4. Logs ingestion history

### Synthesis Generator

```bash
# Generate specific pillar
./scripts/generate-synthesis.py [pillar-name]

# Generate all pillars
./scripts/generate-synthesis.py --all

# Examples
./scripts/generate-synthesis.py content-strategy
./scripts/generate-synthesis.py sales-matrix
```

**What it does:**
1. Finds all research in pillar
2. Generates synthesis template
3. Adds citations
4. Backs up old version
5. Creates new synthesis

---

## Troubleshooting

### Issue: Document went to quarantine

**Diagnosis:** Classification failed (no matching keywords)

**Solution:**
1. Check `quarantine/[filename].analysis.txt`
2. Add relevant keywords to document
3. OR manually move to correct location

### Issue: Wrong pillar classification

**Diagnosis:** Document has keywords from multiple pillars

**Solution:**
1. If primary pillar is wrong: Manually move
2. If spans multiple pillars: Create cross-reference
3. Update ingestion script keyword weights

### Issue: Synthesis missing citations

**Diagnosis:** Generated synthesis needs manual refinement

**Solution:**
1. Review research documents
2. Add inline citations: `[[1]](#source-1)`
3. Add citation details in Citations section

---

## Future Enhancements

### Phase 2: AI-Powered Synthesis
- LLM reads research and generates synthesis
- Automatic citation insertion
- Version diffing and change summaries

### Phase 3: Smart Cross-Referencing
- Automatic detection of related insights
- Cross-pillar connection suggestions
- Knowledge graph visualization

### Phase 4: Query Optimization
- AI determines which syntheses to load
- Context-aware synthesis selection
- Minimal token usage with maximum relevance

---

## Getting Started

### Quick Start (First Time Setup)

```bash
# 1. Verify structure exists
ls knowledge-new/
ls import-intake/

# 2. Drop your first research document
cp my-first-doc.md import-intake/raw/

# 3. Run ingestion
./scripts/ingest-knowledge.sh

# 4. Check where it filed
find knowledge-new/ -name "my-first-doc.md"

# 5. Add more documents to same pillar
# ...

# 6. Generate synthesis when ready
./scripts/generate-synthesis.py [pillar-name]

# 7. Review and refine
open knowledge-new/[pillar]/_SYNTHESIS.md

# 8. Test with WorkspaceOS
# Ask it to create content using your expertise
```

---

## Related Documentation

- [Knowledge Architecture README](../knowledge-new/README.md)
- [Import Intake System README](../knowledge-intake/README.md)
- [WorkspaceOS Core Documentation](../SYSTEM-GUIDE.md)

---

## Support

For questions or issues:
1. Check troubleshooting section above
2. Review example workflows
3. Examine existing syntheses for patterns
4. Consult ingestion logs: `/logs/ingestion-history.log`

