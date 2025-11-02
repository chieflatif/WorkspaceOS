---
type: governance-policy
status: active
created: 2025-10-18
updated: 2025-10-20 19:34
tags: [memories, per-project, critical-discovery, architecture-revision]
---

# CRITICAL DISCOVERY: Memories Are Per-Project

## What Was Just Discovered

**USER REPORTED:**
- Installed VibeOS in one Cursor project → Memories imported
- Switched to WorkspaceOS-1 project → DIFFERENT memories present
- Memories are NOT global (like User Rules are)
- Memories are PER-PROJECT/PER-WORKSPACE

**This contradicts our architectural assumption.**

---

## What This Means

### What's Actually GLOBAL
- ✅ User Rules (in Cursor Settings → Rules for AI)
- ❌ NOT Memories (they're per-project)

### What's Per-Project
- ✅ Project Rules (.cursor/rules/*.mdc files)
- ✅ Memories (Cursor Memory system is workspace-scoped)
- ✅ SOP Library (in project knowledge/)

---

## The Architectural Impact

### PREVIOUS ASSUMPTION (WRONG)
```
GLOBAL (shared across all projects):
├── User Rules (9)
└── Memories (12)

PER-PROJECT:
├── Project Rules (.mdc)
└── SOP Library
```

### ACTUAL REALITY (CORRECT)
```
GLOBAL (shared across all projects):
└── User Rules (9) ONLY

PER-PROJECT:
├── Project Rules (.mdc files)
├── Memories (12)
└── SOP Library
```

**MEMORIES ARE NOT GLOBAL**

---

## Why This Changes Everything

### Old Design (What We Built)
- 12 "global" compliance memories
- Generic (work for both systems)
- Drive to cascade

### Problem
- They're not actually global
- Each project has its own memories
- WorkspaceOS projects need WorkspaceOS-specific memories
- VibeOS projects need VibeOS-specific memories

### Solution Needed
- WorkspaceOS memories: Document-focused
- VibeOS memories: TDD/code-focused
- DIFFERENT content for each system
- Installed per-project

---

## Installer Issues Found

### Issue 1: Memory Count Wrong
**User said:** "Installed 30+ memories"

**What installer should show:** 12 memories

**Forensic check needed:** What's ACTUALLY in vibeos-v1.1.0 package install.sh?

### Issue 2: Old Memories Still There
**User said:** "Old shitty ones"

**This means:** Package might still have old cryptic memories

**Verification needed:** Extract package, check install.sh content

---

## Action Items

1. **Verify Package Contents**
   - Extract vibeos-v1.1.0.tar.gz
   - Check install.sh shows 12 memories (not 15, not 30+)
   - Verify no MEMORY_A1/B1/C1 format

2. **Redesign Memory Architecture**
   - Accept memories are PER-PROJECT
   - WorkspaceOS: 12 document-focused memories
   - VibeOS: 12 TDD-focused memories
   - Different content, different purposes

3. **Fix Both Installers**
   - Correct memory count
   - Correct memory content
   - System-specific (not "global")

---

## The Truth About Cursor Memory System

**From user's direct observation:**
- Memories are stored per-project/workspace
- Switching projects = different memories active
- NOT global like User Rules

**This is the definitive answer** (user tested it empirically)

---

**Status:** CRITICAL - Architecture needs revision based on this discovery  
**Next:** Forensic audit of actual package contents, then fix

