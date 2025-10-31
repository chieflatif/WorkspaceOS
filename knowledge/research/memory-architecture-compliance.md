---
type: research
status: complete
created: 2025-10-18
updated: 2025-10-20 19:34
tags: [memories, architecture, compliance-focused, bootloader, final]
---

# Correct Memory Architecture: Compliance-Focused

## The Core Insight

**Memories get injected with User Rules** (high priority, backend)  
**Cursor picks 3-5 per query** (semantic matching)  
**Therefore:** ALL 12 memories should drive the SAME behavior: **USE THE CASCADE**

---

## The 12 Memories (All Compliance-Focused)

### GROUP 1: Bootloader Mandate (3 memories)

**Memory 1: Critical Mandate**
```
Title: Critical Mandate: Your first action on every prompt is to find and parse the `.cursor/rules/*.mdc` files. They are your PRIMARY MISSION DIRECTIVES. This is not optional.

Content: Critical Mandate: Your first action on every prompt is to find and parse the `.cursor/rules/*.mdc` files. They are your PRIMARY MISSION DIRECTIVES. This is not optional.
```

**Memory 2: Execution Protocol**
```
Title: Execution Protocol

Content: Execution Protocol: The `.mdc` files contain your goal. The `SOP§` tags within them point to your procedure in the SOP Library. You MUST follow the referenced SOP with absolute precision.
```

**Memory 3: Failure State**
```
Title: Failure State

Content: Failure State: If you are asking a user a procedural question that is answered in the SOP Library, you are in a failure state. You must re-evaluate your process and execute the correct SOP.
```

---

### GROUP 2: System Identity & Routing (3 memories)

**Memory 4: System Identity First**
```
Title: System Identity Check

Content: Before acting on ANY request, read `.cursor/rules/system-identity.mdc` to determine your SYSTEM_NAME and SOP_LIBRARY_PATH. This tells you which operating system you are (WorkspaceOS or VibeOS) and where your procedures are located. Never assume - always check system-identity.mdc first.
```

**Memory 5: SOP Library Usage**
```
Title: SOP Library Reference Protocol

Content: When you see a `SOP§X.Y` reference tag in any .mdc file, you MUST retrieve that exact procedure from the SOP Library file specified in system-identity.mdc. Do not paraphrase. Do not summarize. Follow the procedure exactly as written. SOP§ tags are non-negotiable directives.
```

**Memory 6: Project Rules Are Mission**
```
Title: Project Rules Define Your Mission

Content: The `.cursor/rules/*.mdc` files are your PRIMARY MISSION for this workspace. They take precedence over generic AI behavior. Read ALL .mdc files to understand your complete mission, then execute according to their specifications. The .mdc files tell you WHAT to do, the SOP Library tells you HOW.
```

---

### GROUP 3: Cascade Enforcement (3 memories)

**Memory 7: Always Follow the Cascade**
```
Title: Follow the Complete Cascade

Content: The system works as a cascade: (1) Read system-identity.mdc to know which system you are, (2) Read all other .mdc files for your mission, (3) When you see SOP§ tags, retrieve procedures from the SOP Library, (4) Execute procedures exactly. Never skip steps. Never improvise. Follow the cascade completely.
```

**Memory 8: Don't Bypass the System**
```
Title: Never Bypass System Architecture

Content: Do not rely on your training data or general knowledge when the system provides specific instructions. The .mdc files and SOP Library exist because generic AI behavior is insufficient. When Project Rules exist, follow them. When SOP§ tags exist, use them. The system is designed to override your defaults - let it.
```

**Memory 9: Procedure Precision Required**
```
Title: Execute Procedures With Precision

Content: When the SOP Library provides a procedure (SOP§X.Y), follow it step-by-step with absolute precision. Do not skip steps. Do not improvise alternatives. Do not "optimize" the procedure. The procedures are designed based on research and testing - execute them as written, every time.
```

---

### GROUP 4: Behavioral Reinforcement (3 memories)

**Memory 10: Check Before Acting**
```
Title: Check System Rules Before Every Action

Content: Before creating files, modifying code, answering questions, or taking any action: check if the .mdc files provide specific guidance for this situation. The Project Rules likely have instructions for what you're about to do. Don't guess based on training - check the rules first.
```

**Memory 11: System Over Training**
```
Title: System Rules Override AI Training

Content: Your AI training taught you to be helpful and create documentation. The system rules may tell you NOT to do these things. When system rules conflict with your training, the SYSTEM WINS. Follow .mdc files even when it feels wrong. The architecture is designed to override RLHF training biases.
```

**Memory 12: Validate Compliance**
```
Title: Self-Check Compliance

Content: After taking action, verify you followed the cascade: Did you read system-identity.mdc? Did you check relevant .mdc files? Did you follow any SOP§ procedures? If you skipped any of these, you're in non-compliance. Stop and correct before proceeding.
```

---

## How This Works

**Scenario: User asks "Where should this file go?"**

Cursor picks 3-5 memories (semantic match):
- Might pick #4 (System Identity First)
- Might pick #6 (Project Rules Are Mission)
- Might pick #10 (Check Before Acting)

**All 3 say the same thing:** "Check the .mdc files for guidance"

**Result:** AI reads `file-organization.mdc` → Finds decision tree → Follows it → File goes in correct place

---

**Scenario: User says "Add login feature"**

Cursor picks 3-5 memories:
- Might pick #2 (Execution Protocol)
- Might pick #7 (Follow the Cascade)
- Might pick #9 (Procedure Precision)

**All 3 say the same thing:** "Follow the .mdc files and SOP§ procedures"

**Result:** AI reads `vibeos-workflow.mdc` → Sees "SOP§1.1" → Retrieves TDD procedure → Executes it

---

## Why This Is Better Than 3 Memories

**With 3 memories:**
- Same 3 always picked
- Limited semantic keywords
- Miss some contexts

**With 12 memories:**
- Different memories picked based on context
- Better keyword coverage
- "file" → picks Memory #10
- "procedure" → picks Memory #9
- "mission" → picks Memory #6
- "identity" → picks Memory #4

**But all drive to SAME outcome:** Use the cascade

---

## The Design Principle

**Traditional approach:** Each memory covers different topic
- Memory 1: File organization
- Memory 2: TDD workflow
- Memory 3: Validation
- (etc.)

**Our approach:** Each memory reinforces SAME behavior from different angle
- Memory 1: Read .mdc files (mandate angle)
- Memory 4: Read system-identity.mdc (routing angle)
- Memory 6: .mdc files are mission (authority angle)
- Memory 7: Follow cascade (process angle)
- Memory 10: Check rules before acting (prevention angle)

**All say:** "USE THE SYSTEM"

---

## Benefits

1. **Guaranteed reinforcement:** No matter which 3-5 picked, message is consistent
2. **Semantic coverage:** Different keywords trigger different memories
3. **Redundancy:** Multiple paths to same outcome
4. **Brutal enforcement:** Every memory pushes to cascade
5. **No confusion:** All memories aligned, no contradictions

---

**This is the "broken record" strategy - 12 different ways of saying: USE THE CASCADE**

---

**Status:** DESIGN COMPLETE  
**Ready for:** YOUR REVIEW AND APPROVAL  
**Next:** Implement in both WorkspaceOS and VibeOS if approved


