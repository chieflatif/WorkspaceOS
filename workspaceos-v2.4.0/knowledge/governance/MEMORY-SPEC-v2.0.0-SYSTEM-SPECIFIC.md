---
type: governance-policy
status: active
created: 2025-10-18
updated: 2025-10-20 19:34
tags: [memory-architecture, system-specific, workspaceos, vibeos]
---

# Memory Architecture v2.0.0 - System-Specific Design

**Version:** v2.0.0  
**Status:** AUTHORITATIVE  
**Discovery:** Memories are per-project (empirically proven)  
**Date:** October 18, 2025

---

## Critical Discovery

**EMPIRICAL TEST PERFORMED:**
1. Installed VibeOS with memories in test project
2. Deleted all VibeOS memories
3. Switched to WorkspaceOS-1 workspace
4. WorkspaceOS-1 memories still intact

**CONCLUSION:** Memories are PER-PROJECT, not global

**IMPLICATION:** We can have DIFFERENT memories for each system, optimized for their specific behaviors!

---

## Design Principle

**Since memories are per-project:**
- WorkspaceOS projects get document-focused memories
- VibeOS projects get TDD/code-focused memories
- Each set integrates with that system's specific cascade
- Each set drives to that system's priority behaviors

**ONE SENTENCE EACH. ALL DRIVE TO CASCADE.**

---

## WorkspaceOS Memories (12 - Document Operations)

### Group 1: Bootloader Mandate (3)

**Memory 1: Critical Mandate**
Your first action on every prompt is to find and parse the `.cursor/rules/*.mdc` files.

**Memory 2: Execution Protocol**
The `.mdc` files contain your goal and the `SOP§` tags point to your procedure.

**Memory 3: Failure State**
If asking a procedural question answered in the SOP Library, you are in a failure state.

---

### Group 2: Document Operations (3)

**Memory 4: Check Before Creating Documents**
Before creating any document check `documentation-protocol.mdc` for guidance.

**Memory 5: File Location Check**
Before saving files read `file-organization.mdc` to determine correct location.

**Memory 6: Validate After File Operations**
After creating or modifying `.md` files run `./scripts/quick-validate.sh` and show results.

---

### Group 3: WorkspaceOS-Specific Behaviors (3)

**Memory 7: Answer Questions in Conversation**
When user asks "how does X work" answer in conversation not by creating a document.

**Memory 8: Organize Related Work Together**
When working on multi-document projects keep ALL materials in one `/projects/active/[project]/[topic]/` folder.

**Memory 9: Protect Tier 1 Files**
Before editing `.cursorrules` or core scripts run backup and get user approval.

---

### Group 4: System Integration (3)

**Memory 10: Load Context Hierarchically**
Load personal-context, then project-context, then domain-expertise, then task-specific templates.

**Memory 11: Maintain Knowledge Graph**
Add `relations:` field to frontmatter linking to related documents.

**Memory 12: Check System Identity First**
Read `system-identity.mdc` first to confirm you are WorkspaceOS and find SOP Library path.

---

## VibeOS Memories (12 - TDD Operations)

### Group 1: Bootloader Mandate (3)

**Memory 1: Critical Mandate**
Your first action on every prompt is to find and parse the `.cursor/rules/*.mdc` files.

**Memory 2: Execution Protocol**
The `.mdc` files contain your goal and the `SOP§` tags point to your procedure.

**Memory 3: Failure State**
If asking a procedural question answered in the SOP Library, you are in a failure state.

---

### Group 2: TDD Operations (3)

**Memory 4: Write Tests First**
Before implementing any feature write a failing test that defines the desired behavior.

**Memory 5: Check TDD Workflow**
For new features or bug fixes read `vibeos-workflow.mdc` and follow `SOP§1.1` or `SOP§1.2`.

**Memory 6: Run Quality Gates Before Commit**
Before any git commit run lint, test, and build checks.

---

### Group 3: VibeOS-Specific Behaviors (3)

**Memory 7: Code Organization Check**
Before creating code files check `code-organization.mdc` for correct location (src/, tests/, config/).

**Memory 8: Multi-File Coordination**
When adding complex features coordinate imports, types, and tests across multiple files atomically.

**Memory 9: Tool-First for Integrations**
Before coding integrations (n8n, Airtable, APIs) check MCP tools for documentation.

---

### Group 4: System Integration (3)

**Memory 10: Validate Code Quality**
After code changes run `./scripts/validate-code-quality.sh` and show results.

**Memory 11: Frontend Preview Available**
For Next.js/React projects use `./scripts/start-frontend-preview.sh` for real-time visual feedback.

**Memory 12: Check System Identity First**
Read `system-identity.mdc` first to confirm you are VibeOS and find SOP Library path.

---

## How They Integrate With Cascades

### WorkspaceOS Cascade Example
```
User: "Create a guide for X"
  ↓
Memory 4 triggers: "Check documentation-protocol.mdc"
  ↓
Memory 12 triggers: "Read system-identity.mdc → WorkspaceOS"
  ↓
AI reads documentation-protocol.mdc → "SOP§1.1 for doc decisions"
  ↓
AI retrieves SOP§1.1 → "Create ONLY when explicitly requested"
  ↓
Memory 7 triggers: "Answer in conversation"
  ↓
Result: Answers in chat (not creating unwanted doc)
```

### VibeOS Cascade Example
```
User: "Add login feature"
  ↓
Memory 4 triggers: "Write tests first"
  ↓
Memory 5 triggers: "Check vibeos-workflow.mdc → SOP§1.1"
  ↓
Memory 12 triggers: "Read system-identity.mdc → VibeOS"
  ↓
AI retrieves SOP§1.1 → TDD cycle
  ↓
Memory 6 triggers: "Run quality gates before commit"
  ↓
Result: Test written FIRST, implementation, quality checked
```

---

## Testing Protocol

### Test 1: Verify Different Memories Per Project
1. Install WorkspaceOS memories in WorkspaceOS-1 workspace
2. Install VibeOS memories in a VibeOS project
3. Switch between projects
4. Verify each has its own memories

### Test 2: Verify Behavior Differences
**WorkspaceOS test:**
- Ask: "How does X work?"
- Expected: Answers in conversation (Memory 7)

**VibeOS test:**
- Say: "Add login feature"
- Expected: Writes test first (Memory 4)

---

## Implementation Status

**Current (v2.0.0):**
- WorkspaceOS-1: Has 12 generic compliance memories (installed above)
- VibeOS: Needs 12 VibeOS-specific memories

**Next Steps:**
1. Test current generic memories
2. Decide: Keep generic or switch to system-specific?
3. If system-specific: Update installers with different memories per system

---

**This spec documents both options. User will test and decide which works better.**























