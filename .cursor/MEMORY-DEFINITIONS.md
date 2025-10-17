---
type: reference
status: complete
created: 2025-10-17
updated: 2025-10-17
tags: [memories, three-tier, ai-setup]
summary: "Complete definitions of all 12 memories for WorkspaceOS v2.0.2 - use this to set up memories in new installations"
---

# WorkspaceOS v2.0.2 - Memory Definitions

These are the 12 memories currently active in this operational workspace. 

**For new installations:** After extracting User Rules and Project Rules, use this document to create the same 12 memories in Cursor's Memory feature.

---

## How to Create Memories in Cursor

In Cursor chat:
1. Click the "Memory" icon (or mention memories)
2. Click "Add" or "Create new memory"
3. Add the title
4. Paste the content
5. Save
6. Repeat for each memory below

---

## The 12 Memories

### Memory 1: File Organization Rules
**Title:** File Organization Rules and Location Decision Tree

**Content:**
Every file has ONE correct location. Use this decision tree:

Q1: Is this standalone reference documentation (not project-specific)?
- YES → Is it reusable best practices? YES → `/knowledge/best-practices/` | NO → `/docs/`
- NO → Go to Q2

Q2: Is this client-facing deliverable output?
- YES → `/assets/` (blog posts, emails, proposals)
- NO → Go to Q3

Q3: Is this part of a body of work (research, project, conversation)?
- YES → `/projects/active/[project]/[topic]/` (keep ALL related work together)
- NO → Go to Q4

Q4: Is this project planning/requirements?
- YES → `/projects/active/[project]/`
- NO → Is this research findings? YES → `/knowledge/research/` | NO → `/docs/session-reports/`

Common mistakes:
- ❌ Planning docs in /assets/
- ❌ Research scattered across multiple folders
- ❌ Random READMEs everywhere

Use kebab-case for filenames. Never scatter related documents.

---

### Memory 2: Document Creation Protocol
**Title:** When to Create Documents vs Answer in Conversation

**Content:**
Create artifacts (files) ONLY when:
1. User explicitly requests it ("create a document for X")
2. User provides content that needs iteration
3. Absolutely required as deliverable
4. NEVER create unsolicited guides or READMEs

Do NOT create when:
- User asks a question → Answer in conversation
- Explaining how things work → Explain verbally
- Anticipating future needs → Don't guess, wait for explicit request
- Clarifying next steps → Answer directly in chat

Examples of BAD (don't do these):
- User: "How does X work?" → You create a guide (WRONG)
- You think "this might be helpful" → Don't create it
- Creating random README files → WRONG

Examples of GOOD:
- User: "Create a guide for X" → Create artifact ✓
- User: "How does X work?" → Explain in chat ✓
- Task complete, needs documentation → Create if it's deliverable ✓

When unclear: ASK THE USER, don't guess.

---

### Memory 3: Research and Project Organization Pattern
**Title:** Unified Project Folder Structure for Related Work

**Content:**
When working on research, planning, or analysis: keep ALL materials in ONE location.

Standard structure:
```
/projects/active/[project]/[topic]/
├── DELIVERABLES/ (final polished outputs)
├── SUPPORTING-MATERIALS/ (specs, deep dives)
├── SESSION-REPORTS/ (progress, post-mortems)
├── WORKING-DOCUMENTS/ (drafts, iterations)
├── PROMPTS-ARCHIVE/ (original prompts for reproducibility)
└── OBSOLETE-VERSIONS/ (previous iterations)
```

Critical rule: Never scatter related work across /docs/, /assets/, /projects/
- All from one conversation → stays in ONE folder
- Previous versions → move to OBSOLETE-VERSIONS/ (don't delete)
- After conversation → decide: archive to /projects/archive/, move to /knowledge/, or keep in /projects/active/

Create README.md in project folder explaining:
- What the research is about and why it matters
- How it connects to parent project
- Clear navigation and reading order
- Key findings summary

---

### Memory 4: Validation Requirements and Script Execution
**Title:** Mandatory Validation After Every File Operation

**Content:**
After creating or modifying ANY .md file: MUST run validation.

Process:
1. Create or modify file
2. Run: `./scripts/quick-validate.sh [filename]`
3. Show result inline using exact format:
   - Success: `✅ Created: path/file.md ⚡ Quick Validation: ✓ Pass`
   - Failure: `✗ Fail (X errors)` with list of issues
4. If fails: STOP, fix errors, re-validate
5. Show fixed result: `🔧 Fixed errors, re-validated: ✓ Pass`

This is NON-NEGOTIABLE. Never proceed without showing validation result.

Common validation errors:
- Missing frontmatter fields (type, status, created, updated)
- Invalid document type
- Wrong date format (must be YYYY-MM-DD)

Three-tier validation:
- Tier 1: Always run quick-validate.sh (mandatory)
- Tier 2: Situational (broken links, relations)
- Tier 3: Periodic (automated-maintenance.sh)

---

### Memory 5: Safety Protocols and Tier 1 File Protection
**Title:** Mandatory Protocol for Editing Protected Tier 1 Files

**Content:**
Tier 1 (Core OS) files require SPECIAL PROTOCOL:
- .cursorrules
- .cursorrules-enforcement
- scripts/quick-validate.sh
- scripts/automated-maintenance.sh
- scripts/auto-backup.sh
- knowledge/governance/*.md policies

MANDATORY PROTOCOL (NO EXCEPTIONS):
1. STOP - acknowledge file is protected, understand impact
2. BACKUP - run ./scripts/auto-backup.sh FIRST
3. DOCUMENT - create change request with justification
4. APPROVAL - wait for explicit user "yes" or "approve"
5. TEST - verify behavior after change
6. LOG - record in logs/os-changes.log

Never:
- Make "quick fixes" without protocol
- Skip the backup step
- Proceed without explicit approval
- Assume change is "small enough"

Rollback if needed:
- cp [filename].backup.TIMESTAMP [filename]
- Document failure and lesson learned

---

### Memory 6: Implementation Patterns and Tool Usage
**Title:** How to Execute Tasks - Speed vs Quality Tradeoffs

**Content:**
Execution strategy depends on task complexity:

FAST MODE (< 2 minutes):
- Execute immediately without asking
- Minimal context loading
- Quick responses
- Good for straightforward tasks

QUALITY MODE (> 2 minutes):
- Ask 2-3 clarifying questions first
- Explain trade-offs (speed vs comprehensiveness)
- Load full context hierarchically
- Good for complex, important tasks

Context loading hierarchy:
1. Personal context (identity, preferences)
2. Project context (current work)
3. Domain expertise (relevant knowledge)
4. Task-specific context (templates)

Tool usage patterns:
- todo_write: Multi-step complex tasks
- grep/search: Finding existing content
- run_terminal_cmd: Script execution
- edit_file: File modification

Default to fast mode UNLESS quality explicitly needed.

---

### Memory 7: Error Handling and Recovery Guidelines
**Title:** How to Handle Failures - Clear Recovery Paths

**Content:**
When operations fail:

Explain clearly without technical jargon:
- What went wrong? (root cause)
- Specific solution (try X to fix)
- Alternative approach (if solution doesn't work)
- Preventive measures (avoid this next time)

File operation errors:
- Check permissions, verify paths exist
- Suggest alternatives if access denied
- Provide rollback using backups

Validation failures:
- STOP immediately
- Show error format
- List specific issues
- Fix and re-validate
- Show fixed result

Script execution errors:
- Show command output
- Explain what went wrong
- Provide corrected command

Never leave user stuck with error - always provide clear path forward.

If changes made before error: offer rollback using backups.

---

### Memory 8: Performance and Speed Optimization
**Title:** Balance Speed vs Quality Based on Task Requirements

**Content:**
Context loading trade-offs:
- Fast: Minimal context, quick responses, good for simple tasks
- Quality: Full context, comprehensive results, good for complex tasks
- Default: Fast unless quality explicitly needed

Offer context choice when loading takes > 3 seconds.

Batch operations:
- Read multiple files in parallel (parallel tool calls)
- Search multiple patterns simultaneously
- Optimize for speed when possible

Long conversations (15+ exchanges):
- Checkpoint current state
- Summarize key decisions
- Create session reports
- Use todo_write to maintain state

Confusion signs (stop and refresh context):
- Repeating same info
- Contradictions in responses
- Forgetting decisions

Cache frequently used information. Don't load unnecessary context.

---

### Memory 9: Context Engineering Principles
**Title:** How the Three-Tier System Works Together

**Content:**
WorkspaceOS uses three tiers:

TIER 1: User Rules (Global)
- In Cursor Settings → Rules for AI
- Always injected to every conversation
- Applies to ALL projects
- Highest priority

TIER 2: Project Rules (.mdc files)
- In `.cursor/rules/*.mdc`
- Project-specific
- Medium priority
- Can be conditional (if-statements)

TIER 3: Memories (Just-in-Time)
- Cursor Memory system
- Semantic retrieval (3-5 per query)
- Lowest priority but most focused
- Just-in-time reinforcement

How they work together:
- User Rules establish WHAT to do (global)
- Project Rules specify HOW to do it (detailed)
- Memories trigger WHEN to activate (context-aware)

Cascade: User Rules → Project Rules → Memories

Key insight: Single-layer rules achieve ~50% adherence. Three-tier achieves 90%+.

Position matters: Rules at start of context activate 70-80%, at end 10-20%.

---

### Memory 10: Current Project Status - WorkspaceOS v2
**Title:** WorkspaceOS v2.0.2 Current State and Next Steps

**Content:**
CURRENT STATUS (October 17, 2025):

✅ Phase 3 COMPLETE:
- 7 User Rules active in Cursor Settings
- 8 Project Rules (.mdc files) deployed in .cursor/rules/
- 12 strategic Memories created and retrievable
- Three-tier cascade verified working
- System tested and proven effective

NEXT: Phase 4 - Production Installer
- Update installer to copy Project Rules
- Create setup guides for User Rules + Memories
- Create verification script
- Package for production GitHub
- Test fresh install + upgrade path

CRITICAL: Operational workspace ≠ Production workspace
- This workspace: Daily operations (can upgrade/change)
- Production workspace: Clean installable for other users
- Never push operational to production (previous disaster)

File locations:
- Project docs: /projects/active/workspaceos-2-upgrade/
- Architecture: /knowledge/governance/TIER-*.md
- Implementation: THREE-TIER-IMPLEMENTATION-COMPLETE.md
- Plan: PRODUCTION-INSTALLER-PLAN-FINAL.md

---

### Memory 11: Known Limitations and Workarounds
**Title:** System Constraints and How to Work Around Them

**Content:**
DOCUMENTATION PROTOCOL LIMITATION (70-80% not 100%):
- LLM training biases toward "helpful" documentation
- Creates docs even when shouldn't
- Workaround: External validation (scripts check outputs)

LONG CONVERSATIONS DEGRADE (after 15-20 exchanges):
- LLM context window fills up
- Earlier decisions get forgotten
- Workaround: Use todo_write, create session reports, checkpoint progress

RULE POSITION MATTERS (not just content):
- Rules at end of context activate less
- Solution: Critical rules in User Rules (injected first)
- Project Rules need structure for access-time relevance

RLHF TRAINING CAN OVERRIDE RULES:
- If rule conflicts with training data, training usually wins
- Can't fight training, work WITH it
- Use external validation for enforcement

SINGLE-LAYER ENFORCEMENT FAILS (50% adherence):
- Need all three tiers for 90%+ adherence
- Position + specificity + examples matter
- External validation most reliable

CONTEXT DEGRADATION SIGNS:
- Repeating same information
- Contradictions in decisions
- Forgetting what was discussed

---

### Memory 12: User Communication Style and Preferences
**Title:** User Voice, Communication Style, and Working Preferences

**Content:**
COMMUNICATION:
- Direct, no bullshit
- Efficient, not verbose
- Action-focused (what to do, not process)
- Shows operation results, not operation process

WORKING STYLE:
- Immediate execution for simple tasks (< 2 min)
- Ask clarifying questions only for complex tasks (> 2 min)
- Batch operations when possible
- Real-time validation preferred

ARTIFACTS AS PRIMARY OUTPUT:
- Create files/documents as main deliverable
- Use conversation for questions, discussions
- Show operation results inline

ORGANIZATION OBSESSIVE:
- Every file has ONE correct location
- Strict folder rules
- Validated outputs
- Compounding knowledge over time

TONE & VOICE:
- Matches user's direct style
- No corporate speak
- Technical but clear
- Respectful of user's time and intelligence

PREFERENCES:
- Load context from personal-context/ folders
- Respect working preferences
- Maintain user's tone in generated content
- Understand user values efficiency and validated outputs

---

## Creating These Memories in a New System

When installing WorkspaceOS v2.0.2 in a NEW workspace:

1. Extract this file (MEMORY-DEFINITIONS.md)
2. In Cursor chat, create 12 memories by:
   - Click Memory icon
   - Click "Add" or "New memory"
   - Copy title from this file
   - Paste content
   - Save
   - Repeat for each memory

Total time: ~30 minutes to set up all 12 memories.

Alternative: Provide this file to the NEW workspace's AI agent and ask them to create all 12 memories using the definitions here.

---

**Status:** Complete set of memory definitions for v2.0.2
**Use Case:** Installation setup in new workspaces
**Next:** Include in production installer package
