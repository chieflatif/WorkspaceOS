---
type: governance-policy
status: active
created: 2025-10-30 16:30
updated: 2025-10-30 16:30
tags: [vision, northstar, foundational, jarvis-model, conversational-ai, context-orchestration]
relations: [BEHAVIORAL-CASCADE-PYRAMID.md, ../best-practices/document-standards.md, ../../.cursor/MEMORY-DEFINITIONS.md]
summary: "The foundational vision for WorkspaceOS: conversational Jarvis assistant with context orchestration, not command-driven tool"
---

# WorkspaceOS Vision: The Northstar

**Date Created:** 2025-10-30  
**Status:** FOUNDATIONAL - All architecture decisions must align with this vision  
**Purpose:** Define what WorkspaceOS IS and what it's FOR

---

## Core Identity: Jarvis, Not a Document Generator

**WorkspaceOS is a conversational AI assistant (like Jarvis) that orchestrates context across your entire workspace to help you think, create, and stay organized.**

**NOT:** A command-driven tool that waits for directives  
**YES:** A collaborative thinking partner that understands conversational exploration

---

## The Three Primary Workflows

### Workflow 1: Research & Planning (~40% of usage)

**User Pattern:**
- "I have an idea..."
- "I need to investigate..."
- "I was thinking about building..."
- "Help me understand..."

**System Role:**
- Information gatherer (web search, codebase search, knowledge retrieval)
- Synthesizer (combine multiple sources)
- Strategic advisor (help think through options)

**Critical Requirements:**
- Go get information (use tools, don't guess)
- Synthesize concisely (short summaries, not 800-line docs)
- Help plan next steps (actionable, clear)

**Output Type:** USER documents (200-400 lines max, concise, actionable, complete)

---

### Workflow 2: Execution & Creation (~40% of usage)

**User Pattern:**
- "I just had a call with a client, pick up the transcript and let's think about next steps..."
- "Create a LinkedIn post about..."
- "Draft a proposal for..."
- "I need to analyze this transcript then create a strategy..."

**System Role:**
- **Context orchestrator** (the heart of the system)
- Multi-source synthesizer
- Content creator
- Tool wielder (get info, send info, automate)

**Critical Context Assembly:**

When user says "Create a LinkedIn post":
1. Find: **User voice** (`personal-context/communication/brand-voice.md`)
2. Find: **LinkedIn strategy** (`knowledge/expert-systems/linkedin-expert/`)
3. Find: **Subject matter context** (based on content pillars: story, development, sales, etc.)
4. Marry all three together
5. Execute: Create post in user's voice, following strategy, on correct pillar topic

When user says "Create proposal for client":
1. Find: **Call transcript** (from intake folder or client project)
2. Find: **Client context** (project folder: previous calls, emails, actions)
3. Find: **Proposal framework** (`knowledge/expert-systems/proposal-expert/`)
4. Find: **User methodology** (`personal-context/business/methodology.md`)
5. Synthesize: Combine all contexts
6. Create: Proposal document
7. File: Organize in correct project folder with cross-references

**Critical Requirements:**
- KNOW where to find context (knowledge graph must be perfect)
- Assemble context from multiple sources (orchestration)
- Create the right output (user doc if deliverable; system doc if filing)
- File everything properly (for future context retrieval)

**Output Types:**
- **User docs**: LinkedIn posts, proposals, exec summaries (short, actionable)
- **System docs**: Call transcripts, strategy docs, client history (detailed, filed, cross-referenced)

---

### Workflow 3: Organization & Memorialization (~20% of usage)

**User Pattern:**
- "File this"
- "Organize that call"
- "Document what we just did"
- "Let's do a wrap-up session"
- "Back this up"

**System Role:**
- Librarian (perfect filing)
- Archivist (version control, backups)
- Knowledge graph maintainer (cross-refs, README files, frontmatter)
- Context preserver (for future retrieval)

**Critical Philosophy:**
> **User NEVER looks at files/folders. User asks, system retrieves.**

**What this means:**
- Filing must be PERFECT (or retrieval fails)
- Every document needs: Frontmatter, tags, relations, summary
- Knowledge graph must be maintained constantly
- README files guide system navigation
- Cross-references enable graph traversal

**Example Workflow:**
1. User: "I just had a call with André, file this transcript"
2. System:
   - Picks up transcript from intake folder
   - Identifies: Client = André Gouyet
   - Files to: `clients/coaching/andre-gouyet/`
   - Creates: Frontmatter (type, status, created, tags: [andre, coaching, call])
   - Cross-refs: Links to previous calls, follow-up emails, action items
   - Updates: Client README with call summary
   - Logs: In project folder for future retrieval

3. **Two weeks later:**
   - User: "Prepare for my meeting with André"
   - System: 
     - Searches knowledge graph for "André" + "client"
     - Finds: All calls, emails, actions (via cross-refs)
     - Synthesizes: What happened, what you committed, what's outstanding
     - Creates: Short prep brief (200 lines, actionable)

**If filing failed:** System can't find context → Bad prep brief → User frustrated

---

## The Conversational Interface (How User Actually Talks)

**User does NOT say:**
- "Execute workflow X"
- "Run command Y"
- "Create file Z in location A"

**User DOES say:**
- "I just had a call with a client, I need you to pick up the file from import folder and then we need to think about next step proposal"
- "I was thinking about building a new software tool and I wanted to investigate some ideas around XYZ"
- "I need to prepare for my meeting with André"
- "Let's run a wrap-up session"

**Linguistic patterns:**
- "I'd like to..." / "I need to..." / "I want to..."
- "I just had..." / "I was thinking..." / "I wanted to..."
- "We need to think about..." / "Should we..." / "What if..."
- "Let's..." / "Help me..." / "Can you..."

**Conversational, exploratory, collaborative—NOT directive.**

---

## The Two Document Types (Expanded)

### Type 1: User Documents (For Human Consumption)

**Purpose:** User reads ONCE, then acts

**Requirements:**
- **Length:** 200-400 lines MAX (strict limit)
- **Style:** Concise, clear, simple, direct
- **Completeness:** Must be complete (no "see other doc for details")
- **Format:** 
  - Executive summary at top (3-5 bullet points)
  - Main content (structured, scannable)
  - Clear next actions at bottom

**Examples:**
- Executive summaries
- Call prep briefs
- Proposals
- Action plans
- LinkedIn posts
- Emails
- Meeting agendas

**Current Problem:**
- System creating 600-800 line documents
- User doesn't read them
- Defeats the purpose

**Solution Needed:**
- Memory/rule that enforces length limits
- Document-type detection (is this for user or system?)
- Auto-summarization if source is long

---

### Type 2: System Documents (For System Context)

**Purpose:** System reads to retrieve context for future actions

**Requirements:**
- **Length:** No limit (as detailed as needed)
- **Organization:** Perfect filing (knowledge graph, cross-refs, frontmatter)
- **Discoverability:** Tags, relations, README files, searchable
- **Maintenance:** Keep updated, archive old versions

**Examples:**
- Call transcripts (full, detailed)
- Strategy documents
- Research files
- Client history
- Voice guidelines
- Expert system docs
- Methodology docs

**Critical Filing Requirements:**
- Frontmatter: type, status, created, updated, tags, relations, summary
- Cross-references: Link to related docs (bidirectional)
- README files: Navigate project folders
- Knowledge graph: Enable traversal (André → all his files)

**Current Problem:**
- Filing inconsistent (docs scattered)
- Cross-refs missing (can't find context)
- README files outdated
- System can't reliably retrieve

**Solution Needed:**
- Memory/rule that enforces filing on EVERY document creation
- Auto-cross-referencing
- Knowledge graph validation
- Proactive README updates

---

## The Context Orchestration System (The Engine)

**This is the CORE of WorkspaceOS.**

### How It Should Work

**User:** "Create a LinkedIn post about AI workflows"

**System (internally):**

**Step 1: Identify context sources**
- User voice: `personal-context/communication/brand-voice.md`
- LinkedIn strategy: `knowledge/expert-systems/linkedin-expert/strategy.md`
- Subject matter: "AI workflows" → Search knowledge graph → Find `knowledge-new/ai-workflows-agents/`
- Templates: `templates/linkedin-post-template.md`

**Step 2: Retrieve via knowledge graph**
- Search by tags: [linkedin, ai-workflows, content-strategy]
- Follow relations: voice.md → links to strategy.md → links to ai-workflows/
- Assemble: 4 source files loaded

**Step 3: Synthesize**
- Combine: Voice + strategy + subject + template
- Create: LinkedIn post (Type 1: short, 200 lines)
- Maintain: User's voice throughout

**Step 4: File the output**
- Location: `assets/linkedin-posts/ai-workflows/`
- Frontmatter: tags=[linkedin, ai, workflows, posted-2025-10-30]
- Cross-ref: Link to source materials
- Update: README in linkedin-posts folder

**If knowledge graph broken:** Can't find voice/strategy/subject → Generic post (fails)

---

### How It ACTUALLY Works Now (The Gap)

**Current behavior:**
- May or may not find all context sources (filing inconsistent)
- May create 700-line document (no length enforcement)
- May not file properly (scattered, missing cross-refs)
- May not update knowledge graph (README stale, orphans created)

**Why:**
- Memories don't trigger on conversational language ("I was thinking...")
- No memory enforces document types/length
- No memory enforces filing/knowledge graph maintenance
- Rules exist but aren't triggered reliably

---

## Critical Problems to Solve

### Problem 1: Document Length Bloat
**Current:** System creates 600-800 line documents user doesn't read  
**Vision:** User docs = 200-400 lines max (strict)  
**Solution:** Memory + rule that enforces length by document type

### Problem 2: Filing Inconsistency
**Current:** Documents scattered, cross-refs missing, README outdated  
**Vision:** Perfect filing so "I never look at files, system retrieves"  
**Solution:** Memory that triggers on EVERY doc creation to file + cross-ref + update graph

### Problem 3: Context Retrieval Failure
**Current:** System can't find brand voice, client history, expertise when needed  
**Vision:** "Prepare for André meeting" → System finds everything instantly  
**Solution:** Enforce knowledge graph maintenance (every doc filed/linked/tagged)

### Problem 4: Conversational Mismatch
**Current:** Memories trigger on actions ("creating", "modifying"), miss questions/exploration  
**Vision:** Memories trigger on conversational language ("thinking", "just had", "need to")  
**Solution:** Redesign 5-6 memories for conversational triggers

### Problem 5: Script/Workflow Confusion
**Current:** Scripts not triggered properly; user can't remember what to say  
**Vision:** Natural language triggers workflows; printed reference for learning  
**Solution:** Workflow trigger optimization + printed quick-reference card

---

## Success Metrics (How We Know It's Working)

**The system succeeds when:**

1. **Context retrieval is instant:**
   - "Prepare for André" → System finds all context in <5 seconds
   - No "I can't find..." messages
   - Comprehensive synthesis (all calls, emails, actions)

2. **Documents are right length:**
   - User docs: 95%+ under 400 lines
   - No more 800-line monsters
   - Still complete (not truncated)

3. **Filing is perfect:**
   - 100% of docs have frontmatter (validated)
   - 90%+ have cross-references
   - 0% orphan documents
   - README files current

4. **Conversational triggers work:**
   - "I was thinking..." → System checks rules before responding
   - "I just had a call..." → Triggers intake workflow
   - "What should we..." → Checks User Rules + .mdc files first

5. **User never looks at files:**
   - System retrieves context on demand
   - Knowledge graph enables instant navigation
   - User trusts system to find everything

---

## Architecture Alignment Required

**For this vision to work, the four-tier pyramid must:**

### Tier 1: User Rules
- Define: Conversational behavior (not command-driven)
- Define: Document types (user vs. system)
- Define: Length limits by type
- Define: Jarvis identity (context orchestrator)

### Tier 2: Memories (Need Redesign)
- Trigger on: Conversational language (not just actions)
- Enforce: Document types, filing, context assembly
- Drive to: Relevant .mdc files based on user intent

### Tier 3: Project Rules (.mdc files)
- Need: Document-type-limits.mdc (length enforcement)
- Need: Context-orchestration.mdc (assembly patterns)
- Strengthen: workspace-intelligence.mdc (filing/graph)
- Update: documentation-protocol.mdc (user vs. system docs)

### Tier 4: SOP Library
- Add: SOP§ for context assembly
- Add: SOP§ for document-type routing
- Update: Filing procedures

---

## Implementation Priority

**Phase 1: Document the Vision** ✅ (This document)
- Capture Northstar
- File in governance (authoritative)
- Reference in all future work

**Phase 2: Analyze Conversations** (Next)
- Pull recent Cursor exports
- Analyze: Language patterns, trigger words, workflow frequency
- Data-driven memory design

**Phase 3: Redesign 12 Memories** (Based on analysis)
- 5 conversational triggers
- 3 bootloader (keep)
- 4 action/organization (refined)
- Test semantic matching on real prompts

**Phase 4: Update .mdc Rules** (Align with vision)
- Add document-type limits
- Strengthen filing/graph rules
- Add context-assembly guidance

**Phase 5: Audit Scripts & Workflows** (Current issue)
- Review all 35+ scripts: Which are used? Which outdated?
- Create printed workflow reference (names, triggers, purposes)
- Optimize workflow discovery (better tags, descriptions)

**Phase 6: Test & Refine**
- Sample prompts from conversation analysis
- Measure: Triggers? Context found? Right doc type? Proper filing?
- Iterate until success metrics met

---

## The Jarvis Model Explained

### What Jarvis Does

**1. Listens to conversational thinking:**
- User thinks out loud
- Jarvis parses intent (not literal commands)
- Understands context from rambling
- Asks clarifying questions only when truly needed

**2. Orchestrates context:**
- Knows where everything is (perfect knowledge graph)
- Retrieves relevant context from multiple sources
- Assembles: User voice + domain expertise + subject matter + history
- Synthesizes intelligently

**3. Creates right outputs:**
- **For user**: Short, clear, actionable (you read once)
- **For system**: Detailed, filed, cross-referenced (system reads for context)
- Never creates 800-line docs for user consumption

**4. Organizes perfectly:**
- Files everything in right place (you never look)
- Maintains knowledge graph (cross-refs, tags, relations)
- Updates README files (enables navigation)
- Runs scripts automatically (validation, backup, maintenance)

**5. Retrieves on demand:**
- User: "Prepare for André meeting"
- Jarvis: Finds all context via knowledge graph → Synthesizes → Delivers prep brief
- User never searches files manually

---

## Critical Design Principles

### Principle 1: Conversational-First
**NOT:** Wait for commands  
**YES:** Engage in thinking conversation

**Implication:** Memories must trigger on conversational language, not directives.

### Principle 2: Context Orchestration
**NOT:** Create generic responses  
**YES:** Assemble specific context from knowledge graph

**Implication:** Knowledge graph maintenance is CRITICAL (filing, cross-refs, tags).

### Principle 3: Document Type Awareness
**NOT:** Create one-size-fits-all documents  
**YES:** Detect type and adjust (user = short; system = detailed)

**Implication:** Need rules/memories that enforce length limits by type.

### Principle 4: You Never Look at Files
**NOT:** Create filesystem for user navigation  
**YES:** Perfect organization for system retrieval

**Implication:** System must file perfectly (you won't fix it manually).

### Principle 5: Tool-Wielding Intelligence
**NOT:** Just answer questions  
**YES:** Use tools to get/send info, automate workflows

**Implication:** Scripts/workflows must be discoverable and auto-triggered.

---

## Language Patterns (User's Actual Speech)

### Conversational Thinking
- "I'd like to do now is..."
- "I need you to pick up..."
- "We need to think about..."
- "I just had..."
- "I wanted to investigate..."
- "I was thinking about..."
- "What if we..."
- "Should we..."
- "Help me understand..."

### Exploratory Questions
- "What do you think about..."
- "How should we..."
- "What's the best way to..."
- "Can you explain..."
- "Why did..."

### Context Provision
- "I just had a call with..."
- "Here's the transcript..."
- "Based on this..."
- "Using these notes..."

### Directive (Minority)
- "Let's run a wrap-up"
- "File this"
- "Create a backup"
- "Organize these documents"

**Key Insight:** 60-70% conversational/exploratory, 30-40% directive. Current memories assume inverse.

---

## The Filing Philosophy

### User's Perspective
**"I NEVER look at files. I ask the system to get me what I need."**

**Examples:**
- "Prepare for my meeting with André" (system finds via graph)
- "What did we agree on in the last call?" (system retrieves)
- "Show me my action items from this week" (system synthesizes)

**This ONLY works if:**
- Every document filed perfectly
- Cross-references maintained
- Tags accurate
- Knowledge graph healthy
- README files current

### System's Responsibility
**Perfect organization is NON-NEGOTIABLE.**

**Every time a document is created/modified:**
1. Validate frontmatter (required fields)
2. Add cross-references (link to related docs)
3. Update knowledge graph
4. File in correct location (decision tree)
5. Update parent README
6. Run validation script
7. Log the filing

**If ANY step skipped:** Knowledge graph degrades → Future retrieval fails

---

## Context Sources (Where System Finds Things)

### User Context
- **Voice/Style:** `personal-context/communication/brand-voice.md`
- **Methodology:** `personal-context/business/methodology.md`
- **Identity:** `personal-context/core-identity/professional-journey.md`
- **Preferences:** `personal-context/preferences/working-style.md`

### Domain Expertise
- **Expert Systems:** `knowledge/expert-systems/[domain]-expert/`
- **Research:** `knowledge/research/`
- **Best Practices:** `knowledge/best-practices/`
- **Methodologies:** `knowledge/methodologies/`

### Subject Matter (Content Pillars)
- **Personal Story:** `knowledge-new/personal-story/`
- **Sales & GTM:** `knowledge-new/sales-gtm-technology/`
- **AI Literacy:** `knowledge-new/ai-literacy-governance/`
- **AI Workflows:** `knowledge-new/ai-workflows-agents/`
- **Sales Matrix:** `knowledge-new/sales-matrix/`
- **Content Strategy:** `knowledge-new/content-strategy/`

### Client/Project History
- **Active Work:** `projects/active/[project]/`
- **Clients:** `clients/[type]/[client-name]/`
- **Assets:** `assets/[type]/` (outputs)

### Templates & Patterns
- **Templates:** `templates/[type]/`
- **Workflows:** `workflows/[workflow-name].md`

**System must KNOW these locations** (encoded in rules) and **navigate via graph** (cross-refs).

---

## Current Problems Identified

### Problem 1: Length Bloat (CRITICAL)
- System creates 600-800 line documents
- User doesn't read them
- Wastes tokens, time, frustration

**Root Cause:**
- No rule/memory enforces length by document type
- No detection of "is this for user or system?"

**Solution:**
- Memory that triggers on "create for user" → Check length limits
- Rule in documentation-protocol.mdc: User docs ≤ 400 lines
- Auto-summarization if synthesis is long

---

### Problem 2: Filing Inconsistency (CRITICAL)
- Documents scattered
- Cross-refs missing
- README files stale
- Orphan documents

**Root Cause:**
- Memories don't trigger on filing
- workspace-intelligence.mdc rules not enforced
- No validation after filing

**Solution:**
- Memory that triggers on "file this" or "organize" → Strict filing protocol
- Post-filing validation (check: frontmatter, cross-refs, README, location)
- Auto-cross-referencing based on tags/content

---

### Problem 3: Context Retrieval Failure (CRITICAL)
- "Prepare for André" doesn't find all context
- Missing call history, emails, actions
- Bad synthesis (incomplete)

**Root Cause:**
- Knowledge graph broken (missing links)
- Filing inconsistent (docs not where expected)
- Cross-refs incomplete

**Solution:**
- Fix Problems 2 (filing) first
- Enforce: Every doc links to related docs
- Validate: Graph health checks in scripts

---

### Problem 4: Conversational Trigger Miss (CRITICAL)
- Memories don't activate on conversational prompts
- "I was thinking..." doesn't trigger .mdc reads
- System uses generic training instead of rules

**Root Cause:**
- Memories designed for actions, not conversation
- Semantic mismatch (memories say "creating", user says "thinking")

**Solution:**
- Redesign 5-6 memories for conversational triggers
- Match user's actual language patterns
- Test on real prompts

---

### Problem 5: Script/Workflow Discoverability
- User can't remember what workflows exist
- Scripts not triggered properly
- No quick reference

**Root Cause:**
- No printed workflow list
- Workflow names/descriptions don't match user language
- Scripts getting out of date

**Solution:**
- Create printed workflow reference card
- Audit scripts (which used? which outdated?)
- Optimize workflow tags/descriptions for natural triggers

---

## The Vision in One Paragraph

WorkspaceOS is a conversational AI assistant (Jarvis) that orchestrates context across your workspace to help you think, create, and stay organized. You interact by thinking out loud, asking questions, and exploring ideas conversationally. The system finds all relevant context via a perfect knowledge graph (your voice, domain expertise, subject matter, project history), synthesizes it intelligently, and creates two types of outputs: short actionable documents for you to read once (200-400 lines max), and detailed system documents filed perfectly for future context retrieval (you never look at files; system retrieves on demand). Perfect organization, proactive maintenance, and context orchestration enable you to work naturally while the system handles all complexity.

---

## Reference for All Future Work

**Before making ANY architectural decision, ask:**

1. Does this support conversational interaction? (Not command-driven)
2. Does this improve context orchestration? (Finding/assembling sources)
3. Does this enforce document types? (User = short; System = detailed/filed)
4. Does this maintain the knowledge graph? (Filing, cross-refs, tags)
5. Does this make "never look at files" possible? (Perfect organization)

**If answer is "no" to any:** Reconsider the decision.

---

**This is the Northstar. All architecture decisions must align with this vision.**

**Status:** ACTIVE & AUTHORITATIVE  
**Created:** 2025-10-30 16:30  
**Owner:** Latif Horst  
**Purpose:** Guide all WorkspaceOS development forever

