---
type: research
status: complete
created: 2025-10-18
updated: 2025-10-20 19:34
tags: [memories, per-workspace, empirical-proof, architecture]
---

# EMPIRICAL PROOF: Memories Are Per-Workspace

## The Experiment (Just Performed)

### Step 1: Install VibeOS
- Installed VibeOS in a test project
- Memories were imported/created

### Step 2: Delete VibeOS Memories
- Deleted ALL memories in VibeOS project
- Confirmed: VibeOS project has ZERO memories

### Step 3: Switch to WorkspaceOS-1
- Closed VibeOS project
- Opened WorkspaceOS-1 workspace

### Step 4: Check Memories
- WorkspaceOS-1 still has its memories intact
- Different memories than VibeOS had
- Deleting VibeOS memories did NOT affect WorkspaceOS memories

## Conclusion

**MEMORIES ARE PER-WORKSPACE/PER-PROJECT**

NOT global like User Rules.

---

## What This Means for Architecture

### What's Actually GLOBAL
- ✅ User Rules ONLY (in Cursor Settings → Rules for AI)

### What's Per-Workspace
- ✅ Project Rules (.cursor/rules/*.mdc files)
- ✅ **MEMORIES** (Cursor Memory system)
- ✅ SOP Library (knowledge/governance/)

**Each workspace has its own independent set of memories.**

---

## Architectural Implications

### This Is GOOD NEWS

**Why:**
- We CAN have different memories for WorkspaceOS vs VibeOS
- WorkspaceOS memories: Document-focused
- VibeOS memories: TDD/code-focused
- No need to make them generic

**The 12 compliance memories we designed CAN be generic** because they just say "read .mdc files" - but we're not LIMITED to generic.

---

## Design Options

### Option A: Keep Generic Compliance Memories (Current)
- 12 memories that just drive to cascade
- Same memories for both systems
- User installs same 12 in both projects

**Pro:** Consistency  
**Con:** Not optimized for specific system

### Option B: System-Specific Memories
- WorkspaceOS: 12 document-workflow memories
- VibeOS: 12 TDD-workflow memories
- Different memories for different systems

**Pro:** Optimized for each system  
**Con:** User must install different memories per project

### Option C: Hybrid
- 3 core mandate memories (same for both)
- 9 system-specific memories (different per system)

**Pro:** Core consistency + optimization  
**Con:** More complex

---

## Current State

### WorkspaceOS-1 (This Workspace)
**Current memories:** 12 (the ones that "remained" when you switched projects)

**Question:** Are these the NEW 12 compliance memories or OLD 12 memories from MEMORY-DEFINITIONS.md?

### VibeOS (Test Install)
**Installed:** Some set of memories from v1.1.0 package

**You deleted them all:** VibeOS project now has 0 memories

---

## Critical Questions

1. **What memories are CURRENTLY in WorkspaceOS-1?**
   - The 12 from old MEMORY-DEFINITIONS.md?
   - Or the 3 mandate ones from install.sh?
   - Or something else?

2. **Should we use Option A, B, or C?**
   - Generic compliance (current design)?
   - System-specific (optimized)?
   - Hybrid (core + specific)?

3. **How should installer handle existing memories?**
   - Check first?
   - Warn user?
   - Show diff?

---

**This is critical architectural discovery that requires decision before we proceed.**

