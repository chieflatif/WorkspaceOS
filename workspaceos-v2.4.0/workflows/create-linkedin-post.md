---
type: workflow
status: active
created: 2025-10-30 18:35
updated: 2025-10-30 18:35
tags: [workflow, linkedin, single-post, on-demand-content]
relations:
  - ../knowledge-new/content-strategy/social-media/linkedin/CONTENT-CALENDAR.md
  - ../knowledge-new/content-strategy/social-media/linkedin/IDEAS/README.md
  - ./linkedin-weekly-posting-workflow.md
  - ./capture-linkedin-idea.md
summary: "Workflow for creating individual LinkedIn posts on-demand outside of weekly batch"
---

# Workflow: Create Individual LinkedIn Post

## Trigger Phrases

- "Create a LinkedIn post about..."
- "Draft post for Monday"
- "Write LinkedIn content on..."
- "Turn this idea into a post"
- "Post this now" (after capturing idea)

## Purpose

Create a single high-quality LinkedIn post on-demand when user needs content outside the weekly batch workflow. Useful for timely posts, urgent topics, or one-off content creation.

## Execution Steps

### Step 1: Determine Source

**Ask:** "Should I use an existing idea or create from scratch?"

**Option A: Use existing idea**
- User provides idea file path
- Or: Search IDEAS/ folder by topic
- Load idea file for content

**Option B: Create from scratch**
- User provides topic/concept now
- Skip to Step 2 (context loading)

**Option C: Just captured idea**
- Use idea from capture workflow just completed
- Load that idea file

---

### Step 2: Load Context & Voice

**Load these contexts (same as weekly workflow):**

**Brand Voice:**
- `personal-context/communication/pipeline-rebel-brand-voice.md`
- `personal-context/communication/latif-communication-style.md`

**LinkedIn Expert Criteria:**
- `knowledge-new/content-strategy/social-media/linkedin/expert-systems/TIER-2-POSTING-SYSTEM/YOUR-LINKEDIN-POSTING-SYSTEM.md`
- `knowledge-new/content-strategy/social-media/linkedin/expert-systems/TIER-3-EXAMPLES-LIBRARY/POST-EXAMPLES-ANNOTATED.md`

**LinkedIn Algorithm Strategy:**
- `knowledge-new/content-strategy/social-media/linkedin/RESEARCH/linkedin-algorithm/` (latest synthesis)

**Content Pillar Research:**
- Load relevant RESEARCH/ for the post's topic/pillar

---

### Step 3: Determine Post Type & Pillar

**Ask:** "What type of post is this?"

**Options:**
- **Story** (personal journey, lessons, experiences)
- **Educational** (how-to, frameworks, insights)
- **Hot-topic** (trending, timely, current events)
- **Video script** (avatar video content)

**Ask:** "Which content pillar?"
- personal-story
- ai-workflows
- sales-matrix
- development

---

### Step 4: Create Post

**File location decision:**

**If posting immediately:**
`knowledge-new/content-strategy/social-media/linkedin/POSTED/YYYY-MM/YYYY-MM-DD-[post-type]-[topic].md`

**If scheduling for later:**
`knowledge-new/content-strategy/social-media/linkedin/SCHEDULED/YYYY-MM-DD-[post-type]-[topic].md`

**If drafting for review:**
`knowledge-new/content-strategy/social-media/linkedin/IDEAS/[pillar]/[topic].md`
(Keep in IDEAS until ready)

**Frontmatter:**
```yaml
---
type: linkedin-post
status: [ready/posted/draft]
created: YYYY-MM-DD HH:MM
updated: YYYY-MM-DD HH:MM
tags: [linkedin, [pillar], [post-type]]
pillar: [pillar-name]
post-type: [story/educational/hot-topic/video]
post-date: YYYY-MM-DD (if known)
relations:
  - ../../CONTENT-CALENDAR.md
  - ../../IDEAS/[pillar]/[original-idea-if-exists].md
  - ../../expert-systems/README.md
summary: "[Brief post description]"
---
```

**Post structure (≤400 lines - user document):**

```markdown
# [Compelling Hook - First Line]

[Opening hook that stops scroll - 1-2 lines]

[Blank line]

[Body paragraph 1 - develops hook]

[Body paragraph 2 - key insight/example]

[Body paragraph 3 - supporting point/data]

[Blank line]

[Transition/reframe]

[Body paragraph 4 - deeper insight]

[Body paragraph 5 - application/implication]

[Blank line]

[Call-to-action question or statement]

---

## First Comment

**Post this 2-3 minutes after publishing:**

[Compelling follow-up that encourages responses]

[Question or invitation to share experience]

[Tag relevant people if appropriate]

---

## Optimization Notes

**Hook pattern:** [which pattern used - from expert examples]
**Psychological trigger:** [curiosity/emotion/value]
**Target audience:** [who this resonates with]
**Engagement driver:** [what makes them comment]
**Algorithm considerations:** [first-hour engagement focus]

---

## Optional Assets

**Carousel:** [Yes/No - if yes, outline slide structure]
**Lead magnet:** [Yes/No - if yes, describe resource]
**Video:** [Yes/No - if script needed, create separately]
```

**Quality standards:**
- Maximum 400 lines (user will read once and post)
- Hook from proven patterns library
- Psychological triggers embedded
- Personal brand voice throughout
- Algorithm-optimized for engagement
- Clear CTA for comments

---

### Step 5: Create First Comment

**Include in same file** (see structure above) or create separate if user prefers.

**Purpose:** Drive engagement in first hour (algorithm boost)

**Structure:**
- Extends post topic
- Asks thought-provoking question
- Invites personal experience sharing
- Tags 1-2 relevant connections (optional)

---

### Step 6: Optional Assets

**If educational or hot-topic post:**

**Ask:** "Should I create a carousel or lead magnet for this?"

**If yes to carousel:**
Create outline:
- Slide 1: Title/hook
- Slides 2-8: Key points
- Slide 9: CTA
- Design notes

**If yes to lead magnet:**
Create resource plan:
- One-pager template
- Checklist
- Framework diagram
- Downloadable asset structure

---

### Step 7: File & Update Calendar

**If posting now:**
- File in POSTED/YYYY-MM/
- Update CONTENT-CALENDAR.md with ad-hoc post note

**If scheduling:**
- File in SCHEDULED/[date]/
- Update CONTENT-CALENDAR.md with scheduled post

**If idea file was used:**
- Update idea status: `status: posted`
- Add note: "Posted on [date]"
- Link to posted version in relations

---

### Step 8: Confirm Completion

**Response format (conversational):**

```
✅ Post created: [Topic]

📝 Type: [post-type]
🎯 Pillar: [pillar]
📁 Filed: [file-path]

Includes:
- Optimized hook (proven pattern)
- Psychological triggers
- First comment (post 2-3 min after)
[- Carousel outline (if created)]
[- Lead magnet plan (if created)]

Ready to publish!
```

## Context Loading Summary

**Required contexts (same as weekly workflow):**
1. Brand voice
2. Expert criteria
3. Algorithm strategy
4. Pillar research (if applicable)

**Result:** Single post has same world-class quality as weekly batch

## Output

**Primary:**
- Single post file (≤400 lines)
- First comment included
- Optional assets (carousel/lead magnet outlines)

**Updated:**
- CONTENT-CALENDAR.md (if scheduling or posting)
- Idea file (if idea was source - status update)

**NO additional documents:**
- No creation summary
- No process guide
- Just the post + confirmation

## Success Criteria

- ✅ Post created with brand voice
- ✅ Expert criteria applied (hook, psychology, engagement)
- ✅ Algorithm-optimized
- ✅ First comment included
- ✅ Filed in correct location (POSTED/SCHEDULED/IDEAS)
- ✅ Calendar updated (if appropriate)
- ✅ Maximum 400 lines (user doc length limit)

## Quality Guarantee

Uses same context loading as weekly workflow:
- Brand voice → Andy's authentic style
- Expert criteria → Proven hook patterns
- Algorithm research → Engagement-optimized
- Pillar research → Domain expertise

**Result:** Individual posts are world-class quality, no iteration needed

## Edge Cases

**Timely/urgent post:**
- Skip planning, create immediately
- File in POSTED/ or current week SCHEDULED/
- Note in calendar as ad-hoc post

**Experimenting with new format:**
- Note experimental nature in post
- Track performance separately
- Learn for future posts

**User wants iteration:**
- Create initial draft
- Get feedback
- Refine before final version
- Keep in IDEAS/ until approved

**Multiple related posts:**
- Suggest creating series instead
- Link to series workflow

## Integration with Other Workflows

**Flows from:**
- Capture Idea workflow (turn captured idea into post)
- Ad-hoc user request (timely topic)

**Related to:**
- Weekly Posting workflow (same quality standards, single execution)

**Flows into:**
- Publishing (user posts content)
- Performance tracking (after posted)

## Example Execution

```
User: "Create a LinkedIn post about the MEDDPICC qualification framework"

Agent: "Should I use an existing idea or create from scratch?"

User: "From scratch"

Agent: "What type of post is this? (story/educational/hot-topic/video)"

User: "Educational"

Agent: "Which pillar? (personal-story/ai-workflows/sales-matrix/development)"

User: "Sales-matrix"

Agent: [Loads brand voice, expert criteria, algorithm strategy, sales-matrix research]
       [Creates post with proven hook pattern, psychological triggers, brand voice]
       [Creates first comment]
       [Asks about carousel]
       
User: "Yes, create a carousel outline"

Agent: [Creates carousel outline with MEDDPICC framework slides]

"✅ Post created: MEDDPICC Qualification Framework Deep Dive

📝 Type: educational
🎯 Pillar: sales-matrix
📁 Filed: POSTED/2025-10/2025-10-30-educational-meddpicc-framework.md

Includes:
- Optimized hook (pattern: contrarian insight)
- Psychological triggers (curiosity + value)
- First comment (asks for qualification horror stories)
- Carousel outline (8 slides - framework breakdown)

Ready to publish!"
```

---

**Last Updated:** 2025-10-30  
**Status:** ACTIVE  
**Tested:** Not yet tested in production  
**Estimated Execution Time:** 8-12 minutes per post







