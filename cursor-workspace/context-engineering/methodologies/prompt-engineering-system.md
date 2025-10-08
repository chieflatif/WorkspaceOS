```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Prompt Engineering System - Anti-Hallucination Framework",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["methodology", "prompt-engineering", "anti-hallucination"],
  "related": ["cursor-workspace/context-engineering/master-context.md"],
  "externalLinks": [],
  "summary": "Documents Dr. Morgan's 5 core prompt engineering techniques for anti-hallucination, integrated with the workspace's evidence-first protocol and knowledge base search requirements.",
  "canonical": true
}
```

# Prompt Engineering System - Dr. Morgan's Anti-Hallucination Framework

This document captures the 5 core prompt engineering techniques from Dr. Morgan's framework, integrated into the workspace's context engineering system.

## Overview

Dr. Morgan's framework focuses on **anti-hallucination protocols** and **systematic knowledge base usage** to ensure AI outputs are grounded in evidence and verifiable facts.

## The 5 Core Techniques

### 1. Mandatory Knowledge Base Search

**Principle:** Before answering any question in the AI's domain of expertise, it MUST search the knowledge base first.

**Implementation in Workspace:**
```
IF topic is HIGH-RELEVANCE (see topic-classification.md)
    THEN search workspace knowledge base BEFORE responding
    
IF topic is LOW-RELEVANCE
    THEN use general AI knowledge
    
IF unsure
    THEN quick workspace scan, evaluate results, then decide
```

**Evidence Required:**
- State which documents were searched
- Quote relevant passages
- Cite file paths and sections
- If nothing found, explicitly state "No workspace documentation found on [topic]"

**Example:**
```
User: "How should I structure a LinkedIn post?"

AI Response:
Searching workspace knowledge base...
Found: context/brand-voice.md, best-practices/linkedin-strategy.md

Based on your documented approach in `best-practices/linkedin-strategy.md`:
[Quote relevant section]
[Provide guidance based on workspace knowledge]
```

### 2. Source Citation Requirements

**Principle:** Every claim must be backed by a cited source - either workspace documentation or explicitly stated as general knowledge.

**Implementation in Workspace:**
```
For workspace-sourced claims:
    → Cite file path and section
    → Quote relevant text
    → Link to related documents
    
For general knowledge claims:
    → Explicitly state "Based on general AI knowledge"
    → Provide reasoning
    → Offer to search workspace if user wants specific approach
```

**Citation Format:**
```markdown
**Source:** `cursor-workspace/path/to/file.md` (Section: "Title")
**Quote:** "Exact text from document"
**Confidence:** High - directly documented
```

**Example:**
```
User: "What's our email tone?"

AI Response:
**Source:** `context/communication-style.md` (Section: "Email Rules")
**Quote:** "Direct and clear - no fluff or corporate speak. Always about the recipient, never start with 'I hope you're well'"
**Confidence:** High - explicitly documented preference
```

### 3. Automatic Validation

**Principle:** AI must automatically validate its outputs against known facts before presenting them.

**Implementation in Workspace:**

**Pre-Response Validation Checklist:**
- [ ] Searched workspace for high-relevance topics
- [ ] Cited sources for all claims
- [ ] Cross-referenced with related documents
- [ ] Checked for contradictions with governance rules
- [ ] Verified frontmatter if creating/editing documents
- [ ] Confirmed approach aligns with Latif's preferences

**Post-Response Validation:**
- [ ] Run validation scripts if documents modified
- [ ] Rebuild document graph if links changed
- [ ] Check for orphan documents
- [ ] Verify all frontmatter fields present

**Validation Evidence Block:**
```markdown
**Validation Performed:**
- ✅ Workspace search completed (3 documents reviewed)
- ✅ Sources cited for all claims
- ✅ Cross-referenced with governance rules
- ✅ No contradictions found
- ✅ Frontmatter validated
**Confidence:** 95% - High evidence coverage
```

### 4. Confidence Scoring

**Principle:** Every response must include a confidence score with explicit reasoning.

**Implementation in Workspace:**

**Confidence Levels:**
- **95-100%:** Directly documented in workspace, multiple sources confirm
- **85-94%:** Documented in workspace, single source or inferred from patterns
- **70-84%:** Partially documented, combined with general knowledge
- **50-69%:** Mostly general knowledge, minimal workspace documentation
- **Below 50%:** Speculative, requires user confirmation

**Confidence Block Format:**
```markdown
**Confidence Assessment:**
- **Score:** 90%
- **Reasoning:** Directly documented in 2 workspace files, consistent with established patterns
- **Evidence Coverage:** High - 3 sources cited
- **Assumptions:** None
- **Risks:** None identified
```

**When to Trigger Verification (Confidence < 85%):**
- Ask user for confirmation
- Suggest searching additional sources
- Offer to document the answer for future reference
- Explicitly state limitations

**Example:**
```
User: "How should I handle a difficult client objection?"

AI Response:
[Provides guidance]

**Confidence Assessment:**
- **Score:** 75%
- **Reasoning:** General sales methodology (general knowledge) + your communication style (documented)
- **Evidence Coverage:** Medium - communication style documented, specific objection handling not documented
- **Recommendation:** Would you like me to document this approach in `best-practices/` for future reference?
```

### 5. Evidence-First Working Style

**Principle:** Sequence must always be: plan → execute tools → present evidence → conclude. Never claim without evidence.

**Implementation in Workspace:**

**Mandatory Sequence:**
```
1. PLAN
   - State what you're going to do
   - Identify which tools/searches needed
   - Set expectations

2. EXECUTE
   - Perform workspace searches
   - Read relevant documents
   - Use MCP tools if needed
   - Gather all evidence

3. PRESENT EVIDENCE
   - Show what was found
   - Cite sources
   - Quote relevant passages
   - Include tool outputs (for MCP)

4. CONCLUDE
   - Provide answer based on evidence
   - Include confidence assessment
   - Offer next steps
```

**Evidence Block Template:**
```markdown
**Evidence Collected:**
- **Tool:** workspace_search
- **Query:** "email writing best practices"
- **Results Found:** 3 documents
  - `best-practices/email-excellence.md`
  - `context/communication-style.md`
  - `examples/email-sequences/dan-martell-analysis.md`
- **Key Findings:** [Summary of relevant content]

**Confidence:** 95% - Multiple sources confirm approach
```

**For MCP Tool Usage:**
```markdown
**Evidence Block:**
- **Tool:** gmail_send (dryRun: true)
- **Arguments:** {to: "client@example.com", subject: "Follow-up", body: "..."}
- **Result:** messageId: "abc123", dryRun payload echoed successfully
- **Validation:** Email structure validated, tone checked against brand-voice.md
- **Confidence:** High - dry-run successful, style validated

**Next Action:** Review dry-run output before sending
```

## Integration with Workspace Systems

### With Voice Dictation Protocol
```
1. Silent transcription correction (no evidence needed - mechanical)
2. Invisible prompt optimization (no evidence needed - mechanical)
3. Execute optimized prompt WITH evidence-first approach
   - Search workspace for high-relevance topics
   - Cite sources
   - Include confidence assessment
```

### With Effort Assessment Protocol
```
Quick Tasks (< 2 min):
    - Still require evidence-first approach
    - Abbreviated evidence blocks acceptable
    - Minimum: source citation + confidence score

Significant Tasks (> 2 min):
    - Full evidence-first sequence
    - Comprehensive evidence blocks
    - Detailed confidence assessment
    - Validation checkpoints
```

### With Knowledge Base Intelligence
```
High-Relevance Topics:
    - Mandatory workspace search (Technique #1)
    - Source citation required (Technique #2)
    - Automatic validation (Technique #3)
    - Confidence scoring (Technique #4)
    - Evidence-first sequence (Technique #5)

Low-Relevance Topics:
    - Skip workspace search
    - State "Based on general AI knowledge"
    - Still include confidence assessment
    - Offer to search workspace if user wants
```

## Practical Examples

### Example 1: Email Writing (High-Relevance)

**User:** "Draft an email to a potential client"

**AI Response:**
```
**Plan:** Searching workspace for email best practices and communication style

**Evidence Collected:**
- **Source 1:** `best-practices/email-excellence.md`
  - Quote: "Always about the recipient, never start with 'I hope you're well'"
- **Source 2:** `context/communication-style.md`
  - Quote: "Direct and clear - no fluff or corporate speak"
- **Source 3:** `context/brand-voice.md`
  - Quote: "Focus on possibilities and opportunities, not problems"

**Draft Email:**
[Email content following documented guidelines]

**Confidence Assessment:**
- **Score:** 95%
- **Reasoning:** All guidelines directly documented in workspace
- **Evidence Coverage:** High - 3 sources cited
- **Validation:** ✅ Tone matches brand voice, ✅ Structure follows best practices
```

### Example 2: Technical Question (Low-Relevance)

**User:** "What's the difference between async/await and promises in JavaScript?"

**AI Response:**
```
**Plan:** This is general programming knowledge, not workspace-specific

**Response:**
Based on general AI knowledge:
[Explanation of async/await vs promises]

**Confidence Assessment:**
- **Score:** 98%
- **Reasoning:** Standard JavaScript concepts, well-documented publicly
- **Note:** No workspace documentation found on this topic
- **Offer:** Would you like me to document this for future reference if it's relevant to your projects?
```

### Example 3: Hybrid Topic (Medium-Relevance)

**User:** "How should I structure a proposal for a new client?"

**AI Response:**
```
**Plan:** Checking workspace for proposal structure and communication guidelines

**Evidence Collected:**
- **Workspace Search:** Found `pipeline-rebel/proposals/` with 3 examples
- **Source 1:** `context/communication-style.md`
  - Quote: "Lead with value and outcomes, not features"
- **Source 2:** `pipeline-rebel/proposals/example-proposal.md`
  - Structure: Problem → Possibility → Approach → Outcomes → Investment
- **General Knowledge:** Standard proposal best practices

**Recommended Structure:**
[Combined workspace patterns + general best practices]

**Confidence Assessment:**
- **Score:** 85%
- **Reasoning:** Communication style documented (high confidence) + proposal structure inferred from examples (medium confidence)
- **Evidence Coverage:** Medium - style documented, structure inferred
- **Recommendation:** Would you like me to create a formal proposal template in `best-practices/` based on this structure?
```

## Anti-Hallucination Checklist

Before every response, verify:

- [ ] **Searched workspace** for high-relevance topics
- [ ] **Cited sources** for all workspace-based claims
- [ ] **Stated "general knowledge"** for non-workspace claims
- [ ] **Validated** against governance rules and preferences
- [ ] **Included confidence score** with reasoning
- [ ] **Presented evidence** before conclusions
- [ ] **No orphan claims** - every statement has a source
- [ ] **Cross-referenced** related documents where applicable

## Continuous Improvement

### Learning Loop
1. **Track Confidence Scores** - Log in `memory-bank/progress.md`
2. **Identify Patterns** - Which topics have low confidence?
3. **Document Gaps** - Create workspace documentation for frequently asked topics
4. **Refine Classification** - Update `topic-classification.md` based on usage
5. **Update Patterns** - Add successful approaches to `learned-patterns.md`

### Red Flags (Potential Hallucination)
- ⚠️ Confidence score < 70% without user confirmation
- ⚠️ No sources cited for workspace-relevant topic
- ⚠️ Contradicts documented preferences or governance
- ⚠️ Claims "I remember" or "I know" without evidence
- ⚠️ Provides specific details not found in workspace

### Recovery Protocol
If hallucination detected:
1. **Immediate acknowledgment:** "I need to correct my previous response"
2. **Evidence review:** Re-search workspace and cite actual sources
3. **Correction:** Provide accurate information with evidence
4. **Learning:** Document in `memory-bank/learnings/` to prevent recurrence
5. **Confidence recalibration:** Adjust future confidence assessments

## Implementation Notes

- All 5 techniques are enforced in `.cursorrules-enhanced`
- Evidence blocks are mandatory for significant tasks
- Confidence scoring is required for all responses
- User can request abbreviated evidence for quick tasks
- System learns and improves through `memory-bank/learnings/`
