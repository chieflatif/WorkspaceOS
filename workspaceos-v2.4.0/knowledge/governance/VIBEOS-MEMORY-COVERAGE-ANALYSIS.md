---
type: governance-policy
status: active
created: 2025-10-18 14:30
updated: 2025-10-20 19:34
tags: [vibeos, memory-analysis, coverage, pyramid, knowledge-graph]
relations: 
---

# VibeOS Memory Coverage Analysis

## VibeOS .mdc Files (14 total)

### Core System (3 files)
1. **system-identity.mdc** - Identifies as VibeOS, points to SOP Library
2. **vibeos-workflow.mdc** - TDD mandate, references SOP§1.1 (features) and SOP§1.2 (bugs)
3. **cascade-controller.mdc** - CASCADE system controller

### TDD & Quality (2 files)
4. **tdd-protocol.mdc** - Red-green-refactor cycle
5. **code-quality-gates.mdc** - Lint, test, build before commit

### Code Operations (3 files)
6. **code-organization.mdc** - File locations (src/, tests/, config/)
7. **development-workflows.mdc** - Workflow orchestration
8. **git-integration.mdc** - Git operations

### Tool & Platform Integration (4 files)
9. **tool-integration.mdc** - MCP tools, tool-first approach
10. **n8n-gotchas.mdc** - n8n platform specifics
11. **airtable-gotchas.mdc** - Airtable platform specifics
12. **general-api-gotchas.mdc** - API integration patterns

### Context & Behavior (2 files)
13. **context-assembly.mdc** - Code context loading
14. **core-behavior.mdc** - VibeOS identity and automation

---

## VibeOS SOP Library Coverage

**SOP§1.1:** TDD Cycle for New Features (test→code→refactor)
**SOP§1.2:** Bug Fix Procedure (regression test→fix→verify)
**SOP§2.1:** New API Endpoint Contract
**SOP§3.1:** Pre-Commit Linting

---

## 12-Memory Design for VibeOS

### Group 1: Bootloader (3 memories)
1. **Critical Mandate** - Read .mdc files first
2. **Execution Protocol** - Follow SOP§ tags  
3. **Failure State** - Don't ask questions in SOP

### Group 2: TDD & Quality (3 memories - HIGHEST PRIORITY)
4. **Adding Features** - Read `vibeos-workflow.mdc` → SOP§1.1 (TDD cycle)
5. **Fixing Bugs** - Read `vibeos-workflow.mdc` → SOP§1.2 (regression test first)
6. **Committing Code** - Read `code-quality-gates.mdc` → lint+test+build gates

### Group 3: Code Operations (3 memories)
7. **Creating Code Files** - Read `code-organization.mdc` for src/tests/config locations
8. **Writing Tests** - Read `tdd-protocol.mdc` for red-green-refactor cycle
9. **Git Operations** - Read `git-integration.mdc` for git workflow

### Group 4: Integration & Validation (3 memories)
10. **Integrating Tools** - Read `tool-integration.mdc`, check `n8n-gotchas.mdc` or `airtable-gotchas.mdc`
11. **Loading Code Context** - Read `context-assembly.mdc` for file selection
12. **Before Responding** - Verify you read relevant .mdc files and followed SOP§

---

## Coverage Matrix

| .mdc File | Covered by Memory | Priority |
|-----------|-------------------|----------|
| vibeos-workflow.mdc | #4, #5 | CRITICAL |
| tdd-protocol.mdc | #8 | CRITICAL |
| code-quality-gates.mdc | #6 | CRITICAL |
| code-organization.mdc | #7 | HIGH |
| git-integration.mdc | #9 | HIGH |
| tool-integration.mdc | #10 | HIGH |
| n8n-gotchas.mdc | #10 | MEDIUM |
| airtable-gotchas.mdc | #10 | MEDIUM |
| general-api-gotchas.mdc | #10 | MEDIUM |
| context-assembly.mdc | #11 | MEDIUM |
| core-behavior.mdc | Bootloader #1-3 | CRITICAL |
| development-workflows.mdc | Covered by specific actions | MEDIUM |
| cascade-controller.mdc | Bootloader #1-3 | CRITICAL |
| system-identity.mdc | Bootloader #1 "read ALL" | CRITICAL |

**Coverage: 100%** - All 14 .mdc files covered

---

## The 12 VibeOS Memories (Final Design)

**Memory 1:** Title: Critical Mandate | Content: Your first action on every prompt is to find and parse the `.cursor/rules/*.mdc` files.

**Memory 2:** Title: Execution Protocol | Content: The `.mdc` files contain your goal and the `SOP§` tags point to your procedure.

**Memory 3:** Title: Failure State | Content: If asking a procedural question answered in the SOP Library, you are in a failure state.

**Memory 4:** Title: Adding Features | Content: When adding features read `vibeos-workflow.mdc` and follow SOP§1.1 for TDD cycle.

**Memory 5:** Title: Fixing Bugs | Content: When fixing bugs read `vibeos-workflow.mdc` and follow SOP§1.2 for regression test protocol.

**Memory 6:** Title: Committing Code | Content: When committing code read `code-quality-gates.mdc` for lint test build requirements.

**Memory 7:** Title: Creating Code Files | Content: When creating code files read `code-organization.mdc` for src tests config locations.

**Memory 8:** Title: Writing Tests | Content: When writing tests read `tdd-protocol.mdc` for red-green-refactor cycle.

**Memory 9:** Title: Git Operations | Content: When using git read `git-integration.mdc` for workflow and branch strategies.

**Memory 10:** Title: Integrating Tools | Content: When integrating n8n Airtable or APIs read `tool-integration.mdc` and check platform-specific gotchas.

**Memory 11:** Title: Loading Code Context | Content: When loading code context read `context-assembly.mdc` for file selection strategy.

**Memory 12:** Title: Before Responding | Content: Before responding verify you read relevant `.mdc` files and followed referenced SOP§ procedures.

---

**Complete pyramid coverage. All action-based. All one sentence. All drive to cascade.**

