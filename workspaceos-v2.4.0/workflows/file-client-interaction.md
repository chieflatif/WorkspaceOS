---
type: workflow
status: active
created: 2025-10-30 20:00
updated: 2025-10-30 21:30
tags: [workflow, client-management, filing, single-source-truth]
relations:
  - ../templates/CLIENT-RECORD-template.md
  - ../clients/README.md
  - ../.cursor/rules/file-organization.mdc
summary: "Workflow for logging client interactions - append to CLIENT-RECORD.md with timestamp"
doc-type: system-context
---

# Workflow: File Client Interaction

## Trigger Phrases

**Voice:**
- "I just had a call with [client]"
- "File this for [client]"
- "Update [client] record"
- "Just sent [deliverable] to [client]"

**Command:** `/file-client-work`

---

## Purpose

Maintain single source of truth for every client. Append timestamped interactions to CLIENT-RECORD.md. Ensures "Where are we with [client]?" is always accurate.

---

## Execution

### 1. Load/Create CLIENT-RECORD.md

**Find:** `clients/[type]/[client-name]/CLIENT-RECORD.md`

**If doesn't exist:**
- Create from template
- Set up folder structure (README, CALL-TRANSCRIPTS/, DELIVERABLES-SENT/)

### 2. Append Interaction to Log

**Add at TOP** (newest first):

```markdown
### YYYY-MM-DD HH:MM - [Call/Email/Meeting/Deliverable]

**What Happened:**
[2-4 sentence summary]

**Decisions:**
- [Key decisions made]

**Action Items:**
- [ ] [My action] - Due: YYYY-MM-DD
- [ ] [Their action] - Due: YYYY-MM-DD

**Files:**
- [DELIVERABLES-SENT/YYYY-MM-DD-filename.md]
- [CALL-TRANSCRIPTS/YYYY-MM-DD-call.txt]

**Next:**
[What happens next]
```

### 3. Update Current Status

**At top of CLIENT-RECORD.md:**

```yaml
Last Updated: YYYY-MM-DD
Where We Are: [Update with latest state]
Next Action: [What needs to happen]
Next Meeting: [Date if known]
Open Issues: [Any blockers]
```

### 4. File Artifacts

**If deliverable/transcript created:**

File in appropriate subfolder:
- `DELIVERABLES-SENT/YYYY-MM-DD-[name].md`
- `CALL-TRANSCRIPTS/YYYY-MM-DD-[type].txt`
- `PROPOSALS/YYYY-MM-DD-[name].md`

**Frontmatter for artifacts:**
```yaml
---
type: [client-deliverable/transcript/proposal]
status: sent
created: YYYY-MM-DD HH:MM
client: [client-name]
relations:
  - ../CLIENT-RECORD.md
summary: "Brief description"
---
```

### 5. Sync Tasks

**If action items created:**
- Add high-priority tasks to `personal-context/master-task-list.md`
- Link back to CLIENT-RECORD.md

### 6. Validate

```bash
./scripts/quick-validate.sh clients/[type]/[client-name]/CLIENT-RECORD.md
```

### 7. Confirm

```
✅ Client interaction logged: [Client Name]

📅 YYYY-MM-DD HH:MM
🔖 [Interaction Type]
📁 CLIENT-RECORD.md updated

Next: [Next action]
```

---

## Key Principles

**Single source of truth:**
- All client context in CLIENT-RECORD.md
- Newest entries at top
- Every interaction timestamped

**System of record:**
- What happened
- What was decided
- What's next
- Keep it simple

**Files linked, not duplicated:**
- Deliverables filed in subfolders
- Linked from interaction log
- Don't duplicate content

---

## Context Loading

**Required:**
- CLIENT-RECORD.md (current state)
- file-organization.mdc (filing rules)

**Optional:**
- Previous interactions (for context)
- Master task list (if creating tasks)

---

## Output

**Primary:**
- CLIENT-RECORD.md updated
- Artifacts filed
- Conversational confirmation

**NO separate summary docs**

---

## Example

```
User: "I just had a call with Ben Fallon"

Agent: [Opens clients/b2b/prospects/ben-fallon-hpe/CLIENT-RECORD.md]
       "What happened on the call?"

User: "Discovery call about FY27 partnership. Sending positioning brief. Follow-up next week."

Agent: [Appends to log]:

### 2025-10-30 14:30 - Discovery Call

**What Happened:**
Discovery call re: FY27 Accelerate Program partnership. Strong interest in AI-native GTM training for HPE sales teams.

**Decisions:**
- Will send positioning brief
- Target follow-up: Week of Nov 4

**Action Items:**
- [ ] Send positioning brief - Due: 2025-11-01
- [ ] Ben to review with exec team - Due: 2025-11-08

**Files:**
- DELIVERABLES-SENT/2025-10-30-positioning-brief.md

**Next:**
Send brief, wait for exec feedback, schedule follow-up

[Updates Current Status section]

✅ Client interaction logged: Ben Fallon
📅 2025-10-30 14:30
🔖 Discovery Call
📁 CLIENT-RECORD.md updated
Next: Send positioning brief by Nov 1
```

---

**Last Updated:** 2025-10-30  
**Status:** ACTIVE
