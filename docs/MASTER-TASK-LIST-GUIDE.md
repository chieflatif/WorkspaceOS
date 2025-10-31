---
type: guide
status: active
created: 2025-10-23 23:08
updated: 2025-10-23 23:08
tags: [master-task-list, llm-guidance, system-instructions]
relations:
  - ./MASTER-TASK-LIST.md
  - ./knowledge/governance/master-task-list-standards.md
summary: "LLM guidance for updating master task list - enforces concise entries, prevents bloat"
---

# Master Task List - LLM Usage Guide

**FOR AI SYSTEM USE - Read this BEFORE updating MASTER-TASK-LIST.md**

---

## CRITICAL RULE

**The master task list is a TABLE OF CONTENTS, not a book.**

When adding or updating entries:
- ✅ MAX 15 lines per entry
- ✅ Link to detailed PRD/docs
- ✅ Concise purpose (1-2 sentences)
- ✅ Next steps as bullets (3-5 max)
- ❌ NO full problem statements
- ❌ NO detailed requirements
- ❌ NO long paragraphs

**If you write more than 15 lines, you're doing it wrong.**

---

## WHEN USER ASKS "WHAT'S ON MY TASK LIST?"

**Respond with bullet points:**

```
Your master task list has 10 priorities:

1. Sales AI Deal Strategist (CRITICAL) - Docs complete, ready for build
2. Insurance Lead Platform (HIGH) - Research done, decision pending
3. Multi-Tenant OAuth (HIGH) - Architecture done, needs Pickaxe clarification
4. UYSP2Way Messaging (ACTIVE) - Launched, ongoing phases
5. Pipeline Orchestration Weekly (ACTIVE) - Publish Article #1 Sunday
[...etc]

Want details on any of these?
```

**NOT a 20-page dump of the entire task list.**

---

## STANDARD ENTRY TEMPLATE

```markdown
### PRIORITY X: [Project Name] (PRIORITY LEVEL)
**Status:** [Status]  
**Location:** `projects/active/[folder]/`  
**Owner:** Latif Horst

**Purpose:** [1-2 sentence description]

**Next Steps:**
- [x] Completed
- [ ] Next action
- [ ] Following action

**PRD:** `filename.md` (full details)  
**Timeline:** [Timeframe]
```

**Total: ~12 lines** ✅

---

## WHEN ADDING NEW TASK

### Step 1: Check for PRD
- Does detailed documentation exist?
- **YES:** Add concise entry, link to PRD
- **NO:** Create PRD first, THEN add concise entry

### Step 2: Write Entry
- Use standard template
- Keep purpose to 1-2 sentences
- List 3-5 next steps max
- Include link to detailed docs

### Step 3: Verify
- Entry is <15 lines
- Scannable in <10 seconds
- Links work

**Example - GOOD:**
```markdown
### PRIORITY 9A: Conversation Archival System (HIGH)
**Status:** 📋 PLANNING - PRD Created  
**Location:** `projects/active/workspaceos-2-upgrade/conversation-archival-system/`  
**Owner:** Latif Horst

**Purpose:** Script to archive conversations - preserves context, tracks files, enables pickup.

**Next Steps:**
- [x] Create PRD
- [ ] Investigate Cursor export
- [ ] Build prototype

**PRD:** `conversation-archival-system-prd.md`  
**Timeline:** 1-2 weeks
```
✅ 13 lines

---

## WHEN UPDATING TASK

### Only Update These Fields:
- Status (if changed)
- Next Steps (check off completed, add new)
- Timeline (if changed)

### DON'T:
- ❌ Add paragraphs of explanation
- ❌ Expand purpose section
- ❌ Include detailed notes
- ❌ Paste requirements into entry

**Put details in the PRD, not the task list.**

---

## IF USER ASKS FOR DETAILS

**User:** "Tell me about Conversation Archival System"

**You respond:**
1. Read the linked PRD: `conversation-archival-system-prd.md`
2. Provide comprehensive summary FROM THE PRD
3. DON'T dump PRD contents into task list

---

## QUALITY CHECKLIST

Before updating MASTER-TASK-LIST.md:

- [ ] Entry uses standard template
- [ ] Purpose is 1-2 sentences (max 3 lines)
- [ ] Next steps are 3-5 bullets (max 7)
- [ ] Total entry is <15 lines
- [ ] Link to PRD/docs included
- [ ] No paragraphs of explanation
- [ ] Entry scannable in <10 seconds

**If any check fails, revise before updating.**

---

## REFERENCE

**Full standards:** `knowledge/governance/master-task-list-standards.md`

**Remember:**
- Master task list = Quick reference
- PRD/detailed docs = Full requirements
- Keep them separate
- Link between them

---

**This guide is authoritative. Follow it every time you touch MASTER-TASK-LIST.md.**

