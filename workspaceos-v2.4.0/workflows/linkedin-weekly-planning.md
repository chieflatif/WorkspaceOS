---
type: workflow
status: active
created: 2025-10-30 18:20
updated: 2025-10-30 18:20
tags: [workflow, linkedin, weekly-planning, content-strategy]
relations:
  - ../knowledge-new/content-strategy/social-media/linkedin/CONTENT-CALENDAR.md
  - ../knowledge-new/content-strategy/social-media/linkedin/IDEAS/README.md
  - ./linkedin-weekly-posting-workflow.md
  - ./capture-linkedin-idea.md
summary: "Workflow for planning weekly LinkedIn content by suggesting options from idea inventory"
---

# Workflow: Weekly LinkedIn Content Planning

## Trigger Phrases

- "What should I post this week?"
- "Plan my LinkedIn content"
- "Show me posting options"
- "Help me plan this week's posts"
- "What's on deck for LinkedIn?"

## Purpose

Suggest 3-5 content options for each posting slot based on idea inventory, posting strategy, and content balance. User selects assignments, calendar is updated, ready for weekly execution workflow.

## Execution Steps

### Step 1: Load Content Calendar

**File:** `knowledge-new/content-strategy/social-media/linkedin/CONTENT-CALENDAR.md`

**Extract:**
- Current week date range
- Posting strategy (3+2: Mon/Wed/Fri + Tue/Thu)
- Current assignments (what's already scheduled)
- Recent performance patterns (what's been working)

### Step 2: Scan Idea Inventory

**Scan these folders:**
- `IDEAS/pillar-personal-story/` (for Monday story posts)
- `IDEAS/pillar-ai-workflows/` (for educational/hot-topic)
- `IDEAS/pillar-sales-matrix/` (for educational/hot-topic)
- `IDEAS/pillar-development/` (for educational/hot-topic)
- `SERIES/` (for any active series needing continuation)

**Filter criteria:**
- Status: `readiness: ready` (prioritize these)
- Status: `readiness: draft` (secondary options if needed)
- Match post type to day (story for Monday, etc.)

### Step 3: Suggest Options by Day

**Present options in conversational format (NOT a document):**

---

**Monday (Story Post) - [Date]**

Options from pillar-personal-story:
1. **[Idea Title]** - [Brief description from summary]
   - Status: Ready / Draft
   - File: IDEAS/pillar-personal-story/[filename].md

2. **[Idea Title]** - [Brief description]
   - Status: Ready / Draft
   - File: [path]

3. **[Idea Title]** - [Brief description]
   - Status: Ready / Draft
   - File: [path]

*No ready ideas? Suggest top draft ideas or prompt: "Want to capture a new story idea?"*

---

**Wednesday (Educational Post) - [Date]**

Options from pillar-ai-workflows / pillar-sales-matrix / pillar-development:
1. **[Idea Title]** - [Brief description]
   - Pillar: [ai-workflows/sales-matrix/development]
   - Status: Ready / Draft
   - File: [path]

2. **[Idea Title]** - [Brief description]
   - Pillar: [pillar]
   - Status: Ready / Draft
   - File: [path]

3. **[Idea Title]** - [Brief description]
   - Pillar: [pillar]
   - Status: Ready / Draft
   - File: [path]

---

**Friday (Hot-Topic Post) - [Date]**

Options from any pillar (timely/trending focus):
1. **[Idea Title]** - [Why this is timely]
   - Pillar: [pillar]
   - Status: Ready / Draft
   - File: [path]

2. **[Idea Title]** - [Why this is timely]
   - Pillar: [pillar]
   - Status: Ready / Draft
   - File: [path]

3. **[Idea Title]** - [Why this is timely]
   - Pillar: [pillar]
   - Status: Ready / Draft
   - File: [path]

*Consider: Industry news, trending topics, Q4 sales themes*

---

**Avatar Videos (Tuesday/Thursday) - [Dates]**

Suggested topics:
1. [Quick tip or insight topic]
2. [Trending topic commentary]
3. [Q&A or behind-the-scenes topic]

*Or: Use Monday/Wednesday/Friday post topics in video format*

---

### Step 4: User Selection

**Prompt:** "Which ideas would you like to assign for this week? (Select by number or describe preference)"

**User options:**
- Select specific ideas by number
- Say "all ready ideas"
- Request different options
- Ask to capture new ideas first
- Defer planning ("remind me Thursday")

### Step 5: Update Calendar with Assignments

**For each selected idea:**

1. **Update CONTENT-CALENDAR.md:**
   - Change status from ⚪ to 🟡 (assigned)
   - Add topic/title
   - Link to idea file
   - Update "Assigned:" field

**Example update:**
```markdown
### Monday, November 4 - STORY POST
**Status:** 🟡 Assigned
**Post Type:** Personal story/journey
**Topic:** How I Built the Sales Matrix Framework
**Idea File:** IDEAS/pillar-sales-matrix/building-sales-matrix-framework.md
**Assigned:** 2025-10-30
```

2. **Update idea file status:**
   - Change `status: draft` → `status: in-progress`
   - Add note: "Assigned to week of [date]"
   - Update frontmatter `updated:` timestamp

### Step 6: Confirm Assignments

**Response format (conversational, NOT a document):**

```
✅ Week of [date] planned:

📝 Monday: [Story topic]
🎥 Tuesday: [Video topic]
📝 Wednesday: [Educational topic]
🎥 Thursday: [Video topic]
📝 Friday: [Hot-topic]

All assignments updated in content calendar.
Ready to create posts? Say "Create this week's posts" to execute.
```

## Context Loading

**Required:**
- CONTENT-CALENDAR.md (current week, strategy, recent performance)
- IDEAS/README.md (idea inventory counts)
- All IDEAS/pillar-*/ folders (scan for ready ideas)

**Optional:**
- SERIES/ (if active series need continuation)
- POSTED/ (recent performance to inform suggestions)
- RESEARCH/linkedin-algorithm/ (current best practices)

## Output

**Primary:**
- Conversational suggestions (in chat, NOT a document)
- Updated CONTENT-CALENDAR.md (with assignments)
- Updated idea files (status change to in-progress)

**NO additional documents created:**
- No planning summary doc
- No options list doc
- Everything stays in conversation + calendar updates

## Success Criteria

- ✅ Suggested 3-5 options per posting slot
- ✅ Options ranked by readiness and fit
- ✅ User made selections
- ✅ Calendar updated with assignments (⚪ → 🟡)
- ✅ Idea files updated (status: in-progress)
- ✅ User knows how to proceed to execution ("Create this week's posts")

## Edge Cases

**No ready ideas available:**
- Suggest top draft ideas (with note: "needs development first")
- Offer to capture new ideas: "Want to brainstorm some ideas first?"
- Check SERIES/ for continuation opportunities

**User wants to defer:**
- Confirm: "No problem, I'll remind you [when]"
- Don't update calendar
- Keep suggestions for next planning session

**User wants different options:**
- Re-scan with different filters (different pillars, include drafts)
- Ask what type of content they're leaning toward

**Active series needs continuation:**
- Prioritize series posts (show as top option)
- Note: "Series [name] is due for next post"

## Integration with Other Workflows

**Flows from:**
- Capture LinkedIn Idea (builds idea inventory for selection)

**Flows into:**
- Weekly Posting Execution (creates posts from assignments)

**Related:**
- Content Calendar (central schedule, updated here)

## Example Execution

```
User: "What should I post this week?"

Agent: [Loads CONTENT-CALENDAR.md, scans IDEAS/ folders]

"Here are your options for week of November 4-8:

**Monday (Story Post)**
1. How I Built the Sales Matrix Framework (ready)
2. From Corporate Sales to Pipeline Rebel (ready)
3. The Call That Changed Everything (draft, needs examples)

**Wednesday (Educational Post)**
1. 5-Step AI Workflow Audit Process (ready)
2. MEDDPICC Framework Deep Dive (ready)
3. Custom GPT Architecture Patterns (draft)

**Friday (Hot-Topic)**
1. Q4 Sales Urgency: Why Now is the Time (timely for Q4)
2. AI Agents vs. Custom GPTs: What's the Difference (trending)
3. LinkedIn Algorithm Update Analysis (timely)

**Avatar Videos (Tue/Thu)**
- Quick MEDDPICC tip
- AI workflow demonstration
- Q4 sales strategy insight

Which ideas would you like to assign?"

User: "Let's go with #1 for Monday, #2 for Wednesday, #1 for Friday"

Agent: "✅ Week of Nov 4-8 planned:

📝 Monday: How I Built the Sales Matrix Framework
🎥 Tuesday: Quick MEDDPICC tip
📝 Wednesday: MEDDPICC Framework Deep Dive
🎥 Thursday: Q4 sales strategy insight
📝 Friday: Q4 Sales Urgency: Why Now is the Time

All assignments updated in content calendar.
Ready to create posts? Say 'Create this week's posts' to execute."
```

---

**Last Updated:** 2025-10-30  
**Status:** ACTIVE  
**Tested:** Not yet tested in production







