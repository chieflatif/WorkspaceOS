---
type: reference
status: active
created: 2025-10-30 20:00
updated: 2025-10-30 21:00
tags: [commands, reference, workflows, aspirational]
relations:
  - ../workflows/README.md
  - ../.cursor/MEMORY-DEFINITIONS.md
  - ../knowledge/governance/BEHAVIORAL-CASCADE-PYRAMID.md
summary: "Reference for slash commands to implement in Cursor Settings - voice-first design with commands as backup"
doc-type: reference
---

# Slash Commands Reference

**NOTE:** These commands must be manually registered in Cursor Settings (Project Commands or User Commands). This document is a reference only - commands do not auto-register from this file.

**Voice-first design:** Natural language is primary trigger. Commands are backup/convenience for critical workflows.

## Purpose

Slash commands provide express-button cascade activation - faster than typing full prompts, enforces proper cascade flow (memories → .mdc → SOP§ → execute).

**How they work:**
1. User types `/command`
2. Pattern match triggers this .mdc file
3. .mdc triggers appropriate memories (Tier 2)
4. Memories trigger other .mdc files (Tier 3)
5. .mdc files load SOP§ procedures (Tier 4)
6. Execute workflow

**Result:** Instant workflow execution with guaranteed cascade compliance

---

## LinkedIn Content Commands

### /weekly-posts
**Trigger:** User types `/weekly-posts`

**What it does:**
Execute the LinkedIn weekly posting workflow - creates complete content package for the week (3 business posts + 2 avatar videos + comments + carousels + lead magnets).

**Cascade flow:**
```
/weekly-posts
    ↓
Memory #5: Context Assembly Request
    ↓
linkedin-weekly-posting-workflow.md
    ↓
Loads: CONTENT-CALENDAR.md (assignments)
Loads: Brand voice (personal-context/communication/)
Loads: Expert criteria (expert-systems/TIER-2-POSTING-SYSTEM/)
Loads: Algorithm strategy (RESEARCH/linkedin-algorithm/SYNTHESIS.md)
Loads: Engagement psychology (RESEARCH/engagement-psychology/SYNTHESIS.md)
Loads: Pillar research (relevant to each post)
    ↓
Creates: week-of-[date]/ folder with all content
Updates: CONTENT-CALENDAR.md (status changes)
```

**Prerequisites:** Week must be planned (assignments in calendar)

**Output:** 10-15 files in SCHEDULED/week-of-[date]/ (posts, comments, scripts, carousels, lead magnets)

**Timeline:** 20-30 minutes for full week

---

### /plan-content
**Trigger:** User types `/plan-content`

**What it does:**
Execute LinkedIn weekly planning workflow - suggests 3-5 content options for each posting slot, user selects, calendar is updated.

**Cascade flow:**
```
/plan-content
    ↓
Memory #4: Need To & Should We
    ↓
linkedin-weekly-planning.md
    ↓
Loads: CONTENT-CALENDAR.md (current week, strategy)
Scans: IDEAS/pillar-*/ (all idea files by readiness)
Scans: SERIES/ (active series needing continuation)
    ↓
Suggests: Options by day (Mon story, Wed educational, Fri hot-topic, Tue/Thu videos)
User selects: Assignments
Updates: CONTENT-CALENDAR.md (⚪ → 🟡 assigned)
Updates: Idea files (status: in-progress)
```

**Output:** Conversational suggestions + calendar updated with assignments

**Timeline:** 5-10 minutes

---

### /capture-idea
**Trigger:** User types `/capture-idea [topic]` or just `/capture-idea`

**What it does:**
Execute idea capture workflow - files LinkedIn content idea in appropriate pillar folder with proper frontmatter and cross-references.

**Cascade flow:**
```
/capture-idea
    ↓
Memory #9: File & Organize Properly
    ↓
capture-linkedin-idea.md
    ↓
Asks: Which pillar? (personal-story, ai-workflows, sales-matrix, development)
Asks: Series or standalone?
Asks: Ready or draft?
    ↓
Creates: IDEAS/[pillar]/[idea-name].md
Updates: IDEAS/README.md (idea count)
Cross-refs: Links to calendar, pillar README, related research
```

**Output:** Idea file created, cross-referenced, ready for planning

**Timeline:** 3-5 minutes

---

### /post-now
**Trigger:** User types `/post-now [topic]` or just `/post-now`

**What it does:**
Execute single post creation workflow - creates one LinkedIn post on-demand with full context loading (brand voice, expert criteria, algorithm strategy).

**Cascade flow:**
```
/post-now
    ↓
Memory #5: Context Assembly Request
    ↓
create-linkedin-post.md
    ↓
Asks: Use existing idea or create from scratch?
Asks: Post type? (story, educational, hot-topic, video)
Asks: Which pillar?
    ↓
Loads: Same context as weekly workflow (voice, criteria, strategy, research)
Creates: Post (≤400 lines) + first comment
Optional: Carousel/lead magnet
Files: POSTED/ or SCHEDULED/ (depending on timing)
```

**Output:** Single post ready to publish

**Timeline:** 8-12 minutes

---

## System Commands

### /wrap-up
**Trigger:** User types `/wrap-up`

**What it does:**
Execute session wrap-up workflow - validates all docs created this session, checks scripts were run, cross-references files, creates session report.

**Cascade flow:**
```
/wrap-up
    ↓
Memory #12: Validate & Maintain Graph
    ↓
session-wrap-up.md (workflow - TO BE CREATED)
    ↓
Lists: All docs created this session (git diff or timestamps)
Validates: Frontmatter complete? Cross-refs added? Filed correctly?
Checks: Scripts run? (quick-validate.sh, auto-backup.sh)
Creates: docs/session-reports/YYYY-MM-DD-[topic].md
Updates: Knowledge graph (cross-ref session report)
```

**Output:** Session report (system doc, 200-400 lines), all files validated

**Timeline:** 5-10 minutes

---

### /health
**Trigger:** User types `/health`

**What it does:**
Execute workspace health check workflow - runs automated-maintenance.sh, summarizes critical issues, suggests fixes.

**Cascade flow:**
```
/health
    ↓
Memory #12: Validate & Maintain Graph
    ↓
workspace-health-check.md (workflow - TO BE CREATED)
    ↓
Runs: ./scripts/automated-maintenance.sh
Summarizes: Critical issues, warnings, info (conversational, ≤200 lines)
Suggests: Fixes for critical issues
```

**Output:** Health summary in conversation (NO doc unless requested)

**Timeline:** 2-5 minutes

---

### /validate
**Trigger:** User types `/validate [file]` or just `/validate`

**What it does:**
Run quick-validate.sh on specified file or all recent files.

**Cascade flow:**
```
/validate
    ↓
Memory #12: Validate & Maintain Graph
    ↓
file-operations.mdc → SOP§3.1
    ↓
Runs: ./scripts/quick-validate.sh [file]
Reports: Pass/Fail with specific errors
```

**Output:** Validation results in conversation

**Timeline:** <1 minute

---

### /backup
**Trigger:** User types `/backup`

**What it does:**
Run auto-backup.sh (commit + push to git).

**Cascade flow:**
```
/backup
    ↓
Memory #11: Protect Core Files
    ↓
Runs: ./scripts/auto-backup.sh
Reports: Commit message, files changed, push status
```

**Output:** Backup confirmation in conversation

**Timeline:** <1 minute

---

## Cascade & Debug Commands

### /cascade-check
**Trigger:** User types `/cascade-check`

**What it does:**
Verify complete cascade flow: Memories injected → .mdc files read → SOP§ identified → executed correctly.

**Self-check compliance:**
```
/cascade-check
    ↓
Verifies:
  ✅ Tier 1: User Rules loaded?
  ✅ Tier 2: Which memories injected?
  ✅ Tier 3: Which .mdc files read?
  ✅ Tier 4: Which SOP§ procedures executed?
    ↓
Reports: Complete cascade trace OR failure point
```

**Output:** Cascade flow diagram in conversation

**Use case:** Debugging when workflows don't trigger properly

---

### /find-context
**Trigger:** User types `/find-context [topic]`

**What it does:**
Search knowledge graph for all context on a topic (for orchestration/debug).

**Cascade flow:**
```
/find-context [topic]
    ↓
Memory #5: Context Assembly Request
    ↓
workspace-intelligence.mdc
    ↓
Searches:
  - personal-context/ (voice, preferences, business methodology)
  - knowledge/ and knowledge-new/ (domain expertise)
  - projects/active/ (current work)
  - clients/ (client context if name mentioned)
  - workflows/ (relevant workflows)
    ↓
Reports: All related files with summaries
```

**Output:** Context map in conversation (links to relevant files)

**Use case:** "Find all context on [client]" or "What do we know about [topic]?"

---

## LinkedIn Research & Synthesis Commands

### /synthesize-research
**Trigger:** User types `/synthesize-research [topic]`

**What it does:**
Execute research synthesis workflow - files new research and creates/updates SYNTHESIS.md.

**Cascade flow:**
```
/synthesize-research
    ↓
Memory #9: File & Organize Properly
    ↓
synthesize-content-pillar-research.md
    ↓
Asks: Which topic? (algorithm, engagement-psychology, etc.)
Files: RESEARCH/[topic]/[research-doc].md
Creates/Updates: RESEARCH/[topic]/SYNTHESIS.md
Updates: RESEARCH/README.md
```

**Output:** Research filed, synthesis updated (system doc)

**Timeline:** 10-15 minutes

---

## Command Usage Patterns

### Express Cascade Activation
Instead of:
```
User: "I need to create this week's LinkedIn posts. Can you load the content calendar, check what's assigned, load my brand voice, load the expert posting criteria, load the algorithm research, load the engagement psychology research, then create all the posts with comments and carousels?"
```

Just:
```
User: /weekly-posts
```

**Result:** Same execution, guaranteed cascade, faster input

---

### Workflow Discovery
User doesn't need to remember exact workflow names or trigger phrases.

Instead of remembering:
- "Execute the LinkedIn weekly posting workflow"
- "Run weekly content planning"
- "Capture idea using the idea capture workflow"

Just type:
- `/weekly-posts`
- `/plan-content`
- `/capture-idea`

**Result:** Discoverable, memorable, faster

---

### Cascade Enforcement
Slash commands guarantee proper cascade flow:

1. Pattern match (this .mdc file)
2. Trigger memories (Tier 2)
3. Load .mdc files (Tier 3)
4. Execute SOP§ (Tier 4)

**vs. natural language which might:**
- Skip memory trigger
- Miss .mdc file
- Guess instead of loading SOP§

**Result:** Slash commands = reliable cascade compliance

---

## Command Reference Quick List

**LinkedIn Content:**
- `/weekly-posts` - Create full week package
- `/plan-content` - Plan this week's posts
- `/capture-idea` - File content idea
- `/post-now` - Create single post

**System:**
- `/wrap-up` - Session wrap-up
- `/health` - Health check
- `/validate` - Run validation
- `/backup` - Git backup

**Cascade & Debug:**
- `/cascade-check` - Verify cascade flow
- `/find-context` - Search knowledge graph

**Research:**
- `/synthesize-research` - File and synthesize research

---

## Integration with Four-Tier Architecture

```
User types: /weekly-posts
    ↓
Tier 3 (this .mdc): Pattern match, route to workflow
    ↓
Tier 2 (Memories): Context Assembly Request triggers
    ↓
Tier 3 (.mdc files): linkedin-weekly-posting-workflow.md loads
    ↓
Tier 4 (SOP§): Procedures executed from SOP Library
    ↓
Result: Complete weekly package created
```

**Key benefit:** Commands sit at Tier 3, trigger full cascade automatically

---

## Adding New Commands

**To add a new command:**

1. **Define trigger pattern**
   - Choose memorable slash command
   - Example: `/meeting-prep`

2. **Document what it does**
   - Clear description of workflow
   - Expected output
   - Timeline estimate

3. **Map cascade flow**
   - Which memories trigger?
   - Which .mdc files load?
   - Which SOP§ procedures execute?

4. **Add to this file**
   - Under appropriate category
   - Include full cascade documentation

5. **Test**
   - Type command
   - Verify cascade triggers
   - Check output matches expectation

---

## Success Metrics

**Commands are working when:**

1. ✅ User types `/weekly-posts` → Full package created in 20-30 min
2. ✅ User types `/plan-content` → Options suggested, calendar updated
3. ✅ User types `/capture-idea` → Idea filed, cross-referenced
4. ✅ User types `/health` → Health report in conversation (no doc)
5. ✅ User types `/cascade-check` → Full cascade trace shown

**Commands have failed if:**

- ❌ Command doesn't trigger workflow
- ❌ Cascade skips tiers (goes straight to execution)
- ❌ Context not loaded (posts without brand voice)
- ❌ User needs to remember exact phrases (not discoverable)

---

**Status:** ACTIVE (created 2025-10-30)  
**Next:** Test all commands with real workflows  
**Related:** BEHAVIORAL-CASCADE-PYRAMID.md, specialized-workflows.mdc
