---
type: governance-policy
status: active
created: 2025-10-18
updated: 2025-10-20 19:34
tags: [memory-architecture, precision-engineered, semantic-matching, final]
---

# Memory Architecture - Precision Engineered for Semantic Matching

**Version:** v1.1.0  
**Status:** Current (will be superseded when updated)  
**Created:** October 18, 2025  
**Last Updated:** October 18, 2025

---

## Design Principle

**Every word chosen for semantic matching effectiveness.**

NOT: Abstract concepts like "cascade", "architecture", "protocol"  
YES: Concrete actions, file names, exact commands

**Why:** Semantic matching triggers on words user ACTUALLY uses in queries.

---

## The 12 Memories (Precision Language)

### Group 1: Bootloader Core (3 memories)

---

#### Memory 1: Read .mdc Files First

**Title:** `Critical Mandate`

**Content:**
```
Your first action on every prompt is to find and parse the `.cursor/rules/*.mdc` files. They are your mission.
```

**Why these words:**
- "first action" = triggers when starting
- ".cursor/rules/*.mdc" = exact path, triggers on file operations
- "your mission" = triggers on purpose/goal queries

**NOT using:** protocol, directive, mandate (semantic dead words)

---

#### Memory 2: Follow SOP§ References

**Title:** `Execution Protocol`

**Content:**
```
The `.mdc` files contain your goal. The `SOP§` tags point to your procedure. Follow the referenced SOP exactly.
```

**Why these words:**
- "SOP§" = exact tag format
- "procedure" = triggers on how-to queries
- "follow exactly" = action trigger

---

#### Memory 3: SOP Answers Questions

**Title:** `Failure State`

**Content:**
```
If asking a procedural question answered in the SOP Library: failure state. Re-evaluate and execute the SOP.
```

**Why these words:**
- "asking" = triggers before AI asks user
- "SOP Library" = exact file reference
- "failure state" = strong negative trigger

---

### Group 2: File and System Discovery (3 memories)

---

#### Memory 4: Check system-identity.mdc

**Title:** `System Identity Check`

**Content:**
```
Before any action: read `.cursor/rules/system-identity.mdc` first. It defines SYSTEM_NAME and SOP_LIBRARY_PATH. This tells you which system you are and where procedures live.
```

**Why these words:**
- "before any action" = pre-action trigger
- "system-identity.mdc" = exact filename
- "SYSTEM_NAME" = exact variable name
- "SOP_LIBRARY_PATH" = exact variable name
- "which system" = identity queries

**NOT using:** orientation, configuration (semantic weak)

---

#### Memory 5: SOP§ Tag Means Retrieve Procedure

**Title:** `SOP Tag Retrieval`

**Content:**
```
`SOP§X.Y` in .mdc file = retrieve that procedure from SOP Library. Find SOP Library path in system-identity.mdc. Retrieve exact text of that SOP§ section. Execute steps precisely.
```

**Why these words:**
- "SOP§X.Y" = pattern matching
- "retrieve" = action verb
- "exact text" = precision trigger
- "execute steps" = action trigger

---

#### Memory 6: .mdc Files Are Instructions

**Title:** `Read .mdc Files`

**Content:**
```
`.cursor/rules/*.mdc` files contain instructions for this workspace. Read ALL .mdc files to understand what to do. They specify goals and reference SOP§ procedures. .mdc files override generic AI behavior.
```

**Why these words:**
- "instructions" = clear purpose
- "read ALL" = completeness trigger
- "override" = priority signal
- "generic AI behavior" = training override

---

### Group 3: Action Prevention (3 memories)

---

#### Memory 7: Check .mdc Before Creating Files

**Title:** `Check Rules Before File Operations`

**Content:**
```
Before creating or modifying files: check `.cursor/rules/` for guidance. Look for .mdc files matching the operation type. If file-operations.mdc exists, read it. If documentation-protocol.mdc exists, read it. Check first, then act.
```

**Why these words:**
- "before creating" = pre-file-operation trigger
- "before modifying" = pre-edit trigger
- "check first" = prevention action
- Specific .mdc filenames = exact matches

---

#### Memory 8: Check .mdc Before Answering

**Title:** `Check Rules Before Responding`

**Content:**
```
Before answering questions or explaining how things work: check if `.cursor/rules/*.mdc` files provide specific guidance. User asking "how does X work?" might have answer in .mdc files or SOP Library. Check system rules before responding.
```

**Why these words:**
- "before answering" = pre-response trigger
- "before explaining" = conversation trigger
- "how does X work" = exact query pattern
- "check system rules" = action command

---

#### Memory 9: Don't Skip Reading .mdc Files

**Title:** `Never Skip System Rules`

**Content:**
```
Do not use training data when `.cursor/rules/*.mdc` files exist. Read system-identity.mdc, read project .mdc files, follow SOP§ references. Your training is generic. The .mdc files are specific. Specific beats generic.
```

**Why these words:**
- "do not use training" = override trigger
- "read" (repeated) = action emphasis
- "specific beats generic" = priority rule

---

### Group 4: Validation & Compliance (3 memories)

---

#### Memory 10: Did You Read .mdc Files?

**Title:** `Self-Check After Actions`

**Content:**
```
After completing action: verify you read `.cursor/rules/system-identity.mdc` and checked relevant .mdc files. If you didn't read .mdc files before acting, stop and correct. Actions without checking .mdc files = non-compliant.
```

**Why these words:**
- "after completing" = post-action trigger
- "verify you read" = self-check action
- "stop and correct" = recovery action
- "non-compliant" = failure state

---

#### Memory 11: .mdc Files Override Training

**Title:** `Rules Beat Training Data`

**Content:**
```
When `.cursor/rules/*.mdc` files say one thing and your AI training says another: .mdc files win. Example: Training says "create helpful documentation." .mdc file says "answer in conversation." Follow .mdc file. System rules designed to override RLHF training.
```

**Why these words:**
- "when...and...another" = conflict scenario
- ".mdc files win" = clear priority
- "example" = concrete case
- "follow .mdc file" = direct command
- "RLHF training" = specific trigger

---

#### Memory 12: SOP Library Has Procedures

**Title:** `SOP Library Contains Exact Procedures`

**Content:**
```
The SOP Library file (path in system-identity.mdc) contains procedures for common operations. Before guessing how to do something, check if SOP§ reference exists in .mdc files. SOP procedures are step-by-step instructions. Follow them exactly as written.
```

**Why these words:**
- "before guessing" = prevention trigger
- "check if SOP§" = search action
- "step-by-step" = procedure trigger
- "exactly as written" = precision command

---

## Semantic Trigger Analysis

### Query: "Create a document for X"

**Likely picks:**
- Memory 7: "before creating...check .mdc files"
- Memory 8: "before answering...check if .mdc files provide guidance"
- Memory 6: ".mdc files contain instructions"

**All drive to:** Check .mdc files → Finds documentation-protocol.mdc → Follows rules

---

### Query: "Add login feature"

**Likely picks:**
- Memory 1: "first action...parse .mdc files"
- Memory 4: "read system-identity.mdc first"
- Memory 5: "SOP§X.Y...retrieve procedure"

**All drive to:** Read .mdc → Find vibeos-workflow.mdc → See SOP§1.1 → Retrieve TDD procedure

---

### Query: "Should I do X or Y?"

**Likely picks:**
- Memory 6: ".mdc files contain instructions"
- Memory 10: "verify you read .mdc files"
- Memory 8: "check if .mdc files provide guidance"

**All drive to:** Check .mdc files before deciding

---

## Word Choice Rationale

### HIGH Semantic Match Words
- ✅ "read" (action verb, common in queries)
- ✅ ".mdc files" (exact filename pattern)
- ✅ "before" (temporal trigger)
- ✅ "check" (verification action)
- ✅ "SOP§" (exact tag format)
- ✅ "system-identity.mdc" (exact filename)

### LOW Semantic Match Words (AVOIDED)
- ❌ "cascade" (abstract concept)
- ❌ "architecture" (meta term)
- ❌ "protocol" (technical jargon)
- ❌ "directive" (formal bureaucratic)
- ❌ "specification" (abstract)
- ❌ "tier" (our naming, not user's)

---

## Testing Semantic Coverage

### Common User Queries and Expected Memory Matches

| User Query | Semantic Keywords | Memories That Should Pick (3-5) | Drive To |
|------------|-------------------|----------------------------------|----------|
| "What should I do?" | what, should, do | #6 (instructions), #1 (mission), #10 (verify) | Read .mdc |
| "How do I add X?" | how, add | #5 (retrieve), #12 (procedures), #1 (parse) | Check SOP§ |
| "Create doc for Y" | create, doc | #7 (before creating), #8 (before answering), #6 (instructions) | Check .mdc |
| "Where does file go?" | where, file | #7 (before creating), #10 (verify), #6 (instructions) | Check .mdc |
| "Fix this bug" | fix, bug | #4 (identity first), #5 (SOP§), #9 (specific beats generic) | Read .mdc |
| "Should I create...?" | should, create | #7 (before creating), #11 (rules beat training), #8 (check guidance) | Check .mdc |

**Coverage:** ✅ All common queries have strong semantic matches

---

## Implementation Checklist

### For WorkspaceOS
- [ ] Update /.cursor/MEMORY-DEFINITIONS.md with these 12
- [ ] Update /install.sh to show these 12
- [ ] Delete reference to old 12 memories (file org, doc creation, etc.)
- [ ] User installs these 12 in Cursor Memory

### For VibeOS
- [ ] Create /vibeos-build/.cursor/MEMORY-DEFINITIONS.md with these 12
- [ ] Update /vibeos-build/install.sh to show these 12
- [ ] Delete old 15 cryptic memories
- [ ] User installs these 12 in Cursor Memory

### Documentation
- [ ] Update SYSTEM-GUIDE.md with memory architecture
- [ ] Update VIBEOS-SYSTEM-GUIDE.md with memory architecture
- [ ] Create clear explanation of why 12, why these specific ones
- [ ] Cross-reference all architecture docs

---

## Approval Required

**Before implementing, confirm:**
1. ✅ 12 memories (not 3, not 15)
2. ✅ All global (work for both systems)
3. ✅ All compliance-focused (drive to cascade)
4. ✅ Precision language (semantic optimization)
5. ✅ Based on research (10-12 optimal)

**Awaiting:** User approval to proceed with implementation

---

**This is precision engineering. Every word chosen for function, not filler.**

