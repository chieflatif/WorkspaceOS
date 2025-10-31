---
type: client-record
status: active
created: YYYY-MM-DD HH:MM
updated: YYYY-MM-DD HH:MM
tags: [client-record, [client-type], single-source-truth]
client-name: [Client Full Name]
client-type: [b2b/coaching/prospect]
engagement-status: [prospect/active/completed/paused]
relations:
  - ../README.md
  - ../../personal-context/master-task-list.md
summary: "Single source of truth for [Client Name] - all interactions, status, next steps"
doc-type: system-context
---

# Client Record: [Client Full Name]

**Single source of truth - System of record**

---

## Current Status

**Last Updated:** YYYY-MM-DD

**Where We Are:**  
[2-3 sentences: current project state, what we're working on]

**Next Action:**  
[What needs to happen next]

**Next Meeting/Deadline:**  
[Date and purpose, or "TBD"]

**Open Issues:**  
[Any blockers, questions, or concerns - "None" if clear]

---

## Interaction Log

**Format:** Newest at top, reverse chronological

---

### YYYY-MM-DD HH:MM - [Type: Call/Email/Meeting/Deliverable]

**What Happened:**  
[Brief summary of interaction]

**Decisions:**  
- [Decision 1]
- [Decision 2]

**Action Items:**  
- [ ] [My action] - Due: YYYY-MM-DD
- [ ] [Their action] - Due: YYYY-MM-DD

**Files:**  
- [DELIVERABLES-SENT/YYYY-MM-DD-filename.md]
- [CALL-TRANSCRIPTS/YYYY-MM-DD-call.txt]

**Next:**  
[What happens next as result of this]

---

### YYYY-MM-DD HH:MM - [Previous Interaction Type]

**What Happened:**  
[Summary]

**Decisions:**  
- [List]

**Action Items:**  
- [x] ~~[Completed]~~
- [ ] [Open]

**Files:**  
- [Links]

**Next:**  
[What's next]

---

## Client Info

**Company:** [Company Name]  
**Role:** [Their Title]  
**Contact:** [Email, phone if relevant]

**Engagement Type:** [Retainer/Project/Hourly/Coaching]  
**Start Date:** YYYY-MM-DD

---

## Folder Structure

```
[client-name]/
├── CLIENT-RECORD.md (this file)
├── README.md
├── CALL-TRANSCRIPTS/
├── DELIVERABLES-SENT/
├── PROPOSALS/
└── WORKING-DOCUMENTS/
```

---

**Usage:**
- Every interaction → Append to log with timestamp
- Before meeting → Read for context
- After work → Update Current Status
