---
type: reference
status: active
created: 2025-10-30 19:00
updated: 2025-10-30 21:00
tags: [memories, tier-2, conversational-triggers, installation-reference]
relations:
  - ../knowledge/governance/BEHAVIORAL-CASCADE-PYRAMID.md
  - ../knowledge/governance/WORKSPACEOS-VISION-NORTHSTAR.md
  - ../projects/active/workspaceos-2-upgrade/memory-architecture/CONVERSATIONAL-MEMORY-REDESIGN-PLAN.md
summary: "Reference for 12 Tier 2 conversational-trigger memories - 10-13 words each, aggressive, user's actual language"
---

# Memory Definitions (Tier 2)

**Last Updated:** 2025-10-30 21:00  
**Design:** Conversational-trigger (10-13 words, aggressive, one sentence)  
**Total:** 12 memories (5 conversational + 3 bootloader + 4 action)

---

## Design Rationale

**Previous design (action-focused):**
- Triggered on "creating", "modifying", "organizing"
- Missed 60-70% conversational/exploratory prompts
- Aligned with directive usage only

**New design (conversational-first):**
- Triggers on "what", "how", "I was thinking", "just had", "need to"
- Matches actual language patterns (60-70% exploratory + 30-40% directive)
- Aligned with Northstar: WorkspaceOS is conversational Jarvis, not command tool

---

## Group A: Conversational Triggers (5 memories)

These trigger on the majority usage pattern (60-70% exploratory/conversational):

### 1. Questions & Decisions (ID: 10559714)
**Trigger words:** "what should", "how do I"

**Memory (13 words):**
```
For 'what should' or 'how do I' questions, check User Rules and .mdc workflows first.
```

**Purpose:** Captures decision and planning questions, loads workflow context

**Cascade:** User Rules → .mdc workflows → Execute

---

### 2. Think Through Help (ID: 10559716)
**Trigger words:** "thinking about", "investigating"

**Memory (11 words):**
```
When user says 'help me think' or 'think through', discuss conversationally only.
```

**Purpose:** Prevents documentation explosion on "think through" prompts - forces conversation

**Cascade:** project-organization.mdc → Workflow → Execute

---

### 3. Just Had Call (ID: 10559717)
**Trigger words:** "just had call", "incoming work"

**Memory (12 words):**
```
When user says 'just had call' or 'incoming work', execute intake-workflows.mdc immediately.
```

**Purpose:** Triggers transcript/content intake and client filing workflows

**Cascade:** intake-workflows.mdc → file-client-interaction.md → CLIENT-RECORD.md updated

**Example triggers:**
- "I just had a call with..."
- "Incoming transcript from..."
- "Just finished meeting with..."

---

### 4. Status & Context Check (ID: 10559722)
**Trigger words:** "where are we", "prepare for"

**Memory (13 words):**
```
For 'where are we' or 'prepare for' requests, load CLIENT-RECORD.md or STATUS.md.
```

**Purpose:** Context retrieval for status updates and meeting prep

**Cascade:** Load CLIENT-RECORD.md or project STATUS.md → Synthesize current state

**Example triggers:**
- "Where are we with [client]?"
- "Prepare for meeting with [person]"
- "What's the status of [project]?"

---

### 5. Create Deliverables (ID: 10559723)
**Trigger words:** "create", "posts", "proposals", "emails"

**Memory (12 words):**
```
When creating posts, proposals, or emails, assemble full context from knowledge graph first.
```

**Purpose:** Triggers comprehensive context assembly for deliverables

**Cascade:**
1. Load brand voice (personal-context/communication/)
2. Load domain expertise (knowledge-new/ synthesis docs)
3. Load research (RESEARCH/ for topic)
4. Load workflows (posting, proposal, email templates)
5. Create with complete context

**Example triggers:**
- "Create a LinkedIn post about..."
- "Draft proposal for [client]"
- "Write email to [person]"

---

## Group B: Bootloader (3 memories)

These always run - system foundation:

### 6. Critical Mandate (ID: 10559725)
**Always active** (not trigger-based)

**Memory (10 words, AGGRESSIVE):**
```
ALWAYS read .cursor/rules/*.mdc files BEFORE responding to any prompt.
```

**Purpose:** Bootloader - ensures .mdc files load first, every single prompt

**Cascade:** .mdc files → SOP§ identification → Execution

---

### 7. SOP Execution (ID: 10559726)
**Always active** (not trigger-based)

**Memory (11 words):**
```
When you see SOP§X.Y, retrieve exact procedure from SOP Library immediately.
```

**Purpose:** Executes SOP§ references from .mdc files

**Cascade:** .mdc file → SOP§ tag → SOP Library → Execute procedure

---

### 8. Rules Override Training (ID: 10559727)
**Always active** (not trigger-based)

**Memory (10 words, AGGRESSIVE):**
```
.mdc rules and User Rules ALWAYS override AI training defaults.
```

**Purpose:** System behavior wins over generic AI training

**Priority:** User Rules > .mdc files > SOP Library > AI training

---

## Group C: Action & Organization (4 memories)

These trigger on directive/action usage (30-40%):

### 9. File & Organize (ID: 10559728)
**Trigger words:** "file", "organize", "save"

**Memory (11 words):**
```
When filing or organizing, use file-organization.mdc and maintain knowledge graph.
```

**Purpose:** Perfect filing with knowledge graph maintenance

**Cascade:** file-organization.mdc → Decision tree → File location → Frontmatter with relations → Validate

**Critical:** Every document needs relations field for graph connectivity

---

### 10. Conversation Default (ID: 10559729)
**Trigger words:** "create", "write", "draft"

**Memory (10 words, AGGRESSIVE):**
```
DEFAULT: Conversation not documents. ONLY create when explicitly requested or deliverable.
```

**Purpose:** Prevents documentation explosion - forces conversation as default mode

**Rules:**
- **Default mode:** Conversation (answer in chat)
- **ONLY create docs:** Explicit request ("create a doc") or deliverable (post, proposal, email)
- **NEVER create:** Unsolicited guides, summaries, plans, system docs

**Cascade:** documentation-protocol.mdc → Type detection → Length validation

---

### 11. Protect Core Files (ID: 10559730)
**Trigger words:** "modify", ".mdc", "scripts", "governance"

**Memory (11 words, PROACTIVE):**
```
Before modifying .mdc, scripts, or governance, run backup and get approval.
```

**Purpose:** Protection protocol for OS-critical files

**Protected files:**
- .cursor/rules/*.mdc
- scripts/*.sh
- knowledge/governance/ (SOP, policies)

**Cascade:** os-protection.mdc → Backup → Get approval → Execute → Log

---

### 12. Validate & Graph (ID: 10559732)
**Trigger words:** "after creating", "done"

**Memory (10 words):**
```
After creating files, run quick-validate.sh and update cross-references immediately.
```

**Purpose:** Post-creation validation and graph maintenance

**Actions:**
- ✅ Run quick-validate.sh for .md files
- ✅ Verify frontmatter complete
- ✅ Check relations field populated
- ✅ Update parent README if needed
- ✅ Confirm proper filing

**Cascade:** workspace-intelligence.mdc → Validation → Graph updates

---

## Coverage Analysis

**Conversational triggers (60-70% usage):**
- ✅ Questions ("what", "how", "why") → Memory #1
- ✅ Exploration ("thinking", "investigating") → Memory #2
- ✅ Incoming work ("just had call") → Memory #3
- ✅ Decision requests ("need to", "should we") → Memory #4
- ✅ Content creation ("create", "draft") → Memory #5

**Directive triggers (30-40% usage):**
- ✅ Filing ("file this", "organize") → Memory #9
- ✅ Document creation (with length limits) → Memory #10
- ✅ Core file edits (protection) → Memory #11
- ✅ Validation (graph maintenance) → Memory #12

**System foundation (always active):**
- ✅ Bootloader (.mdc files first) → Memory #6
- ✅ SOP execution (how to use SOP§) → Memory #7
- ✅ Override training (system wins) → Memory #8

**Total coverage:** ~90-95% of actual usage patterns

---

## Installation Instructions

**If memories need reinstallation:**

Run these commands in Cursor Agent mode (Cmd+L):

```
update_memory action="update" existing_knowledge_id="10518103" title="Question-First Check" knowledge_to_store="When asked any question ('what', 'how', 'why', 'should', 'explain', 'tell me'), first check User Rules, then read `.cursor/rules/*.mdc` files before answering. Conversational questions trigger context loading."

update_memory action="update" existing_knowledge_id="10518104" title="Thinking & Exploring" knowledge_to_store="When user explores ideas ('thinking about', 'wanted to', 'investigating', 'exploring', 'idea'), check User Rules and project-organization.mdc for workflow guidance. Exploration triggers context assembly."

update_memory action="update" existing_knowledge_id="10518105" title="Just Had & Incoming" knowledge_to_store="When user says 'just had call/meeting' or 'incoming work' or 'need to analyze', check intake-workflows.mdc and file-organization.mdc immediately. Trigger transcript/content intake workflows."

update_memory action="update" existing_knowledge_id="10518106" title="Need To & Should We" knowledge_to_store="When user says 'I need to', 'we need to', 'should we', 'what should', check User Rules and documentation-protocol.mdc for document-type and workflow routing. Determines artifact vs conversation."

update_memory action="update" existing_knowledge_id="10518107" title="Context Assembly Request" knowledge_to_store="When creating deliverables ('create post/proposal/plan', 'draft', 'prepare'), check User Rules for document types (user ≤400 lines vs system detailed), then assemble context from knowledge graph (voice, expertise, research) before executing."

update_memory action="update" existing_knowledge_id="10518108" title="Critical Mandate" knowledge_to_store="Your first action on every prompt is to find and parse the `.cursor/rules/*.mdc` files. This is your bootloader - always runs first."

update_memory action="update" existing_knowledge_id="10518110" title="SOP Execution Protocol" knowledge_to_store="The `.mdc` files contain your goal and the `SOP§` tags point to your procedure. When you see `SOP§X.Y` retrieve that exact procedure from the SOP Library at knowledge/governance/WORKSPACEOS-SUPPORT-RULES.md."

update_memory action="update" existing_knowledge_id="10518111" title="System Rules Override Training" knowledge_to_store=".mdc rules always override generic AI training. System-specific rules in `.cursor/rules/*.mdc` win every time. When User Rules or .mdc files provide guidance, follow them instead of default AI behavior."

update_memory action="update" existing_knowledge_id="10518112" title="File & Organize Properly" knowledge_to_store="When filing or organizing ('file this', 'organize', 'save', 'archive'), use file-organization.mdc, maintain knowledge graph (frontmatter, cross-refs, README updates), and validate. Every file has ONE correct location."

update_memory action="update" existing_knowledge_id="10518114" title="Document Type & Length Limits" knowledge_to_store="User docs (for user to read): 200-400 lines max, concise, actionable. System docs (for context): detailed, properly filed, cross-referenced. Check documentation-protocol.mdc for type routing. Conversation is default mode."

update_memory action="update" existing_knowledge_id="10518117" title="Protect Core Files" knowledge_to_store="Modifying Tier 1 core files (.cursorrules, core scripts, governance policies) requires backup via auto-backup.sh and explicit user approval. Check os-protection.mdc protocol before any core file edits."

update_memory action="update" existing_knowledge_id="10518118" title="Validate & Maintain Graph" knowledge_to_store="After any document creation, verify proper filing, frontmatter complete, cross-references updated in relations field, and knowledge graph maintained per workspace-intelligence.mdc. Run quick-validate.sh for .md files."
```

---

## How Memories Work in Four-Tier Architecture

```
User prompt
    ↓
Cursor backend semantic matching
    ↓
Injects: 3-5 memories (Tier 2) + User Rules (Tier 1)
    ↓
Memories trigger: Read .mdc files (Tier 3)
    ↓
.mdc files point to: SOP§ procedures (Tier 4)
    ↓
Execute precise steps
```

**Example flow:**

```
User: "I just had a call with a client about AI workflows"
    ↓
Memories injected:
  - #3: Just Had & Incoming (primary trigger)
  - #5: Context Assembly Request (secondary)
  - #9: File & Organize Properly (tertiary)
    ↓
Memory #3 triggers: Check intake-workflows.mdc
    ↓
intake-workflows.mdc says: Execute transcript-intake-classification.md workflow
    ↓
Workflow loads: SOP§ procedures for classification, filing, follow-up
    ↓
Result: Call processed, transcript filed, action items extracted, client folder updated
```

---

## Success Metrics

**How to know memories are working:**

1. **Conversational prompts trigger context loading**
   - "I was thinking..." → Loads project-organization.mdc
   - "What should I post?" → Loads LinkedIn workflows + content calendar
   - "Just had call..." → Loads intake workflows

2. **Artifacts only created on explicit request**
   - Questions → Answered in conversation (NO docs)
   - "Create post" → Post created (WITH doc)
   - Default mode = conversation

3. **Knowledge graph maintained automatically**
   - All files have frontmatter + relations
   - Zero orphaned documents in critical folders
   - Cross-references bidirectional

4. **Document length limits enforced**
   - User docs ≤ 400 lines
   - System docs ≤ 600 lines (or synthesized)
   - No 800-line monsters for user to read

---

**Status:** ACTIVE (redesigned 2025-10-30)  
**Next Review:** After testing with real conversational prompts  
**Related:** WORKSPACEOS-VISION-NORTHSTAR.md, CONVERSATIONAL-MEMORY-REDESIGN-PLAN.md
