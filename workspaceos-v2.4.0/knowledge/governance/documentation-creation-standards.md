---
type: governance
status: active
created: 2025-10-22 23:15
updated: 2025-10-23 22:50
tags: [documentation, standards, cost-awareness]
relations:
  - ../TIER-2-WORKSPACEOS-ARCHITECTURE.md
  - ../../projects/active/workspaceos-2-upgrade/THREE-TIER-IMPLEMENTATION-COMPLETE.md
summary: "Clear standards for when and how to create documentation - prevents unsolicited verbose docs while allowing comprehensive deliverables when requested"
---

# Documentation Creation Standards

## Core Principle

**Create comprehensive documents when user requests them. Never create unsolicited documentation about your own work.**

---

## Three Categories of Documentation

### 1. User-Requested Deliverables (ANY LENGTH)

**When user asks for:**
- PRDs (Product Requirements Documents)
- Architecture documents
- Technical analysis reports
- Research reports
- Design specifications
- Strategic plans
- Implementation guides

**Create:**
- Comprehensive document as long as needed
- Don't artificially limit length
- Focus on completeness and clarity
- User explicitly asked for this = create it fully

**Examples:**
- "Create a PRD for the two-way messaging system" → 1000-line comprehensive PRD ✅
- "Document the architecture decisions" → Detailed architecture doc ✅
- "Analyze this technical problem in detail" → Thorough technical analysis ✅

---

### 2. Call Analysis Pattern (SPECIFIC FORMAT)

**For processing call transcripts:**

Generate exactly 4 files:

1. **EXEC-SUMMARY.md** (40-50 lines)
   - Highlights for user to scan
   - What happened, actions, decisions, blockers, opportunities summary
   - 10% of the full analysis

2. **call-analysis.md** (300-400 lines)
   - Comprehensive context for AI system memory
   - All opportunities with quotes and rationale
   - Conversation intelligence, relationship health
   - User won't read this - it's for system

3. **TASKS.md**
   - Complete task list with owners/dates/dependencies

4. **follow-up-email-DRAFT.md**
   - Ready to send

**This pattern is specific to call processing.** Other deliverables follow category 1 or 3 rules.

---

### 3. Session Summaries (CREATE WHEN REQUESTED)

**Session summaries ARE created when user requests wrap-up:**

**Trigger phrases:**
- "Wrap up this conversation"
- "Create session summary"
- "Summarize what we did"
- "End of session"

**What to create:**
- Session report in `/docs/session-reports/YYYY-MM-DD-HH-MM-[topic].md`
- Frontmatter with proper timestamps
- Cross-references to all files created
- Summary of conversation outcomes

**What NOT to create (unsolicited):**
❌ Quick-start guides  
❌ Workflow documentation (unless it's the deliverable)
❌ Methodology explanations  
❌ "How-to" guides about your own work  
❌ Implementation completion summaries (unless user requested)
❌ System setup guides  

**Why session summaries are different:**
- User explicitly triggers them ("wrap up")
- Needed for conversation continuity across tabs
- System uses them for context
- Knowledge graph requires them

**Exception for other docs:** System documentation in `/knowledge/` IF:
- User explicitly requests it
- AND it's genuinely needed for future AI context
- AND user approves creating it

---

## Decision Tree

Before creating ANY document, ask:

### Step 1: Did user explicitly request this deliverable?
**YES** → Go to Step 2  
**NO** → Go to Step 3

### Step 2: What type of deliverable?
- PRD / Architecture / Analysis / Research? → Create comprehensive (any length needed) ✅
- Call transcript? → Use call analysis pattern (4 files) ✅
- Other user request? → Create as specified ✅

### Step 3: Is this about my own work process?
**YES** → DON'T CREATE IT ❌
- Session summaries
- Quick-start guides
- Workflow documentation
- Implementation reports

**NO** → Is it system context documentation?
- If user explicitly approved → Create in `/knowledge/` ✅
- If not approved → Ask first: "Want me to create [X] for system context?"

---

## Examples

### ✅ GOOD - User Requested

**Request:** "Create a comprehensive PRD for the Davidson outreach campaign"
**Action:** Create detailed PRD (500-1000 lines if needed)
**Why:** User explicitly requested comprehensive deliverable

**Request:** "Analyze this Tanveer call and give me actionable insights"
**Action:** Create exec summary (40-50 lines) + full analysis (300-400 lines) + tasks + email
**Why:** Call analysis has specific pattern

**Request:** "Document the three-tier architecture we discussed"
**Action:** Create comprehensive architecture document (as long as needed)
**Why:** User explicitly requested this deliverable

---

### ❌ BAD - Unsolicited

**AI creates:** "B2B-EXISTING-CLIENT-INTAKE-COMPLETE.md" (session summary)
**Why wrong:** User never asked for summary of what you built

**AI creates:** "QUICK-START-EXISTING-CLIENTS.md" (guide)
**Why wrong:** User never requested a quick-start guide

**AI creates:** "workflows/b2b-existing-client-call-analysis.md" (workflow doc)
**Why wrong:** User never asked for workflow documentation

**AI creates:** "IMPLEMENTATION-HANDOVER-PROMPT.md" (handoff doc)
**Why wrong:** User never requested implementation report

---

## Cost Awareness

**Unsolicited verbose documentation:**
- Costs tokens (expensive)
- User won't read it
- Clutters workspace
- Wastes time organizing

**Requested comprehensive documentation:**
- Necessary and valuable
- User explicitly needs it
- Worth the token cost
- Creates business value

**The difference:** Did user ask for it?

---

## Special Cases

### System Context Documentation

**When creating documentation FOR THE SYSTEM** (not user):
1. Ask first: "Want detailed [X] for system context?"
2. If yes: Create in `/knowledge/` with clear purpose
3. If no: Don't create it

**Example:**
- call-analysis.md = system context (always create with calls)
- Architecture reference docs = ask first if system needs it

### Templates vs. Instances

**Templates** (in `/templates/`):
- Create when user requests reusable template
- "Create a template for client onboarding" ✅

**Instances** (documentation about specific work):
- Don't create unless user asks
- "Here's what I built today" ❌

---

## Quality Check

Before creating ANY document, verify:

- [ ] Did user explicitly request this deliverable?
- [ ] If no, is this about my own work? (If yes, DON'T CREATE)
- [ ] If user requested, is length appropriate? (Comprehensive for PRDs/analysis, concise for summaries)
- [ ] Is this call analysis? (Use 4-file pattern)
- [ ] Am I creating unsolicited guides/summaries? (DON'T)

**If in doubt:** Ask user "Want me to create [X]?"

---

## Summary

**DO CREATE (when asked):**
- ✅ Comprehensive PRDs, architecture docs, analysis reports (any length)
- ✅ Call analysis pattern (exec summary + full analysis + tasks + email)
- ✅ Any deliverable user explicitly requests

**DON'T CREATE (unless asked):**
- ❌ Session summaries about your work
- ❌ Quick-start guides
- ❌ Workflow documentation
- ❌ Methodology explanations
- ❌ Implementation reports

**COST PRINCIPLE:**
Requested docs = valuable, worth the cost  
Unsolicited docs = waste of tokens and money

---

**Last Updated:** 2025-10-22  
**Applies To:** All AI agents in WorkspaceOS  
**Enforcement:** Check before creating ANY document

