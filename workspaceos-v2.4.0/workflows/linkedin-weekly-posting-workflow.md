---
type: workflow
status: active
created: 2025-10-30 18:25
updated: 2025-10-30 18:25
tags: [workflow, linkedin, weekly-execution, content-creation, batch-processing]
relations:
  - ../knowledge-new/content-strategy/social-media/linkedin/CONTENT-CALENDAR.md
  - ../knowledge-new/content-strategy/social-media/linkedin/SCHEDULED/README.md
  - ../knowledge-new/content-strategy/social-media/linkedin/expert-systems/README.md
  - ./linkedin-weekly-planning.md
summary: "Workflow for creating complete weekly LinkedIn content package: posts, scripts, comments, carousels, lead magnets in single execution"
---

# Workflow: Weekly LinkedIn Posting Execution

## Trigger Phrases

- "Create this week's LinkedIn posts"
- "Execute weekly content"
- "Get posts ready for this week"
- "Generate this week's LinkedIn package"
- "Build out this week's content"

## Purpose

Create complete content package for the week in a single execution: all business posts, avatar video scripts, first comments, carousels, and lead magnets. Result is world-class content ready to publish, taking 20-30 minutes instead of 1 hour per post.

## Prerequisites

**Required:** Week must be planned (assignments in CONTENT-CALENDAR.md)

**If not planned:**
- Run Weekly Planning Workflow first
- Or: Prompt user to select ideas now before proceeding

## Execution Steps

### Step 1: Load Context & Assignments

**Load Content Calendar:**
`knowledge-new/content-strategy/social-media/linkedin/CONTENT-CALENDAR.md`

**Extract this week's assignments:**
- Monday topic + idea file
- Wednesday topic + idea file
- Friday topic + idea file
- Tuesday video topic
- Thursday video topic

**If no assignments:** 
→ Stop, run Weekly Planning Workflow first

---

### Step 2: Load Quality Standards & Voice

**Load these contexts (critical for world-class output):**

**Brand Voice:**
- `personal-context/communication/pipeline-rebel-brand-voice.md`
- `personal-context/communication/latif-communication-style.md`
- User's specific voice patterns, tone, style

**LinkedIn Expert Criteria:**
- `knowledge-new/content-strategy/social-media/linkedin/expert-systems/TIER-2-POSTING-SYSTEM/YOUR-LINKEDIN-POSTING-SYSTEM.md`
- World-class post structure, hooks, psychology
- `knowledge-new/content-strategy/social-media/linkedin/expert-systems/TIER-3-EXAMPLES-LIBRARY/POST-EXAMPLES-ANNOTATED.md`
- Proven patterns and examples

**LinkedIn Algorithm Strategy:**
- `knowledge-new/content-strategy/social-media/linkedin/RESEARCH/linkedin-algorithm/SYNTHESIS.md`
- Posting optimization, engagement tactics

**Engagement Psychology:**
- `knowledge-new/content-strategy/social-media/linkedin/RESEARCH/engagement-psychology/SYNTHESIS.md`
- Hooks, psychological triggers, CTA patterns

**Content Pillar Research:**
- Load relevant RESEARCH/ synthesis for each post's pillar
- Example: Sales Matrix post → Load sales-matrix research

**Before loading synthesis:**
```bash
# Check if synthesis is stale (3+ new research docs)
./scripts/check-synthesis-health.sh
```

**If synthesis stale:**
- Suggest: "LinkedIn algorithm synthesis has 3+ new research docs. Regenerate?"
- If yes: Run smart-synthesis-generator.py before proceeding

**Result:** System has complete, CURRENT context for creating world-class posts without iteration

---

### Step 3: Create Week Folder

**Create folder:**
`knowledge-new/content-strategy/social-media/linkedin/SCHEDULED/week-of-YYYY-MM-DD/`

**Date format:** Week-starting Monday (e.g., week-of-2025-11-04)

---

### Step 4: Create Business Posts (3x)

**For EACH business post (Monday/Wednesday/Friday):**

#### 4a. Load Idea File
- Read assigned idea from IDEAS/[pillar]/[filename].md
- Extract: core concept, hook, key points, examples, CTA

#### 4b. Generate Post

**Document:** `week-of-[date]/[day]-[post-type]-[topic].md`

**Frontmatter:**
```yaml
---
type: linkedin-post
status: ready
created: YYYY-MM-DD HH:MM
updated: YYYY-MM-DD HH:MM
tags: [linkedin, [pillar], [post-type], scheduled]
pillar: [pillar-name]
post-type: [story/educational/hot-topic]
scheduled-date: YYYY-MM-DD
relations:
  - ../README.md
  - ../../CONTENT-CALENDAR.md
  - ../../IDEAS/[pillar]/[original-idea-file].md
summary: "[Brief post description]"
---
```

**Post structure (using expert criteria):**

```markdown
# [Compelling Hook - First Line]

[Opening hook that stops scroll - 1-2 lines]

[Blank line for readability]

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

**Optimization Notes:**
- Hook pattern: [which pattern used]
- Psychological trigger: [what emotion/curiosity triggered]
- Target audience: [who this is for]
- Engagement driver: [what should make them comment]
```

**Quality standards:**
- 200-300 lines maximum (user will read once)
- Hook uses proven pattern (from expert examples)
- Psychological triggers (from engagement research)
- Personal voice (from brand voice docs)
- Algorithm-optimized (from research synthesis)
- Clear CTA for comments

#### 4c. Generate First Comment

**Document:** `week-of-[date]/[day]-first-comment.md`

**Purpose:** Drive engagement in first hour (algorithm boost)

**Structure:**
```markdown
# First Comment: [Day] Post

**Timing:** Post this 2-3 minutes after publishing

**Comment text:**

[Compelling follow-up that encourages responses]

[Question or invitation to share experience]

[Tag relevant people if appropriate]

---

**Strategy:**
- Encourages thoughtful comments (not just "great post!")
- Extends conversation
- Tags 1-2 relevant connections (optional)
```

#### 4d. Create Visual Assets (If Appropriate)

**Carousel for educational posts:**

Create: `week-of-[date]/[day]-carousel-plan.md`

Include:
- Slide 1: Title/hook
- Slides 2-8: Key points (one per slide)
- Slide 9: CTA
- Design notes (colors, fonts, branding)

**Lead magnet for educational/hot-topic:**

Create: `week-of-[date]/[day]-lead-magnet.md`

Include:
- One-pager template
- Checklist
- Framework diagram
- Cheat sheet
- Download link/instructions

---

### Step 5: Create Avatar Video Scripts (2x)

**For EACH video (Tuesday/Thursday):**

#### 5a. Determine Topic

**From assignments or default patterns:**
- Use post topics from Mon/Wed/Fri in video format
- Quick tips related to content pillars
- Q&A responses
- Behind-the-scenes insights

#### 5b. Generate Video Script

**Document:** `week-of-[date]/[day]-avatar-video-script.md`

**Frontmatter:**
```yaml
---
type: video-script
status: ready
created: YYYY-MM-DD HH:MM
updated: YYYY-MM-DD HH:MM
tags: [linkedin, avatar-video, scheduled]
scheduled-date: YYYY-MM-DD
relations:
  - ../README.md
  - ../../CONTENT-CALENDAR.md
summary: "[Video topic]"
---
```

**Script structure:**

```markdown
# Avatar Video: [Topic]

## Video Specs
- **Duration:** 60-90 seconds
- **Format:** Talking head (Andy avatar)
- **Hook Duration:** First 3 seconds

---

## Script

**[HOOK - First 3 seconds]**
[Attention-grabbing opening line - visual + audio]

**[SETUP - 10 seconds]**
[Frame the problem/topic/question]

**[MAIN CONTENT - 40-60 seconds]**
[Core insight/tip/story - 3 main points]

Point 1: [First key point]

Point 2: [Second key point]

Point 3: [Third key point]

**[CTA - 5-10 seconds]**
[What to do next - comment, connect, download, etc.]

---

## Visual Notes
- [Key visual elements to show]
- [Text overlays if needed]
- [B-roll or screen recordings if applicable]

## Talking Points (Backup)
- [Alternative phrasing for point 1]
- [Alternative phrasing for point 2]
- [Alternative phrasing for point 3]
```

**Quality standards:**
- Andy's natural speaking voice/style
- Conversational, not scripted-sounding
- Clear value in first 10 seconds
- Encourages engagement at end

#### 5c. Generate First Comment for Video

**Document:** `week-of-[date]/[day]-video-first-comment.md`

Same structure as business post comments.

---

### Step 6: Create Week Package README

**Document:** `week-of-[date]/README.md`

**Purpose:** Navigate all assets for the week

**Frontmatter:**
```yaml
---
type: guide
status: ready
created: YYYY-MM-DD HH:MM
updated: YYYY-MM-DD HH:MM
tags: [linkedin, weekly-package, scheduled]
week-of: YYYY-MM-DD
relations:
  - ../README.md
  - ../../CONTENT-CALENDAR.md
summary: "Complete LinkedIn content package for week of [date]"
---
```

**Contents:**

```markdown
# LinkedIn Content Package: Week of [Date]

## Overview

**Status:** Ready to publish
**Created:** [Date]
**Posts:** 5 total (3 business + 2 videos)

---

## Publishing Schedule

### Monday, [Date] - STORY POST
📝 **Post:** [monday-story-topic.md](./monday-story-topic.md)
💬 **First Comment:** [monday-first-comment.md](./monday-first-comment.md)
📊 **Status:** ⚪ Not Posted

**Topic:** [Story topic]
**Pillar:** personal-story
**Key Message:** [Brief summary]

---

### Tuesday, [Date] - AVATAR VIDEO
🎥 **Script:** [tuesday-avatar-video-script.md](./tuesday-avatar-video-script.md)
💬 **First Comment:** [tuesday-video-first-comment.md](./tuesday-video-first-comment.md)
📊 **Status:** ⚪ Not Posted

**Topic:** [Video topic]
**Duration:** 60-90 seconds
**Key Message:** [Brief summary]

---

### Wednesday, [Date] - EDUCATIONAL POST
📝 **Post:** [wednesday-educational-topic.md](./wednesday-educational-topic.md)
💬 **First Comment:** [wednesday-first-comment.md](./wednesday-first-comment.md)
🎨 **Carousel:** [wednesday-carousel-plan.md](./wednesday-carousel-plan.md) *(if applicable)*
📥 **Lead Magnet:** [wednesday-lead-magnet.md](./wednesday-lead-magnet.md) *(if applicable)*
📊 **Status:** ⚪ Not Posted

**Topic:** [Educational topic]
**Pillar:** [ai-workflows/sales-matrix/development]
**Key Message:** [Brief summary]

---

### Thursday, [Date] - AVATAR VIDEO
🎥 **Script:** [thursday-avatar-video-script.md](./thursday-avatar-video-script.md)
💬 **First Comment:** [thursday-video-first-comment.md](./thursday-video-first-comment.md)
📊 **Status:** ⚪ Not Posted

**Topic:** [Video topic]
**Duration:** 60-90 seconds
**Key Message:** [Brief summary]

---

### Friday, [Date] - HOT-TOPIC POST
📝 **Post:** [friday-hot-topic-topic.md](./friday-hot-topic-topic.md)
💬 **First Comment:** [friday-first-comment.md](./friday-first-comment.md)
📥 **Lead Magnet:** [friday-lead-magnet.md](./friday-lead-magnet.md) *(if applicable)*
📊 **Status:** ⚪ Not Posted

**Topic:** [Hot-topic]
**Pillar:** [pillar]
**Key Message:** [Brief summary]

---

## Quality Checklist

Before publishing, verify:
- ✅ All posts use brand voice (Pipeline Rebel style)
- ✅ Hooks use proven patterns (from expert library)
- ✅ Psychological triggers included (curiosity/emotion/value)
- ✅ CTAs drive meaningful comments (not just "great post!")
- ✅ Algorithm-optimized (first hour engagement focus)
- ✅ Video scripts sound natural (Andy's voice)
- ✅ First comments ready to post 2-3 min after

---

## Publishing Instructions

1. **Post content** (morning, optimal time per algorithm research)
2. **Wait 2-3 minutes**
3. **Post first comment** (drives early engagement)
4. **Monitor first hour** (respond to comments quickly)
5. **Update status** in this README (⚪ → ✅)
6. **Move to POSTED/** after publishing

---

**Next Week:** [Link to next week's package if created]
**Content Calendar:** [../../CONTENT-CALENDAR.md](../../CONTENT-CALENDAR.md)
```

---

### Step 7: Update Content Calendar

**Update CONTENT-CALENDAR.md:**

For each assigned post:
- Change status from 🟡 (assigned) → 🟢 (ready)
- Add link to week package: `SCHEDULED/week-of-[date]/[file].md`

---

### Step 8: Confirm Completion

**Response format (conversational, NOT a document):**

```
✅ Week of [date] content package complete!

Created:
📝 3 business posts (Monday/Wednesday/Friday)
🎥 2 avatar video scripts (Tuesday/Thursday)
💬 5 first comments
🎨 [X] carousels
📥 [X] lead magnets

📁 All filed in: SCHEDULED/week-of-[date]/

Quality guarantee:
- Brand voice: Pipeline Rebel style ✓
- Expert criteria: World-class hooks + psychology ✓
- Algorithm-optimized: Engagement-focused ✓

Ready to publish. Review package: SCHEDULED/week-of-[date]/README.md
```

## Context Loading Summary

**Required contexts (loaded before creating ANY content):**
1. Brand voice (`personal-context/communication/`)
2. LinkedIn expert systems (`expert-systems/TIER-2-POSTING-SYSTEM/`)
3. LinkedIn algorithm strategy (`RESEARCH/linkedin-algorithm/`)
4. Content pillar research (for each post's pillar)
5. Weekly assignments (`CONTENT-CALENDAR.md`)
6. Original idea files (`IDEAS/[pillar]/[idea-files].md`)

**Result:** Every post created with complete context = world-class quality

## Output

**Primary output:**
- Week folder with 10-15 files:
  - 3 business posts
  - 3 first comments (for business posts)
  - 2 video scripts
  - 2 first comments (for videos)
  - 0-3 carousels (if appropriate)
  - 0-3 lead magnets (if appropriate)
  - 1 week package README

**Updated:**
- CONTENT-CALENDAR.md (status changes)

**NO additional documents:**
- No summary of what was created
- No guide about the process
- Just the content package + confirmation message

## Success Criteria

- ✅ All 5 posts created (3 business + 2 videos)
- ✅ All first comments created
- ✅ Carousels/lead magnets created where appropriate
- ✅ Brand voice consistent across all content
- ✅ Expert criteria applied (hooks, psychology, engagement)
- ✅ Algorithm-optimized (engagement drivers)
- ✅ Week package README for navigation
- ✅ Content calendar updated (🟡 → 🟢)
- ✅ Total time: 20-30 minutes (not 5 hours)

## Quality Guarantee

**How world-class quality is ensured:**

1. **Brand Voice Loaded:** Every post uses Andy's actual voice patterns
2. **Expert Criteria Applied:** Hooks from proven patterns library
3. **Psychology Embedded:** Engagement triggers from research
4. **Algorithm-Optimized:** First-hour engagement focus from algorithm research
5. **Pillar Research Used:** Domain expertise for each topic

**Result:** Posts are world-class without iteration because system has complete context

## Edge Cases

**Week not planned:**
- Prompt: "Week isn't planned yet. Run weekly planning first?"
- If user wants to skip planning: Select ideas inline before proceeding

**Idea file is draft (not ready):**
- Flag: "Idea X is draft status - may need development"
- Proceed but note in package README

**No carousels/lead magnets exist:**
- Create plan/template for user to execute
- Or skip if post doesn't warrant visual assets

**User wants to review before full execution:**
- Offer: "Create just Monday's post first?"
- Get feedback, then proceed with rest

## Integration with Other Workflows

**Flows from:**
- Weekly Planning Workflow (provides assignments)

**Flows into:**
- Publishing workflow (user posts content)
- Performance tracking (after posts published)

**Related:**
- Content Calendar (central schedule)
- Ideas folder (source material)

## Example Execution

```
User: "Create this week's LinkedIn posts"

Agent: [Loads calendar, sees assignments for week of Nov 4-8]
       [Loads brand voice, expert criteria, algorithm strategy, pillar research]
       [Creates week-of-2025-11-04/ folder]
       [Creates Monday story post + comment]
       [Creates Tuesday video script + comment]
       [Creates Wednesday educational post + comment + carousel + lead magnet]
       [Creates Thursday video script + comment]
       [Creates Friday hot-topic post + comment]
       [Creates week package README]
       [Updates content calendar]

"✅ Week of Nov 4-8 content package complete!

Created:
📝 3 business posts (Sales Matrix Framework, MEDDPICC Deep Dive, Q4 Sales Urgency)
🎥 2 avatar video scripts (MEDDPICC Tip, Q4 Strategy)
💬 5 first comments
🎨 1 carousel (MEDDPICC framework)
📥 2 lead magnets (MEDDPICC checklist, Q4 sales playbook)

📁 All filed in: SCHEDULED/week-of-2025-11-04/

Quality guarantee:
- Brand voice: Pipeline Rebel style ✓
- Expert criteria: World-class hooks + psychology ✓
- Algorithm-optimized: Engagement-focused ✓

Ready to publish. Review package: SCHEDULED/week-of-2025-11-04/README.md"
```

---

**Last Updated:** 2025-10-30  
**Status:** ACTIVE  
**Tested:** Not yet tested in production  
**Estimated Execution Time:** 20-30 minutes for full week



