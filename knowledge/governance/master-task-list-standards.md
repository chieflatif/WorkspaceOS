---
type: governance
status: active
created: 2025-10-23 23:05
updated: 2025-10-23 23:05
tags: [master-task-list, standards, organization]
relations:
  - ../../MASTER-TASK-LIST.md
  - ./documentation-creation-standards.md
summary: "Standards for adding items to master task list - keep entries concise, link to detailed docs"
---

# Master Task List Entry Standards

## Core Principle

**The master task list is for quick reference, not detailed documentation.**

When user asks "What's on my task list?" they want **bullet points**, not a 20-page document.

---

## Entry Format (MANDATORY)

### Standard Template:

```markdown
### PRIORITY X: [Project Name] (PRIORITY LEVEL)
**Status:** [Status]  
**Location:** `projects/active/[project-folder]/`  
**Owner:** Latif Horst

**Purpose:** [1-2 sentence description of what this is]

**Next Steps:**
- [x] Completed item
- [ ] Next action item
- [ ] Following action

**PRD/Docs:** `filename.md` (full requirements)  
**Timeline:** [Timeframe]
```

---

## What to Include:

✅ **DO Include:**
- Project name and priority level
- Current status (one line)
- Location (folder path)
- Purpose (1-2 sentences max)
- Next 3-5 action items (bullet points)
- Link to detailed documentation
- Timeline estimate

❌ **DON'T Include:**
- Full problem statements
- Detailed requirements
- Long descriptions of architecture
- Multiple paragraphs of context
- User stories
- Success metrics
- Implementation details

---

## Length Limits:

**Per Entry:**
- Purpose: 1-2 sentences (max 3 lines)
- Next steps: 3-5 bullet points (max 7)
- Total entry: MAX 15 lines

**If entry exceeds 15 lines:** You're doing it wrong. Move details to PRD.

---

## The Rule:

**Master Task List = Table of Contents**  
**PRD/Detailed Docs = The Book**

Don't write the book in the table of contents.

---

## Examples

### ✅ GOOD (Concise):

```markdown
### PRIORITY 9A: Conversation Archival System (HIGH)
**Status:** 📋 PLANNING - PRD Created  
**Location:** `projects/active/workspaceos-2-upgrade/conversation-archival-system/`  
**Owner:** Latif Horst

**Purpose:** Script to archive Cursor conversations - preserves context, tracks files, enables conversation pickup.

**Next Steps:**
- [x] Create preliminary PRD
- [ ] Investigate Cursor export capabilities
- [ ] Build prototype script

**PRD:** `conversation-archival-system-prd.md`  
**Timeline:** 1-2 weeks
```

**Length:** 13 lines ✅

---

### ❌ BAD (Verbose):

```markdown
### PRIORITY 9A: Conversation Archival & Handoff System (HIGH)
**Status:** 📋 PLANNING - PRD Created  

**Problem Statement:**
Need a systematic way to archive Cursor conversations before closing 
so nothing is lost, context is preserved, and conversations can be 
picked up seamlessly in new chats.

**Core Requirements:**
- Script runs before closing conversation
- Extracts entire conversation with transaction log
- Stores in `/docs/cursor-conversations/` with frontmatter
- Analyzes: content created, tasks completed, files modified/deleted
- Generates action summary (dated file for system awareness)
- Links conversation to created artifacts
- Enables seamless conversation pickup in new chats

**Outputs:**
1. Conversation archive with frontmatter
2. Action log (files created/deleted)
3. Dated summary file
4. Cross-references to artifacts

[...continues for 30+ lines]
```

**Length:** 30+ lines ❌  
**Problem:** All this detail belongs in the PRD, not the task list

---

## When User Asks "What's on my task list?"

**System should respond:**

```
Your master task list has 10 priorities:

1. Sales AI Deal Strategist (CRITICAL) - Documentation complete, ready for build
2. Insurance Lead Platform (HIGH) - Research complete, decision pending
3. Multi-Tenant OAuth (HIGH) - Architecture done, Pickaxe clarification needed
4. UYSP2Way Messaging (ACTIVE) - Launched Oct 21, ongoing phases
5. Pipeline Orchestration Weekly (ACTIVE) - Publish Article #1 this Sunday
6. Q4 Content Strategy (MEDIUM) - Ongoing
7. LinkedIn Lead Gen (MEDIUM) - Ongoing optimization
8. Sales AI Learning (MEDIUM) - Ongoing
9. WorkspaceOS 2.0 (MEDIUM) - In progress
9A. Conversation Archival (HIGH) - PRD created, investigation next
10. VibeOS Development (ONGOING)

Want details on any of these?
```

**NOT a 20-page document.**

---

## Update Workflow

### When Adding New Task:

1. **Check:** Does this task have a PRD or detailed doc?
   - **YES:** Add concise entry, link to PRD
   - **NO:** Create PRD first, then add concise entry

2. **Write entry:** Use standard template (max 15 lines)

3. **Verify:** Entry is scannable in <10 seconds

4. **Link:** Include link to detailed documentation

---

## When User Asks for Details:

**User:** "Tell me about Conversation Archival System"

**System:** [Read the PRD and provide comprehensive summary]

**NOT:** [Dump the entire PRD into chat or task list]

---

## Quality Check

Before adding ANY entry to master task list:

- [ ] Entry uses standard template
- [ ] Purpose is 1-2 sentences max
- [ ] Next steps are 3-5 bullets max
- [ ] Total entry is <15 lines
- [ ] Link to PRD/detailed docs included
- [ ] Entry is scannable in <10 seconds

**If entry exceeds 15 lines, move details to PRD.**

---

## The Standard (Summary)

**Master Task List:**
- Quick reference only
- Bullet points and links
- Max 15 lines per entry
- Scannable in seconds
- Links to detailed docs

**Detailed Documentation:**
- PRDs, specs, architecture docs
- Comprehensive requirements
- Live in `/projects/active/[project]/`
- Linked from task list entry

**When user asks "What's on my list?"**
- Show priorities as bullet points
- Offer to dive deeper if needed
- Never dump 20 pages of text

---

**This is authoritative. Follow this standard for ALL master task list entries.**

