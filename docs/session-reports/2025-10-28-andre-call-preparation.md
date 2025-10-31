---
type: session-report
status: complete
created: 2025-10-28
updated: 2025-10-28
session-duration: 90 minutes (preparation)
scope: Call preparation for André coaching call - data collection strategy
participants: Latif, AI assistant
deliverables: 4 comprehensive preparation materials
result: SUCCESS - Ready for live call
tags: [andre-gouyet, coaching, call-prep, data-workflow, agents, custom-gpts]
relations:
  - ../../../clients/coaching/andre-gouyet/CLIENT-RECORD.md
  - ../../../clients/coaching/andre-gouyet/AGENTS-DATA-FLOW-LIVE.html
---

# Session Summary: André Call Preparation - October 28, 2025

## 🎯 Session Objective

Prepare comprehensive materials for live coaching call with André Gouyet (Mapbox Enterprise AE) focused on:
- Understanding his data workflow and where information lives
- Explaining the 6-agent architecture clearly and visually
- Defining exactly what data we need to collect
- Creating live screen-shareable visualizations to guide the conversation

---

## ✅ What Was Accomplished

### 1. Identified Key Issue: Wrong Approach

**Initial Problem:**
- First version (CUSTOM-GPT-ARCHITECTURE-INTERACTIVE.html) had:
  - ❌ Gradient chaos branding (wrong for client call)
  - ❌ Time savings focus (irrelevant at this stage)
  - ❌ Generic agent descriptions (not workflow-focused)
  - ❌ Technical architecture details (confidential, shouldn't be shared)

**Resolution:** Completely redesigned approach to focus on:
- ✅ Clean, professional branding (Ben Fallon style - cyan + minimal)
- ✅ Data workflow + where information comes from
- ✅ How agents feed into each other
- ✅ Why specific data is needed for each agent
- ✅ Live screen-shareable format

---

### 2. Created 4 Call Preparation Assets

#### **Asset 1: AGENTS-DATA-FLOW-LIVE.html** ⭐ PRIMARY
**Purpose:** Live screen-share during call
**Contains:**
- All 6 agents with visual cards (Agent 1A, 1B, 2, 3, 4, 5)
- For each agent: What data goes in, what comes out, frequency
- Tabbed interface: Daily | Weekly | Monthly | How They Feed Together
- "Why We're Asking for Specific Data" section (3-column explanation)
- Professional Ben Fallon-style branding

**Use Case:** Show André exactly what each agent does and why you need specific data from him

**Quality:** Production-ready, professional, clear information hierarchy

---

#### **Asset 2: WHAT-WE-NEED-FROM-ANDRE.md**
**Purpose:** Your reference checklist during the call
**Contains:**
- Part 1: What to get during call (Salesforce, communication, accounts)
- Part 2-4: Daily/Weekly/Monthly data specifications
- Part 5: One-time setup requirements
- Salesforce report field specifications
- Your call checklist (before/during/after)
- Success criteria

**Use Case:** Ensure you don't miss anything during screen-share

---

#### **Asset 3: ANDRE-DATA-WORKFLOW.html**
**Purpose:** Detailed reference guide (shown after call if needed)
**Contains:**
- Three layers explained (Knowledge Base, User Memory, Session Context)
- How six agents feed into each other
- Where André's data lives (Google Meet, Salesforce, verbal updates)
- Call structure breakdown
- Post-call timeline

**Use Case:** Provide during or after call if André wants deeper explanation

---

#### **Asset 4: CALL-PREP-PACKAGE.md**
**Purpose:** High-level business context
**Contains:**
- Executive summary of the vision
- 12-week roadmap
- What you're building (non-technical overview)
- End-state vision

**Use Case:** Pre-call reference to ground yourself in the vision

---

## 🔑 Key Strategic Decisions Made

### Decision 1: Branding Matters
**Rationale:** User noted Ben Fallon HPE materials had superior branding
**Action:** Abandoned gradient design, adopted clean cyan (#22d3ee) + white style
**Result:** Professional, client-ready materials

### Decision 2: Focus on Data Workflow
**Rationale:** User emphasized "show where data is and how we get it"
**Action:** Removed time-savings metrics, focused entirely on data flow
**Result:** Clear connection between data collection and agent function

### Decision 3: Simplify the Message
**Rationale:** Avoid "confidential architecture" on screen-share materials
**Action:** Removed technical OAuth/n8n details, kept only user-facing workflows
**Result:** Clean, understandable call preparation

### Decision 4: Interactive Tabbed Interface
**Rationale:** User wanted to "show agents as you go through it"
**Action:** Built tabbed interface (Daily → Weekly → Monthly → Flow)
**Result:** Logical progression through the system, can navigate during call

---

## 📊 Materials Specifications

### AGENTS-DATA-FLOW-LIVE.html (Primary Asset)
- **Format:** Responsive HTML, professional styling
- **Navigation:** 4 tabs + collapsible sections
- **Content:** Agent cards with data flow visualization
- **Use:** Screen-share during call while discussing data collection
- **Files:** Complete, ready to deploy
- **Browser:** Works in Chrome (tested)

---

## 🎯 Call Strategy (Derived from Materials)

### Part 1: Open with Vision (2 min)
Show AGENTS-DATA-FLOW-LIVE.html header
"Here's how the system works - 6 agents processing your data daily/weekly/monthly"

### Part 2: Daily Agents (5 min)
Show "Daily Agents" tab
Explain Agent 4 & 5: what goes in (transcripts, stakeholder names), what comes out

### Part 3: Salesforce Deep-Dive (20-25 min)
Screen-share his Salesforce
Simultaneously reference Agent 3 & 1A/1B on AGENTS-DATA-FLOW-LIVE.html
"This CSV export is what Agent 3 uses for weekly forecast..."

### Part 4: Communication Templates (10 min)
Collect email examples, QQ prompt, discovery questions
"Agent 4 will use these to write outputs in YOUR voice"

### Part 5: How They Feed Together (5 min)
Show "How They Feed Together" tab
Visual flow diagram showing Daily → Weekly → Monthly progression

### Part 6: Why Specific Data (5 min)
Show "Why We're Asking for Specific Data" section
Connect each data type to specific agent

### Part 7: Next Steps (3 min)
Confirm Thursday demo
Outline Week 1 timeline

---

## 📁 File Organization

**Location for Session Summary (This File):**
- `/docs/session-reports/2025-10-28-andre-call-preparation.md`

**Location for Client Notes:**
- `/clients/coaching/andre-gouyet/SESSION-NOTES-2025-10-28-CALL-PREP.md`

**Location for Call Materials:**
- `/clients/coaching/andre-gouyet/AGENTS-DATA-FLOW-LIVE.html` ⭐
- `/clients/coaching/andre-gouyet/WHAT-WE-NEED-FROM-ANDRE.md`
- `/clients/coaching/andre-gouyet/ANDRE-DATA-WORKFLOW.html`
- `/clients/coaching/andre-gouyet/CALL-PREP-PACKAGE.md`

---

## 🎓 Key Learnings & Adjustments

### What Worked
✅ Ben Fallon branding style (clean, professional)
✅ Focus on data workflow (clear connection to agent function)
✅ Tabbed interface (logical progression)
✅ Visual agent cards with clear data in/out
✅ "Why we need specific data" section (explains rationale)

### What Changed
❌ → ✅ Removed time-savings metrics (not relevant for data collection phase)
❌ → ✅ Removed technical OAuth/n8n details (confidential)
❌ → ✅ Removed gradient design (Ben Fallon style cleaner)
❌ → ✅ Simplified from 6 agents to focus on data flow

### Constraints Honored
✅ Materials ready for LIVE call (not pre-sent)
✅ Professional branding throughout
✅ Easy to screen-share
✅ Shows agent relationships
✅ Clearly explains why data is needed

---

## 📋 Deliverables Summary

| Asset | Type | Purpose | Status |
|-------|------|---------|--------|
| AGENTS-DATA-FLOW-LIVE.html | HTML (Interactive) | Live screen-share during call | ✅ Ready |
| WHAT-WE-NEED-FROM-ANDRE.md | Markdown | Your call checklist | ✅ Ready |
| ANDRE-DATA-WORKFLOW.html | HTML (Reference) | Detailed explanation | ✅ Ready |
| CALL-PREP-PACKAGE.md | Markdown | Business overview | ✅ Ready |

**Total Assets Created:** 4  
**Total Preparation Time:** 90 minutes  
**Quality Level:** Production-ready  
**Ready for Call:** YES ✅

---

## 🚀 Next Steps (After This Call Prep Session)

### Immediate (During/After André Call)
1. Screen-share AGENTS-DATA-FLOW-LIVE.html
2. Collect Salesforce report specs
3. Get communication templates + QQ prompt
4. Identify top 5 test accounts
5. Confirm Thursday demo session

### Week 1 (Post-Call)
1. Build Knowledge Base (Mapbox context, frameworks, templates)
2. Define André's 10 User Memories
3. Build Agents 4 & 5
4. Test with 2-3 sample transcripts

### Thursday (Week 1)
1. Live demo with real call transcripts
2. Show Agents 4 & 5 processing live data
3. Refine based on feedback

### Friday (Week 1)
1. André has 5 accounts documented
2. System processing real calls
3. Ready for independent use

---

## 📞 Call Logistics Reminder

**Format:** Live call with screen-share  
**Key Asset to Show:** AGENTS-DATA-FLOW-LIVE.html  
**Duration Expected:** 45-60 minutes  
**Outcome Expected:** André has clear understanding of data flow + agrees to Thursday demo  

---

## ✨ Session Completion Checklist

- [x] Identified branding issue (fixed)
- [x] Redesigned approach (data workflow focus)
- [x] Created AGENTS-DATA-FLOW-LIVE.html (primary asset)
- [x] Created WHAT-WE-NEED-FROM-ANDRE.md (checklist)
- [x] Created ANDRE-DATA-WORKFLOW.html (reference)
- [x] Updated CALL-PREP-PACKAGE.md (context)
- [x] Tested materials (ready to share)
- [x] Documented strategy
- [x] Filed according to SOP

**Status:** ✅ COMPLETE - Ready for call

---

**Session Prepared By:** AI Assistant  
**Date Prepared:** October 28, 2025  
**Last Updated:** October 28, 2025  
**For:** Latif Horst (conducting André call)
