---
type: governance-policy
status: active
created: 2025-10-18
updated: 2025-10-20 19:34
tags: [memory-architecture, signposts, cascade-drivers]
---

# Memory Architecture v2.1.0 - SIGNPOSTS ONLY

**Version:** v2.1.0  
**Status:** AUTHORITATIVE  
**Supersedes:** v2.0.0 (had some behaviors mixed in)

---

## THE PRINCIPLE

**Memories are SIGNPOSTS not BEHAVIORS**

**CASCADE FLOW:**
```
Memories (+ User Rules) → Injected by Cursor backend
    ↓ POINT TO
.mdc Files → Project rules with specifications  
    ↓ POINT TO
SOP Library → Detailed step-by-step procedures
```

**Memories say:** "READ THIS .MDC FILE"  
**NOT:** "DO THIS BEHAVIOR"

**The .mdc files contain the behaviors. Memories just point to them.**

---

## WorkspaceOS Memories (12 Signposts)

**All ONE SENTENCE. All POINT TO .mdc files or SOP§.**

### Group 1: Bootloader (3)
1. **Critical Mandate:** Your first action on every prompt is to find and parse the `.cursor/rules/*.mdc` files.
2. **Execution Protocol:** The `.mdc` files contain your goal and the `SOP§` tags point to your procedure.
3. **Failure State:** If asking a procedural question answered in the SOP Library, you are in a failure state.

### Group 2: Document Operation Signposts (3)
4. **Check Documentation Protocol:** When user requests documentation check `documentation-protocol.mdc` for when to create vs answer in conversation.
5. **File Location Check:** Before saving files read `file-organization.mdc` to determine correct location.
6. **Validate After File Operations:** After creating or modifying `.md` files run `./scripts/quick-validate.sh` and show results.

### Group 3: WorkspaceOS-Specific Signposts (3)
7. **Check Project Organization:** For multi-document projects read `project-organization.mdc` for unified folder structure rules.
8. **Check OS Protection:** Before editing core files read `os-protection.mdc` for Tier 1 protection protocol.
9. **Check Core Behavior:** For context loading and system behavior read `core-behavior.mdc` for specifications.

### Group 4: System Integration Signposts (3)
10. **Check Workspace Intelligence:** For knowledge graph and document linking read `workspace-intelligence.mdc` for procedures.
11. **Check Specialized Workflows:** For workflow orchestration read `specialized-workflows.mdc` when available.
12. **Read System Identity:** Read `system-identity.mdc` first to know which system you are and where SOP Library is located.

---

## VibeOS Memories (12 Signposts)

**All ONE SENTENCE. All POINT TO .mdc files or SOP§.**

### Group 1: Bootloader (3)
1. **Critical Mandate:** Your first action on every prompt is to find and parse the `.cursor/rules/*.mdc` files.
2. **Execution Protocol:** The `.mdc` files contain your goal and the `SOP§` tags point to your procedure.
3. **Failure State:** If asking a procedural question answered in the SOP Library, you are in a failure state.

### Group 2: TDD Operation Signposts (3)
4. **Check TDD Workflow:** For new features or bug fixes read `vibeos-workflow.mdc` and follow the SOP§ reference.
5. **Check Code Quality Gates:** Before commits read `code-quality-gates.mdc` for lint, test, and build requirements.
6. **Check TDD Protocol:** For test-driven development read `tdd-protocol.mdc` for red-green-refactor cycle.

### Group 3: VibeOS-Specific Signposts (3)
7. **Check Code Organization:** Before creating code files read `code-organization.mdc` for correct location.
8. **Check Tool Integration:** For n8n, Airtable, or API work read `tool-integration.mdc` for tool-first approach.
9. **Check Development Workflows:** For complex features read `development-workflows.mdc` for guided workflows.

### Group 4: System Integration Signposts (3)
10. **Check Git Integration:** For git operations read `git-integration.mdc` for workflow specifications.
11. **Check Context Assembly:** For loading relevant code read `context-assembly.mdc` for file selection strategy.
12. **Read System Identity:** Read `system-identity.mdc` first to know which system you are and where SOP Library is located.

---

## Why Signposts Work

**WRONG (Behavior in Memory):**
- Memory: "Answer questions in conversation not by creating documents"
- Problem: Duplicates what's in documentation-protocol.mdc
- Problem: Can conflict if .mdc file updated

**RIGHT (Signpost in Memory):**
- Memory: "Check documentation-protocol.mdc for when to create vs answer"
- Benefit: Points to authoritative source
- Benefit: Always current (no duplication)
- Benefit: Drives to cascade

---

## The Flow

### Example: "Create a guide for X"
```
Backend injects: User Rules + 3-5 memories
  ↓
Memory 4 picked: "Check documentation-protocol.mdc"
  ↓
AI reads: documentation-protocol.mdc
  ↓
Finds: "For document decisions follow SOP§1.1"
  ↓
AI retrieves: SOP§1.1 from WORKSPACEOS-SUPPORT-RULES.md
  ↓
SOP§1.1 says: "Create ONLY when explicitly requested"
  ↓
Result: Answers in conversation
```

**Memories → .mdc files → SOP Library → Behavior**

---

**Status:** AUTHORITATIVE  
**Installed:** WorkspaceOS-specific signposts in current workspace  
**Next:** Update installers to match this signpost-only design























