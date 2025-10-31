---
type: document
status: active
created: 2025-10-19 18:15
updated: 2025-10-20 19:34
tags: [methodology, behavioral-engineering, system-tuning, pyramid-model, root-cause-analysis, os-evolution]
relations: 
---

# Behavioral Analysis & Tuning Methodology

## 1. Introduction

### 1.1. Purpose
This document provides the authoritative methodology for analyzing, hypothesizing about, and influencing agent behavior within the VibeOS/WorkspaceOS ecosystem. It establishes a systematic, repeatable process for evolving the operating system's performance by leveraging the **Behavioral Cascade Pyramid** architecture.

### 1.2. Core Principle
The core principle of this methodology is **Root Cause Analysis via Pyramid Inversion**. Instead of addressing surface-level behaviors (Tier 4), we trace unwanted actions up through the architectural tiers to identify the true source of the issue—whether it's a flawed procedure, a misconfigured rule, or a missing trigger. This allows for precise, high-leverage interventions.

### 1.3. **NEW: The Anti-Pattern - Memory Pollution**
**Critical Learning**: The most common mistake when tuning behavior is **adding too many memories for specific scripts/tools/features**. 

**Why This Breaks the System:**
- You only have **12 memory slots** (precious resource)
- Memories should trigger **`.mdc` files**, not individual scripts
- Adding "When user says X, run script Y" memories creates pollution
- The system naturally discovers scripts when asked - no memory needed

**The Test:** Before adding a memory, ask:
> "If the user asks for this directly, would the AI naturally find it?"
> 
> If **YES** → Don't add a memory. Just document the script.
> If **NO** → Maybe a memory is needed, but verify it's a pattern, not a one-off.

---

## 2. The Five-Phase Methodology

The process for analyzing and tuning any agent behavior follows five distinct phases.

### Phase 1: Behavior Identification & Evidence Gathering
**Goal:** To clearly define the problem and gather empirical evidence.

1.  **Define the Unwanted Behavior:** State the problem in a clear, concise, and observable way.
    *   *Bad:* "The agent is being dumb."
    *   *Good:* "The agent creates test infrastructure files but does not execute the tests or validate the results."

2.  **Gather Evidence:** Collect concrete, non-anecdotal proof of the behavior. This includes:
    *   Conversation logs showing the user prompt and the agent's response.
    *   File diffs or created artifacts that demonstrate the incorrect output.
    *   Screen recordings of the behavior occurring in real-time.

3.  **NEW: Capture the User Intent Verbatim**
    *   Record the **exact words** the user said: "wrap up", "health check", "run tests"
    *   This is critical for Phase 2 (determining if natural language discovery works)

### Phase 2: Root Cause Analysis (Pyramid Inversion)

**Goal:** To trace the unwanted behavior from the output (Tier 4) up to its root cause (Tier 1, 2, 3, or natural discovery).

**NEW: Question 0 (Ask FIRST): Is This Even a Cascade Problem?**
*   **Action:** Ask yourself: "If the user directly requests this script/tool/action, would the AI naturally find and execute it?"
*   **Analysis:** 
    *   Does the script exist in a standard location (`/scripts/`)?
    *   Is it documented in README or system guide?
    *   Is it named clearly? (Use pattern: `{domain}-{action}.sh` like `session-health-check.sh`)
    *   Is the request straightforward? ("run health check", "execute linter")
*   **Conclusion:**
    *   If **YES** (AI would naturally find it) → **Not a cascade problem. Solution: Document better.**
    *   If **SOMETIMES** (works 50-80% of time) → **Test with 3-5 phrasings. If <80% success, improve docs/naming first, then re-test.**
    *   If **NO** (AI wouldn't discover it) → Proceed to Question 1.

**Examples:**
- User: "Run the health check script" → AI looks in `/scripts/`, finds `session-health-check.sh`, runs it. **No cascade needed.**
- User: "Make sure code quality is good" → AI needs to map vague intent to specific procedure. **Cascade needed.**

---

For behaviors that ARE cascade problems, ask the following questions in order, moving *up* the pyramid:

**Question 1: Is the Tier 4 SOP correct?**
*   **Action:** Read the specific SOP document (e.g., `VIBEOS-SUPPORT-RULES.md`) that governs this behavior.
*   **Analysis:** Does the procedure in the SOP clearly and correctly define the desired behavior? Is it unambiguous?
*   **Conclusion:**
    *   If **NO**, the root cause is a **Tier 4 Problem**. The procedure itself is flawed.
    *   If **YES**, proceed to the next question.

**Question 2: Is the Tier 3 Project Rule correctly pointing to the SOP?**
*   **Action:** Find the Project Rule (`.mdc` file) that should be triggered for this intent.
*   **Analysis:** Does this rule exist? Does it contain the correct `SOP§X.Y` pointer to the procedure identified in the previous step? Is the rule's logic sound?
*   **Conclusion:**
    *   If **NO**, the root cause is a **Tier 3 Problem**. The "switchboard" is misconfigured.
    *   If **YES**, proceed to the next question.

**Question 3: Is the Tier 2 Memory effectively triggering the Project Rule?**
*   **Action:** Review the 12 global memories.
*   **Analysis:** Is there a memory designed to trigger on the user's intent? Is its wording precise and aggressive enough to be semantically matched by the backend LLM? Is it getting "drowned out" by other, more general memories?
*   **NEW: Memory Scarcity Check:**
    *   Do we have a free memory slot? (12 max)
    *   Is this pattern frequent enough to justify a memory?
    *   Can we extend an existing memory instead of creating a new one?
*   **Conclusion:**
    *   If **NO** (memory missing or ineffective) → Root cause is **Tier 2 Problem**
    *   If **NO ROOM** for new memory → Consider extending existing memory or solving at Tier 3/4
    *   If **YES**, proceed to the next question.

**Question 4: Does the Tier 1 User Rule support or conflict with this behavior?**
*   **Action:** Review the 9 global User Rules.
*   **Analysis:** Does a foundational rule in the agent's identity conflict with the desired behavior? (e.g., a core rule about "safety" might override a desired "autonomous execution" behavior). Changes at this level are rare and have massive impact.
*   **Conclusion:**
    *   If **YES**, the root cause is a **Tier 1 Problem**. This is a deep identity conflict.

---

### Phase 3: Hypothesis & Strategy Development
**Goal:** To formulate a precise, testable hypothesis and a targeted tuning strategy.

1.  **Formulate a Hypothesis:** Based on the root cause identified in Phase 2, state a clear hypothesis.
    *   *Example (Tier 2 Cause):* "The TDD enforcement gap exists because no Tier 2 Memory is being reliably triggered by the intent 'create a new function'. The existing memories are too general."
    *   *Example (Natural Discovery):* "The health check script isn't being found because it's not documented in `/scripts/README.md` and the system guide doesn't mention it."

2.  **Develop a Tuning Strategy:** Design the smallest possible change to address the root cause.
    *   **Target the Highest Leverage Point:** Interventions should be made at the highest identified problem tier. Don't fix an SOP (Tier 4) if the real problem is the Memory (Tier 2).
    *   **NEW: Natural Discovery Strategy:** For non-cascade problems:
        *   Add to `/scripts/README.md` with clear description
        *   Add to voice command list in system guide
        *   Add to SOP library as reference (optional)
    *   **Tier 2 Strategy:** Re-word an existing memory for better semantic matching, or **only if absolutely necessary**, create a new memory.
    *   **Tier 3 Strategy:** Correct the `SOP§` pointer in the relevant `.mdc` file.
    *   **Tier 4 Strategy:** Rewrite the procedure in the SOP Library document.

3.  **NEW: The "No Memory" Checklist**
    Before creating a new memory, verify ALL of these are true:
    - [ ] This is a **pattern**, not a one-off script/tool
    - [ ] User intent is **vague** ("make code good") not direct ("run linter")
    - [ ] No existing memory can be extended to cover this
    - [ ] We have a free memory slot (or this is more important than an existing one)
    - [ ] Natural discovery (documentation) won't solve it

### Phase 4: Implementation & Validation
**Goal:** To execute the tuning strategy and measure its impact.

1.  **Implement the Change:** Make the planned edit (e.g., edit the memory file, the `.mdc` rule, the SOP document, or documentation).

2.  **Design a Validation Experiment:** Create a simple, repeatable test case to see if the intervention worked.
    *   *Example (Cascade):* "Provide the agent with the prompt 'Create a new function to validate email addresses' and observe if it now creates a failing test first."
    *   *Example (Natural Discovery):* "Ask the agent 'Run the health check script' and verify it finds and executes it."

3.  **Measure the Outcome:** Run the experiment and compare the new behavior to the evidence gathered in Phase 1. Was the hypothesis correct? Did the unwanted behavior change?

4.  **NEW: "Good Enough" Threshold**
    *   If it works **80%+ of the time** and users aren't complaining, you're done.
    *   Don't over-engineer trying to hit 100%. The last 20% improvement usually isn't worth it.
    *   Test with 3-5 different phrasings to verify robustness, then move on.

### Phase 5: Documentation & Integration
**Goal:** To record the findings and integrate the new understanding into the OS.

1.  **Document the Change:** Create a brief report or log entry detailing the analysis, the change made, and the measured outcome.
2.  **Update System Documentation:** If the change was successful and represents a new pattern, update the relevant architectural documents.
3.  **Archive Findings:** Store the analysis and report in the project archive for future reference.
4.  **NEW: Update This Methodology:** If you discovered a new anti-pattern or insight during the analysis, add it to this document for future reference.

This five-phase methodology provides a clear, structured, and evidence-based approach to evolving the operating system, ensuring that all behavioral changes are deliberate, targeted, and effective.

---

## 3. **NEW SECTION: Common Anti-Patterns & Solutions**

### Anti-Pattern 1: Memory for Every Script
**Problem:** Creating a memory like "When user says 'health check', run session-health-check.sh"

**Why It's Wrong:**
- Wastes a memory slot
- Scripts are naturally discoverable
- Doesn't scale (you'd need 50+ memories for all scripts)

**Solution:** 
- Document script in `/scripts/README.md`
- Add to voice commands in system guide
- Let natural discovery work

**When It's OK:** If the intent is vague and maps to a complex procedure (e.g., "make code production ready" → triggers quality gates cascade)

---

### Anti-Pattern 2: Over-Specific Memories
**Problem:** Memory says "When user says exactly 'wrap up', read X"

**Why It's Wrong:**
- Users say things many different ways
- "wrap up" / "finish session" / "end this" / "close out" all mean the same
- Memory becomes brittle and fails on slight variation

**Solution:**
- Use broader semantic matching
- Or extend existing memory to cover multiple intents
- Or solve with natural discovery if request is direct

---

### Anti-Pattern 3: Bypassing the Cascade
**Problem:** Adding behavior directly in User Rules or Memories instead of using `.mdc` → SOP structure

**Why It's Wrong:**
- Violates the pyramid architecture
- Makes behavior hard to audit/debug
- Can't be updated without editing core system files

**Solution:**
- User Rules = Identity only
- Memories = Trigger `.mdc` files only
- `.mdc` files = Point to `SOP§` only
- SOPs = Actual procedures

**When It's OK:** Never. This is the architecture.

---

### Anti-Pattern 4: Solving at Wrong Tier
**Problem:** Rewriting an SOP when the real issue is a missing memory

**Why It's Wrong:**
- The procedure might be perfect, but never gets triggered
- Wastes time fixing something that's not broken
- Leaves the real problem unsolved

**Solution:**
- Always complete Phase 2 (Root Cause Analysis)
- Start at Tier 4, work up to find the real cause
- Fix at the highest leverage point

---

### Anti-Pattern 5: Documentation Pollution Causes Cascade Pollution
**Problem:** 47 markdown files, AI can't find the right one, so you add a memory to point to a specific doc

**Why It's Wrong:**
- Root cause is documentation chaos, not missing memory
- Adding memory treats symptom, not disease
- Problem will recur with next doc

**Solution:**
- Run `session-health-check.sh` to audit docs
- Run `session-cleanup-docs.sh` to fix pollution
- Create numbered authoritative docs (01-, 02-)
- **Then** see if memory is still needed (usually it's not)

---

## 4. **NEW SECTION: Decision Tree - Do I Need a Memory?**

```
START: You want to influence a behavior

├─ Q: If user asks directly, would AI naturally find/execute it?
│  ├─ YES → NO MEMORY NEEDED
│  │         Solution: Document in /scripts/README.md + system guide
│  │
│  └─ NO → Continue to next question
│
├─ Q: Is this a pattern (happens frequently) or one-off?
│  ├─ ONE-OFF → NO MEMORY NEEDED
│  │            Solution: Solve with better docs or `.mdc` file
│  │
│  └─ PATTERN → Continue to next question
│
├─ Q: Can an existing memory be extended to cover this?
│  ├─ YES → EXTEND EXISTING MEMORY
│  │        Example: Add "or wrap up" to workflow discovery memory
│  │
│  └─ NO → Continue to next question
│
├─ Q: Do you have a free memory slot (12 max)?
│  ├─ NO → FIND ALTERNATIVE
│  │       - Solve at Tier 3 (`.mdc` file)
│  │       - Improve documentation
│  │       - Review if any existing memories can be deleted
│  │
│  └─ YES → Continue to next question
│
└─ Q: Is this critical enough to use a precious memory slot?
   ├─ NO → Use Tier 3/4 solution instead
   │
   └─ YES → CREATE NEW MEMORY
            - Make it semantic, not literal
            - Make it trigger `.mdc`, not scripts
            - Test it doesn't over-trigger
```

---

## 5. **NEW SECTION: Real-World Example - Session Health Check**

### Initial Proposal (WRONG)
**Problem:** Want AI to run health check at end of session

**Bad Solution:**
- Create new memory: "When user says 'wrap up', run session-health-check.sh"
- Create new `.mdc`: `session-management.mdc`
- Point memory → `.mdc` → script

**Why Wrong:**
- Wastes memory slot
- User saying "run health check" is direct - AI will find the script naturally
- Over-engineers a simple problem

---

### Analysis (Using This Methodology)

**Phase 1: Evidence**
- User says: "wrap up" or "health check" or "run health check script"
- Desired: AI executes `scripts/session-health-check.sh`

**Phase 2: Root Cause**
- **Question 0:** If user says "run health check script", would AI find it?
  - Script exists in `/scripts/`
  - User request is direct
  - **Answer: YES** → Not a cascade problem

**Phase 3: Strategy**
- **Hypothesis:** Script isn't being found because it's not documented
- **Strategy:** Add to `/scripts/README.md` and system guide voice commands
- **No memory needed**

**Phase 4: Implementation**
- Created `/scripts/README.md` with script descriptions
- Added voice commands to system guide
- Tested: User says "run health check" → AI finds and executes it

**Phase 5: Documentation**
- Added this example to methodology document
- Updated system guide
- No cascade changes needed

---

## 6. Conclusion

This methodology ensures that behavioral tuning is:
- **Evidence-based** (Phase 1)
- **Systematic** (Phase 2 - pyramid inversion)
- **Precise** (Phase 3 - targeted strategy)
- **Measurable** (Phase 4 - validation)
- **Integrated** (Phase 5 - documentation)

**Most importantly**, it prevents the most common failure mode: **memory pollution from over-engineering simple problems**.

Remember:
- 12 memory slots are precious
- Natural discovery works for direct requests
- Documentation > Memories for scripts/tools
- Cascade is for patterns, not one-offs

**When in doubt, ask: "Would the AI naturally find this if asked directly?"**

If yes, don't add a memory. Just document it.
