---
type: workflow
status: active
created: 2025-10-30 21:15
updated: 2025-10-30 21:15
tags: [workflow, project-management, status-updates, single-source-truth]
relations:
  - ../templates/STATUS-template.md
  - ../projects/README.md
  - ../.cursor/rules/file-organization.mdc
summary: "Workflow for updating project STATUS.md file - maintains single source of truth for project state"
---

# Workflow: Update Project Status

## Trigger Phrases

**Voice-driven natural language:**
- "Where are we with [project]?"
- "Update [project] status"
- "What's the status of [project]?"
- "We just completed [milestone] for [project]"

**Command (backup):**
- `/update-project-status`

## Purpose

Maintain single source of truth for every project by updating STATUS.md with current state, progress, and recent activity. Ensures "Where are we with [project]?" always has accurate answer.

## Execution Steps

### Step 1: Identify Project

**Ask:** "Which project?"

**Locate project folder:**
- `projects/active/[project-name]/`

**If project folder doesn't exist:**
- Create folder structure:
  ```
  projects/active/[project-name]/
  ├── STATUS.md (from template)
  ├── README.md
  ├── DELIVERABLES/
  ├── SUPPORTING-MATERIALS/
  └── WORKING-DOCUMENTS/
  ```

**If STATUS.md doesn't exist:**
- Use template: `templates/STATUS-template.md`
- Initialize with project details
- Set up activity log

---

### Step 2: Determine Update Type

**Ask:** "What changed?" or "What type of update?"

**Update types:**
- **Progress update** (% complete, phase change)
- **Milestone completed** (major checkpoint reached)
- **Activity/work done** (development, research, decision made)
- **Status check** ("Where are we?" - just read and summarize, no update)
- **Blocker identified** (something preventing progress)
- **Timeline change** (dates shifted)

---

### Step 3: Update Current Status Section

**In STATUS.md, update:**

**Last Updated:** [Current date]

**Phase:** [Update if changed: Research / Planning / Development / Testing / Deployment]

**Where We Are:**
[Update with latest state based on what changed]

**Progress:** [Update % if changed]

**Next Milestone:** [Update if approaching or changed]

**Next Action:** [What needs to happen next]

**Blockers:** [Add/remove/update blockers]

---

### Step 4: Append to Activity Log

**If work was done (not just status check):**

Add new entry at TOP of Activity Log:

```markdown
---

### [YYYY-MM-DD HH:MM] - [Activity Type]

**What Changed:**
[Description of what was done, decided, or updated]

**Why:**
[Context or reason - why was this done now?]

**Impact:**
[How this affects the project - unlocks what, changes what]

**Files Modified:**
- [Link to any files created/updated: ./DELIVERABLES/file.md]

**Next Steps:**
[What this enables or requires next]

---
```

**Activity types:**
- Development work completed
- Research findings
- Decision made
- Milestone reached
- Blocker identified/resolved
- Timeline adjusted
- Deliverable completed

---

### Step 5: Update Milestones (If Applicable)

**If milestone completed:**
- Move from "In Progress" to "Completed"
- Add completion date
- Update progress %

**If new milestone identified:**
- Add to "Planned" section
- Set target date

**If milestone date changed:**
- Update target date
- Note reason in activity log

---

### Step 6: Update Active Tasks (If Applicable)

**If tasks completed:**
- Mark with ✅ or move to completed section

**If new tasks identified:**
- Add to appropriate priority section
- Set due dates
- **Also add to master-task-list.md** with link back to this STATUS.md

**If tasks blocked:**
- Note in blockers section
- Update task status

---

### Step 7: Update Frontmatter

**In STATUS.md frontmatter:**

```yaml
updated: YYYY-MM-DD HH:MM  (current timestamp)
project-type: [active/paused/completed]  (update if changed)
```

---

### Step 8: Sync with Master Task List

**If tasks were added/completed:**

Update `personal-context/master-task-list.md`:
- Add new high-priority tasks with link to this STATUS.md
- Mark completed tasks as done
- Update project status reference

---

### Step 9: Validate

**Run validation:**
```bash
./scripts/quick-validate.sh projects/active/[project-name]/STATUS.md
```

**Check:**
- ✅ Frontmatter complete
- ✅ Timestamp format correct
- ✅ Activity log entry added (if applicable)
- ✅ Current Status updated
- ✅ Cross-references valid

---

### Step 10: Confirm with User

**If status check ("Where are we?"):**

Respond conversationally with summary from STATUS.md:

```
[Project Name] Status:

Phase: [Phase]
Progress: [X%]

Where we are:
[Summary from STATUS.md]

Next action: [What needs to happen next]

Blockers: [List if any]

Last updated: [Date]
```

**If status update (work was done):**

```
✅ [Project Name] status updated

📅 Updated: [YYYY-MM-DD HH:MM]
📊 Activity logged: [Activity type]

Current state:
[Brief summary]

Progress: [X%]
Next: [Next action]

STATUS.md is your single source of truth for this project.
```

---

## Context Loading

**Required:**
- STATUS.md (current state for this project)
- Project folder structure (to know what exists)
- Master task list (to sync tasks)

**Optional:**
- README.md (for project overview context)
- Recent deliverables (to inform progress %)

---

## Output

**Primary:**
- STATUS.md updated (current status + activity log)
- Master task list synced (if tasks changed)
- Conversational summary (if status check)

**NO additional documents:**
- No separate status report
- No update summary doc
- Single source of truth = STATUS.md

---

## Success Criteria

- ✅ STATUS.md always reflects current state
- ✅ "Where are we with [project]?" answered by reading STATUS.md
- ✅ Activity log shows what changed and why
- ✅ Tasks synced with master task list
- ✅ Progress % realistic and up-to-date
- ✅ Validation passed

---

## Edge Cases

**Project just starting:**
- Initialize STATUS.md from template
- Set phase: Research or Planning
- Progress: 0-10%
- Define first milestone

**Project completed:**
- Update project-type: active → completed
- Set progress: 100%
- Add completion date
- Final activity log entry summarizing outcome

**Project paused:**
- Update project-type: active → paused
- Note reason in activity log
- Identify what's needed to resume

**Multiple updates same day:**
- Each gets separate activity log entry with HH:MM timestamp
- Update "Current Status" to reflect latest state

**Blocker identified:**
- Add to "Blockers" section in Current Status
- Create activity log entry explaining blocker
- Flag in master task list if affects high-priority tasks

---

## Integration with Other Workflows

**Flows from:**
- "Where are we?" questions (status check)
- Project work completion (status update)
- Session wrap-up (validate recent project work)

**Flows into:**
- Meeting prep ("Prepare for call about [project]" → reads STATUS.md)
- Task prioritization ("What should I work on?" → checks STATUS.md for next actions)
- Client updates (summarize STATUS.md for client communication)

---

## Example Execution

```
User (voice): "Where are we with the UYSP project?"

Agent: [Reads projects/active/uysp/STATUS.md]

"UYSP Project Status:

Phase: Development
Progress: 65%

Where we are:
Core AI agent architecture is complete. Currently integrating project management features and testing 2-way messaging system with Ian. MVP is on track for November launch.

Next action: Complete project status tracking feature and schedule demo with Ian

Blockers: None currently

Last updated: 2025-10-28"

---

User: "We just completed the 2-way messaging integration"

Agent: "Got it. Updating UYSP status..."

[Updates STATUS.md]:
- Current Status → "Where we are" updated
- Progress → 70% (up from 65%)
- Activity Log → New entry for messaging integration completion
- Next Action → Updated to next milestone

"✅ UYSP Project status updated

📅 Updated: 2025-10-30 21:20
📊 Activity logged: Development work completed (2-way messaging integration)

Current state:
2-way messaging with Ian is now fully functional. MVP feature set 85% complete. Ready to begin user testing phase.

Progress: 70%
Next: Schedule user testing session with Ian

STATUS.md is your single source of truth for UYSP."
```

---

**Last Updated:** 2025-10-30  
**Status:** ACTIVE  
**Tested:** Not yet tested in production  
**Estimated Execution Time:** 3-5 minutes per update







