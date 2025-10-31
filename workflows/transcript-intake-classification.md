---
type: system-documentation
status: active
created: 2025-10-24 03:30
updated: 2025-10-24 03:30
tags: [classification, routing, transcript-intake]
relations:
  - ../projects/active/transcript-intake-consolidation/SYSTEM-READY.md
  - ../templates/exec-summary.md
summary: "Call classification decision tree for transcript intake - routes B2B/Coaching, prospect/existing client calls to correct locations"
---

# Unified Transcript Classification Rules

## PURPOSE

Determine call type and routing destination for every transcript uploaded to `/transcripts-intake/raw/`

---

## CLASSIFICATION ALGORITHM

### Step 1: Determine Primary Call Type

**Is this a BUSINESS call?**
```
Look for:
✓ Keywords: business, project, client, deal, proposal, implementation, timeline, budget
✓ Context: discussing product/service fit, deliverables, project status
✓ Participants: You + prospect/client + possibly their team members
✓ Tone: Professional, task-focused, business-oriented

YES → Continue to Step 2 (B2B Sub-classification)
NO → Go to Step 3 (Check if Coaching)
```

### Step 2: B2B Sub-classification

**Is this an EXISTING CLIENT call?**
```
Look for indicators of ongoing relationship:
✓ Reference to previous projects completed
✓ Mention of current/active contracts or SLAs
✓ Discussion of project status/updates
✓ Reference to "next phases" or "continuation"
✓ Familiar tone, references to past decisions
✓ Team references (e.g., "our team," "the implementation team")

YES → TYPE: B2B EXISTING CLIENT
  Route to: /clients/b2b/[CLIENT-NAME]/CALL-TRANSCRIPTS/
  Notion: YES - Send exec summary to existing client record
  
NO → TYPE: B2B PROSPECTING
  Route to: /clients/b2b/prospects/[PROSPECT-NAME]/
  Notion: NO - Wait for client setup
```

### Step 3: Coaching Call Classification

**Is this a COACHING call?**
```
Look for:
✓ Keywords: coaching, mentoring, strategy, business building, personal brand, guidance
✓ Context: Teaching/advising, not pitching a product
✓ Focus: Their business strategy, growth, personal development
✓ Tone: Advisory, exploratory, educational
✓ NOT about your services directly

YES → Continue to Step 4 (Coaching Sub-classification)
NO → Default to B2B Prospecting (Step 2 already handled)
```

### Step 4: Coaching Sub-classification

**Is this an EXISTING COACHING CLIENT call?**
```
Look for indicators of ongoing coaching relationship:
✓ Reference to previous coaching sessions
✓ Mention of prior goals/progress
✓ Discussion of implementation/execution of advice
✓ Familiar patterns/language from prior calls
✓ Reports on business metrics/KPIs discussed before
✓ Continuation of multi-session engagement

YES → TYPE: COACHING EXISTING CLIENT
  Route to: /clients/coaching/[CLIENT-NAME]/CALL-TRANSCRIPTS/
  Notion: YES - Send exec summary to existing client record
  
NO → TYPE: COACHING PROSPECTING / SALES CALL
  Route to: /clients/coaching/prospects/[PROSPECT-NAME]/
  Notion: NO - Wait for client setup
```

---

## ROUTING MATRIX

| Call Type | Folder Location | Notion Sync | Template |
|---|---|---|---|
| **B2B Existing Client** | `/clients/b2b/[CLIENT-NAME]/CALL-TRANSCRIPTS/` | ✅ YES | b2b-existing-client |
| **B2B Prospecting** | `/clients/b2b/prospects/[PROSPECT-NAME]/` | ❌ NO | b2b-prospect |
| **Coaching Existing Client** | `/clients/coaching/[CLIENT-NAME]/CALL-TRANSCRIPTS/` | ✅ YES | coaching-existing-client |
| **Coaching Prospecting** | `/clients/coaching/prospects/[PROSPECT-NAME]/` | ❌ NO | coaching-prospect |

---

## CLIENT MATCHING

### For Existing Clients:

1. **Look for client name mentions** in transcript
2. **Match to existing folder** in `/clients/b2b/` or `/clients/coaching/`
3. **If multiple mentions**, use the most frequently referenced client

### For New Prospects:

1. **If no folder exists**, create: `/clients/[b2b|coaching]/prospects/[NAME]/`
2. **Use contact name** from email, Zoom meeting, or transcript
3. **If name unclear**, use date: `2025-10-24-prospect/`

---

## FILE STRUCTURE AFTER ROUTING

### For Existing Clients:

```
/clients/b2b/[CLIENT-NAME]/CALL-TRANSCRIPTS/
├── YYYY-MM-DD-[call-type]-transcript.txt
├── YYYY-MM-DD-[call-type]-exec-summary.md        ← Sent to Notion
├── YYYY-MM-DD-[call-type]-analysis.md
└── YYYY-MM-DD-[call-type]-follow-up-email.md
```

### For New Prospects:

```
/clients/b2b/prospects/[PROSPECT-NAME]/
├── YYYY-MM-DD-call-transcript.txt
├── YYYY-MM-DD-exec-summary.md                    ← NOT sent to Notion yet
├── YYYY-MM-DD-call-analysis.md
└── YYYY-MM-DD-follow-up-email.md
```

---

## NOTION SYNC TRIGGER

**Condition:** Only when call type is **EXISTING CLIENT**

**What gets sent:** Executive Summary file only

**Example:**
```
Transcript: ian-konyac-uysp/CALL-TRANSCRIPTS/2025-10-24-weekly-sync-transcript.txt
    ↓
I create: ian-konyac-uysp/CALL-TRANSCRIPTS/2025-10-24-weekly-sync-exec-summary.md
    ↓
Notion sync triggers → Add to [Client Name] record in Notion
```

---

## DECISION TREE (Visual)

```
┌─ Is this a BUSINESS call?
│  ├─ YES: First/initial contact? → B2B PROSPECT
│  │        └─ Route: /clients/b2b/prospects/[NAME]/
│  │           Notion: NO
│  │
│  └─ YES: Ongoing project/client? → B2B EXISTING
│           └─ Route: /clients/b2b/[CLIENT]/CALL-TRANSCRIPTS/
│              Notion: YES ✅
│
└─ NO: Is this a COACHING call?
   ├─ YES: First/initial inquiry? → COACHING PROSPECT
   │        └─ Route: /clients/coaching/prospects/[NAME]/
   │           Notion: NO
   │
   └─ YES: Ongoing coaching? → COACHING EXISTING
            └─ Route: /clients/coaching/[CLIENT]/CALL-TRANSCRIPTS/
               Notion: YES ✅
```

---

## EDGE CASES

### Case 1: "Prospect mentions existing project"
**Rule:** If they're discussing their own existing project (not yours), and you're advising → Coaching, not B2B
**Decision:** Depends on YOUR role - is this advisory or sales?

### Case 2: "Hybrid business + coaching"
**Rule:** Classify by PRIMARY focus (>60% of call content)
**Decision:** Which took more time/depth? That's the type.

### Case 3: "Very short call, unclear context"
**Rule:** Ask for clarification OR default to most likely based on participants
**Decision:** If unclear, flag for manual review

### Case 4: "Multiple clients mentioned"
**Rule:** Route to PRIMARY client (most frequently mentioned)
**Decision:** If truly split, might need two summaries

---

## CONFIDENCE LEVELS

### HIGH CONFIDENCE (Act immediately)
- Clear business discussion + known client name
- Clear coaching inquiry + new prospect
- Recent call with ongoing engagement references

### MEDIUM CONFIDENCE (Verify before routing)
- Business/coaching mix, but one dominates
- Client name unclear, but context matches
- First call, but clear value proposition

### LOW CONFIDENCE (Ask for clarification)
- Ambiguous business vs coaching
- Multiple clients equally mentioned
- Context unclear from transcript alone

---

**Status:** ✅ Ready for Implementation
