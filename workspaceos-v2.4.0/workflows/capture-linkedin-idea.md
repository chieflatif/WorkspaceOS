---
type: workflow
status: active
created: 2025-10-30 18:15
updated: 2025-10-30 18:15
tags: [workflow, linkedin, content-capture, idea-management]
relations:
  - ../knowledge-new/content-strategy/social-media/linkedin/CONTENT-CALENDAR.md
  - ../knowledge-new/content-strategy/social-media/linkedin/IDEAS/README.md
  - ./linkedin-weekly-planning.md
summary: "Workflow for capturing LinkedIn content ideas and filing them by pillar"
---

# Workflow: Capture LinkedIn Idea

## Trigger Phrases

**Explicit:**
- "I have a LinkedIn idea about..."
- "This would make a good post"
- "File this for LinkedIn"
- "Add to LinkedIn ideas"
- "Capture this idea: ..."

**Implicit:**
- User shares insight that could be LinkedIn content
- User mentions something worth posting about
- User discusses lessons learned or experiences

## Purpose

Quickly capture LinkedIn content ideas and file them in the correct pillar folder for future use. Ensures ideas don't get lost and are organized for weekly planning.

## Execution Steps

### Step 1: Identify Pillar

Ask user which content pillar this idea belongs to:

**Options:**
- **pillar-personal-story** - Personal journey, lessons, experiences, behind-the-scenes
- **pillar-ai-workflows** - AI automation, custom GPTs, workflow optimization, agent systems
- **pillar-sales-matrix** - B2B sales strategy, MEDDPICC, pipeline management, GTM execution
- **pillar-development** - System architecture, development philosophy, technical insights

**Prompt:**
"Which content pillar does this belong to? (personal-story / ai-workflows / sales-matrix / development)"

### Step 2: Determine Series vs. Standalone

Ask if this is part of a series or standalone post:

**If series:**
- Check if series exists in SERIES/ folder
- If exists: Add to that series
- If new: Ask if should create new series (needs 3+ post plan)

**If standalone:**
- Proceed to file in IDEAS/[pillar]/

### Step 3: Create Idea File

**File location:**
`knowledge-new/content-strategy/social-media/linkedin/IDEAS/[pillar]/[idea-name].md`

**File naming:**
- Use kebab-case
- Descriptive topic name
- Example: `ai-agent-architecture-insights.md`

**Frontmatter template:**
```yaml
---
type: content-idea
status: draft
created: YYYY-MM-DD HH:MM
updated: YYYY-MM-DD HH:MM
tags: [linkedin, [pillar], [post-type], idea]
pillar: [pillar-name]
post-type: [story/educational/hot-topic]
readiness: [draft/ready]
relations:
  - ../README.md
  - ../../CONTENT-CALENDAR.md
  - [related-research-if-applicable]
summary: "Brief description of the idea"
---
```

**Content structure:**
```markdown
# LinkedIn Idea: [Topic]

## Core Concept

[What is the main idea/insight/story?]

## Hook/Angle

[What makes this interesting? Why would someone stop scrolling?]

## Key Points

1. [First main point]
2. [Second main point]
3. [Third main point]

## Supporting Examples/Data

[Real examples, data, or stories that support the points]

## Call-to-Action

[What should reader do? Comment? Share? Download? Connect?]

## Potential Assets

[Carousel? Lead magnet? Video? What format would enhance this?]

## Notes

[Any additional context, research needed, or considerations]
```

### Step 4: Set Readiness Status

**Ask:** "Is this idea ready to turn into a post, or does it need development?"

**If READY:**
- Hook/angle is clear
- Supporting points defined
- Call-to-action identified
- Set frontmatter: `readiness: ready`

**If DRAFT:**
- Core concept exists but needs research
- Structure not yet defined
- Needs examples or data
- Set frontmatter: `readiness: draft`

### Step 5: Cross-Reference

**Link to relevant documents:**
- Pillar README: `../README.md`
- Content calendar: `../../CONTENT-CALENDAR.md`
- Related research: Link to RESEARCH/[topic]/ if applicable
- Related series: Link if part of series

**Update frontmatter relations field with these links**

### Step 6: Update Pillar README

Update `IDEAS/README.md` with new idea count:

**Find section:** "Current Inventory"

**Update counts:**
```markdown
**[Pillar] Ideas:** X ready, Y draft
**Total Ideas:** Z
```

### Step 7: Confirm with User

**Response format:**
```
✅ Captured: [Idea topic]
📁 Filed: IDEAS/[pillar]/[filename].md
🎯 Pillar: [pillar-name]
📊 Status: [ready/draft]
🔗 Cross-referenced to: [calendar, pillar README, research]

Available for weekly planning workflow.
```

## Context Loading

**Required context:**
- Content pillar definitions (IDEAS/README.md)
- Filing structure (IDEAS/ folders)
- Frontmatter standards (.cursor/rules/file-operations.mdc)

**Optional context:**
- Related research (if user mentions specific topic with research)
- Active series (if idea might fit existing series)

## Output

**Primary:**
- Idea file created in correct pillar folder
- Proper frontmatter with all required fields
- Cross-referenced to calendar and pillar README
- Readiness status set

**NO additional documents:**
- No summary of what was done
- No guide about the process
- Just the idea file + confirmation message

## Success Criteria

- ✅ Idea filed in correct pillar folder
- ✅ Frontmatter complete and valid
- ✅ Cross-references added (relations field)
- ✅ Pillar README updated with new count
- ✅ Readiness status accurately reflects completeness
- ✅ User knows where to find it for planning

## Integration with Other Workflows

**Flows into:**
- Weekly Content Planning (ideas available for selection)
- Weekly Posting Execution (ready ideas → posts)
- Content Calendar (idea inventory tracking)

**Triggered by:**
- Conversational mention of LinkedIn ideas
- User memory trigger ("capture-idea")
- Natural language about content concepts

## Example Execution

```
User: "I have a LinkedIn idea about how I built the Sales Matrix framework"

Agent: "Which content pillar? (personal-story / ai-workflows / sales-matrix / development)"

User: "Sales matrix"

Agent: "Is this part of a series or standalone post?"

User: "Standalone"

Agent: "Is this idea ready to turn into a post, or does it need development?"

User: "Ready - I know exactly what I want to say"

Agent: ✅ Captured: How I Built the Sales Matrix Framework
       📁 Filed: IDEAS/pillar-sales-matrix/building-sales-matrix-framework.md
       🎯 Pillar: sales-matrix
       📊 Status: ready
       🔗 Cross-referenced to: calendar, pillar README
       
       Available for weekly planning workflow.
```

---

**Last Updated:** 2025-10-30  
**Status:** ACTIVE  
**Tested:** Not yet tested in production
