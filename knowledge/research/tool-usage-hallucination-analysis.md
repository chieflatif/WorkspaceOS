---
type: research
status: complete
created: 2025-10-18
updated: 2025-10-20 19:34
tags: [tool-usage, anti-hallucination, memory-proposal]
---

# Tool Usage & Anti-Hallucination Coverage Analysis

## Critical Behaviors User Wants

1. **Tool usage** - Use tools, don't avoid them
2. **Tools-first** - Check tools BEFORE guessing
3. **Fix broken tools** - If tool fails, fix it (don't bypass)
4. **Rules-first** - Check rules before acting
5. **Anti-hallucination** - Don't make shit up

---

## Where These Live in CASCADE

### WorkspaceOS

**core-behavior.mdc (lines 56-69):**
```
## Tool Usage Patterns
- Use todo_write for complex multi-step tasks
- Use grep/search for finding existing content
- Use run_terminal_cmd for script execution
- Use edit/notebook tools for file modification

## Script Automation Recognition
- "start preview" → ./scripts/start-frontend-preview.sh
- "backup" → ./scripts/auto-backup.sh
- "validate" → ./scripts/quick-validate.sh
```

**Current memory coverage:**
- Memory 9: "Loading Context" → core-behavior.mdc ✅ COVERED

---

### VibeOS

**tool-integration.mdc (full file):**
- Tool wrapper philosophy
- run-linter.sh, run-test-suite.sh, build-project.sh
- Language detection
- Automated tool execution

**n8n-gotchas.mdc, airtable-gotchas.mdc, general-api-gotchas.mdc:**
- Platform-specific tool usage
- Don't guess webhook paths, field IDs, etc.
- Check MCP tools first

**Current memory coverage:**
- Memory 10: "Integrating Tools" → tool-integration.mdc + gotchas ✅ COVERED

---

## Anti-Hallucination Behaviors

### Where documented:

**documentation-protocol.mdc:**
- "NEVER create unsolicited docs"
- "Answer questions in conversation"

**Covered by:** Memory 4 (Creating Documents) ✅

**file-organization.mdc:**
- "ONE correct location"
- Decision tree (don't guess)

**Covered by:** Memory 5 (Saving Files) ✅

**tool-integration.mdc:**
- "Don't assume language without detection"
- "Use wrappers that detect"

**Covered by:** Memory 10 (Integrating Tools) ✅

---

## Gap Analysis

### What's COVERED
- ✅ Tool usage patterns → core-behavior.mdc (WOS Memory 9)
- ✅ Tool-first for integrations → tool-integration.mdc (VOS Memory 10)
- ✅ Don't create unsolicited docs → documentation-protocol.mdc (Memory 4)
- ✅ Don't guess file locations → file-organization.mdc (Memory 5)
- ✅ Platform-specific gotchas → n8n/airtable-gotchas.mdc (VOS Memory 10)

### What's NOT explicitly covered
- ⚠️ "If tool fails, fix it (don't bypass)" - Is this documented anywhere?
- ⚠️ "Check rules before guessing" - General anti-hallucination trigger
- ⚠️ "Diagnose tool failures" - Debugging broken tools

---

## Proposal: Do We Need Additional Memories?

### Option A: Current Coverage is Sufficient
**Argument:**
- Memory 10 (VOS) points to tool-integration.mdc
- Memory 9 (WOS) points to core-behavior.mdc (tool patterns)
- Bootloader Memories 1-3 already say "read .mdc, follow SOP§, don't ask"
- Complete coverage exists

**Trade-off:** No explicit "fix broken tools" trigger

---

### Option B: Replace One Memory with Tool-First Trigger

**For VibeOS:**
- Current Memory 11: "Loading Code Context" → context-assembly.mdc
- Priority: MEDIUM (context loading happens anyway)

**Replace with:**
- New Memory 11: "Using MCP Tools" 
- Content: "When using MCP tools check documentation first and if tools fail diagnose before bypassing."

**Impact:** More explicit tool-first enforcement, lose code context signpost

---

### Option C: Strengthen Existing Memory

**Current VibeOS Memory 10:**
"When integrating n8n Airtable or APIs read `tool-integration.mdc` and check platform-specific gotchas."

**Strengthen to:**
"When integrating tools read `tool-integration.mdc` check MCP docs first and fix tool failures before guessing."

**Impact:** More explicit without adding memory

---

## Current Memory Pyramid Check

### WorkspaceOS (12 memories)
1-3: Bootloader
4: Creating Documents → documentation-protocol.mdc
5: Saving Files → file-organization.mdc
6: Modifying Markdown → file-operations.mdc
7: Organizing Projects → project-organization.mdc
8: Editing Core Files → os-protection.mdc
9: **Loading Context → core-behavior.mdc** ← Contains tool usage
10: Linking Documents → workspace-intelligence.mdc
11: Executing Workflows → specialized-workflows.mdc
12: Before Responding → Validation

**Tool usage covered by Memory 9**

### VibeOS (12 memories)
1-3: Bootloader
4: Adding Features → vibeos-workflow.mdc
5: Fixing Bugs → vibeos-workflow.mdc
6: Committing Code → code-quality-gates.mdc
7: Creating Code → code-organization.mdc
8: Writing Tests → tdd-protocol.mdc
9: Git Operations → git-integration.mdc
10: **Integrating Tools → tool-integration.mdc + gotchas** ← Tool-first here
11: Loading Code Context → context-assembly.mdc
12: Before Responding → Validation

**Tool usage covered by Memory 10**

---

## Recommendations

### For WorkspaceOS
**KEEP CURRENT** - Memory 9 covers tool usage via core-behavior.mdc

**Reasoning:** WorkspaceOS is less tool-heavy, basic coverage sufficient

---

### For VibeOS 

**OPTION 1: Keep Current (Recommended)**
- Memory 10 already covers tool-integration.mdc
- tool-integration.mdc has comprehensive tool-first approach
- Platform gotchas included

**OPTION 2: Strengthen Memory 10 (Alternative)**
Change from:
"When integrating n8n Airtable or APIs read `tool-integration.mdc` and check platform-specific gotchas."

To:
"When integrating tools check `tool-integration.mdc` for tool-first approach and fix failures before guessing."

**OPTION 3: Split Memory 10 & 11 (More explicit)**
- Memory 10: "Using MCP Tools" → "When using MCP tools check docs first and diagnose failures."
- Memory 11: "Integrating APIs" → "When integrating APIs read tool-integration.mdc and platform gotchas."

---

## My Recommendation

**OPTION 2 for VibeOS: Strengthen Memory 10**

**Reasoning:**
- Adds explicit "fix failures before guessing"
- Keeps "tool-first approach" explicit
- Doesn't sacrifice any .mdc coverage
- More aggressive on anti-hallucination

**For WorkspaceOS:**
- Keep current (less tool-critical)

---

**AWAITING YOUR DECISION:**
- Option 1: Keep current coverage (it's complete)
- Option 2: Strengthen VibeOS Memory 10 (more explicit)
- Option 3: Different approach you suggest

**Will NOT change anything until you approve.**



