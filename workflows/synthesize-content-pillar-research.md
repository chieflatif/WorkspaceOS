---
type: workflow
status: active
created: 2025-10-30 18:40
updated: 2025-10-30 18:40
tags: [workflow, research-synthesis, knowledge-management, linkedin]
relations:
  - ../knowledge-new/content-strategy/social-media/linkedin/RESEARCH/README.md
  - ../knowledge-new/content-strategy/social-media/linkedin/CONTENT-CALENDAR.md
  - ./linkedin-weekly-posting-workflow.md
summary: "Workflow for filing new LinkedIn research and creating/updating synthesis summaries"
---

# Workflow: Synthesize Content Pillar Research

## Trigger Phrases

- "New LinkedIn research on..."
- "Synthesize algorithm research"
- "Update pillar summary"
- "File this research about..."
- "Add to LinkedIn knowledge base"

## Purpose

File new LinkedIn research in the correct topic folder and create/update SYNTHESIS.md files that the posting workflows use. Ensures research is discoverable and actionable when creating content.

## Execution Steps

### Step 1: Identify Research Topic

**Ask:** "What topic does this research cover?"

**Common topics:**
- **linkedin-algorithm** (how algorithm works, posting optimization)
- **engagement-psychology** (hooks, persuasion, content psychology)
- **carousel-design** (visual content best practices)
- **video-optimization** (video content strategy)
- **lead-magnet-conversion** (downloadable resources)
- **linkedin-seo** (search and discoverability)
- **newsletter-growth** (LinkedIn newsletter strategies)
- **personal-brand-positioning** (thought leadership, authority)

**If new topic:**
- Create new subfolder in RESEARCH/
- Initialize with README and SYNTHESIS.md

---

### Step 2: File Research Document

**File location:**
`knowledge-new/content-strategy/social-media/linkedin/RESEARCH/[topic]/[research-name].md`

**File naming:**
- Descriptive topic name
- Include source/date if relevant
- Example: `q4-2025-linkedin-algorithm-update.md`

**Frontmatter:**
```yaml
---
type: research
status: active
created: YYYY-MM-DD HH:MM
updated: YYYY-MM-DD HH:MM
tags: [linkedin, research, [topic]]
research-topic: [topic]
source: [where this research came from]
currency: [current/foundational/outdated]
relations:
  - ../README.md
  - ./SYNTHESIS.md
  - ../../CONTENT-CALENDAR.md
summary: "Brief description of research findings"
---
```

**Content structure:**
- Keep full research document (detailed)
- System will NOT load this directly (too long)
- System loads SYNTHESIS.md instead
- This is reference material for deep dives

---

### Step 3: Create/Update SYNTHESIS.md

**File:** `knowledge-new/content-strategy/social-media/linkedin/RESEARCH/[topic]/SYNTHESIS.md`

**Purpose:** System-readable summary that posting workflows load for context

**Automated synthesis available:**
```bash
./scripts/smart-synthesis-generator.py content-strategy/social-media/linkedin
```

**What this script does:**
- Loads brand voice for tone preservation
- Scans all research docs in pillar
- Creates draft _SYNTHESIS.md with citations
- Enforces quality metrics (voice similarity, length, citation density)
- Shows diff from current version
- Awaits approval via approve-synthesis.sh

**Automated workflow (recommended):**
```bash
# Generate draft with voice preservation + quality metrics
./scripts/smart-synthesis-generator.py content-strategy/social-media/linkedin

# Review diff and approve
./scripts/approve-synthesis.sh content-strategy/social-media/linkedin
```

**What automation provides:**
- Brand voice preservation (loads personal-context/communication/)
- Quality enforcement (citation density, voice similarity)
- Incremental updates (only adds NEW research)
- Professional approval workflow (diff review)

**Manual synthesis (if automation not suitable):**

**Frontmatter:**
```yaml
---
type: synthesis
status: active
created: YYYY-MM-DD HH:MM
updated: YYYY-MM-DD HH:MM
tags: [linkedin, research-synthesis, [topic], system-context]
doc-type: system-context
research-topic: [topic]
currency: current
relations:
  - ../README.md
  - ../../CONTENT-CALENDAR.md
  - ../../expert-systems/README.md
  - [links-to-research-documents-in-this-folder]
summary: "Synthesis of [topic] research for use by posting workflows"
---
```

**Content structure (≤600 lines - system document):**

```markdown
# Synthesis: [Topic]

**Last Updated:** YYYY-MM-DD  
**Currency:** Current (Q4 2025)  
**Research Sources:** [Number] documents synthesized

---

## Current Best Practices

[What to do RIGHT NOW based on latest research]

### Key Recommendation 1
[Specific actionable guidance]

### Key Recommendation 2
[Specific actionable guidance]

### Key Recommendation 3
[Specific actionable guidance]

---

## Critical Insights

### Insight 1: [Headline]
**What we learned:** [Finding]
**Why it matters:** [Implication]
**How to apply:** [Tactical action]

### Insight 2: [Headline]
**What we learned:** [Finding]
**Why it matters:** [Implication]
**How to apply:** [Tactical action]

### Insight 3: [Headline]
**What we learned:** [Finding]
**Why it matters:** [Implication]
**How to apply:** [Tactical action]

---

## Tactical Applications

### For Story Posts
[How to apply this research to personal story content]

### For Educational Posts
[How to apply this research to educational content]

### For Hot-Topic Posts
[How to apply this research to trending content]

### For Avatar Videos
[How to apply this research to video content]

---

## What Changed (vs. Previous Research)

[What's different from older findings]
[What's still true from foundational research]
[What's no longer accurate]

---

## Red Flags / Avoid

**Don't do this:**
- [Practice that research shows doesn't work]
- [Common mistake to avoid]
- [Outdated tactic]

**Why:**
[Explanation of why to avoid]

---

## Research Documents

This synthesis is based on:
- [research-doc-1.md](./research-doc-1.md) - [Brief description]
- [research-doc-2.md](./research-doc-2.md) - [Brief description]
- [research-doc-3.md](./research-doc-3.md) - [Brief description]

---

## Next Research Needed

[Gaps in current knowledge]
[Questions to investigate]
[Topics to explore further]
```

**Quality standards:**
- Maximum 600 lines (system document)
- Actionable and specific (not theoretical)
- Clear "what to do" guidance
- Organized for quick scanning
- Cross-referenced to research sources

---

### Step 4: Cross-Reference to Related Topics

**Link to:**
- Other RESEARCH/ topics (if related)
- Expert systems (if impacts posting guidelines)
- Content pillars (if specific to pillar)

**Update frontmatter relations in:**
- New research document
- SYNTHESIS.md
- Related synthesis files (if connected topics)

---

### Step 5: Update RESEARCH/README.md

**Find topic section** in RESEARCH/README.md

**Update:**
```markdown
### [topic]/
**Focus:** [Topic description]

**Current Research:**
- [new-research-doc.md]
- [existing-doc-1.md]
- [existing-doc-2.md]

**Key Insights:**
- [Top 3-5 insights from synthesis]

**Status:** CURRENT (Last updated: YYYY-MM-DD)
```

---

### Step 6: Flag for Workflow Integration

**If this research impacts posting workflows:**

Identify which workflows should load this synthesis:
- Weekly Posting Workflow (loads algorithm + engagement synthesis)
- Single Post Workflow (loads algorithm + engagement synthesis)
- Video Script Workflow (loads video-optimization synthesis)

**Note:** No workflow code changes needed - they auto-load relevant RESEARCH/ synthesis files by topic

---

### Step 7: Confirm Completion

**Response format (conversational):**

```
✅ Research filed and synthesized: [Topic]

📁 Research: RESEARCH/[topic]/[research-file].md
📊 Synthesis: RESEARCH/[topic]/SYNTHESIS.md
🎯 Topic: [topic]
💡 Key insights: [3-5 top findings]

This will be loaded automatically by posting workflows.

[If new best practices identified:]
⚠️ Note: This research suggests changing [X practice]. 
   Should I update expert-systems/ to reflect this?
```

## Context Loading

**Required:**
- Research document content (what user provides or links to)
- Existing SYNTHESIS.md (if updating, not creating)
- Existing research in topic folder (for comprehensive synthesis)

**Optional:**
- Related research topics (for cross-referencing)
- Expert systems (to check if updates needed)

## Output

**Primary:**
- Research document filed in RESEARCH/[topic]/
- SYNTHESIS.md created or updated
- RESEARCH/README.md updated

**NO additional documents:**
- No summary of synthesis process
- No guide about research filing
- Just research + synthesis + confirmation

## Success Criteria

- ✅ Research filed in correct topic folder
- ✅ SYNTHESIS.md created/updated (≤600 lines)
- ✅ Actionable insights extracted
- ✅ Tactical applications identified
- ✅ Cross-referenced to related topics
- ✅ RESEARCH/README.md updated
- ✅ Workflows will auto-load synthesis when creating content

## Quality Standards for Synthesis

**Synthesis documents must:**
- Provide clear "what to do now" guidance
- Include tactical applications by post type
- Identify what changed vs. previous research
- Flag practices to avoid
- Stay under 600 lines (system context limit)
- Be scannable (headers, bullets, structure)

**Synthesis documents are NOT:**
- Full research reports (that's the source docs)
- Theoretical explorations (tactical only)
- User-facing guides (system context for workflows)

## Edge Cases

**Research conflicts with current practice:**
- Flag conflict clearly in synthesis
- Suggest updating expert-systems/ or posting strategy
- Get user confirmation before changing approach

**Research is outdated:**
- Mark as `currency: outdated` in frontmatter
- Create SYNTHESIS if still foundational
- Note what's no longer accurate

**Research fits multiple topics:**
- File in primary topic
- Cross-reference from other topic folders
- Mention in both synthesis files

**Topic doesn't exist yet:**
- Create new topic folder
- Initialize README
- Create first SYNTHESIS.md
- Update main RESEARCH/README.md with new topic

## Integration with Other Workflows

**Used by:**
- Weekly Posting Workflow (loads synthesis for context)
- Single Post Workflow (loads synthesis for context)
- Any content creation (synthesis provides research-backed guidance)

**Flows from:**
- User finding/sharing new research
- Algorithm updates
- Industry insights
- Experimentation results

**Ensures:**
- All content created is research-informed
- Best practices stay current
- Workflows have world-class context

## Example Execution

```
User: "New LinkedIn research on Q4 2025 algorithm changes - carousel posts getting 3x more reach than text-only"

Agent: "What topic does this research cover?"

User: "Algorithm"

Agent: [Files research doc]
       [Updates linkedin-algorithm/SYNTHESIS.md]
       [Adds new insight: "Carousel posts favored in Q4 2025"]
       [Updates tactical applications for educational posts]
       [Flags change in best practices]

"✅ Research filed and synthesized: LinkedIn Algorithm Q4 2025

📁 Research: RESEARCH/linkedin-algorithm/q4-2025-algorithm-update.md
📊 Synthesis: RESEARCH/linkedin-algorithm/SYNTHESIS.md (updated)
🎯 Topic: linkedin-algorithm
💡 Key insights: 
   - Carousel posts getting 3x reach vs. text-only
   - Video content prioritized in feed
   - First-hour engagement more critical than ever

This will be loaded automatically by posting workflows.

⚠️ Note: This research suggests prioritizing carousel format for educational posts. 
   Should I update weekly posting workflow to default to carousels for educational content?"
```

---

**Last Updated:** 2025-10-30  
**Status:** ACTIVE  
**Tested:** Not yet tested in production



