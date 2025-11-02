---
type: document
status: active
created: 2025-10-16
updated: 2025-11-01
tags: [workflows, orchestration, tier-2]
summary: "Workflow blueprints for context orchestration: reusable, context-aware templates for dynamic task execution"
---

# Workflows Directory

**Purpose:** Workflow blueprints for dynamic context orchestration ("Custom GPTs on the fly")

## How Workflows Work

| Step | Process |
|------|---------|
| 1 | You make natural language request |
| 2 | WorkspaceOS identifies intent (keywords) |
| 3 | Discovers matching workflow (semantic search) |
| 4 | Assembles required context (loads files) |
| 5 | Prompts for dynamic inputs |
| 6 | Executes workflow (generates outputs) |

**Auto-handled:** No manual file location, context assembly, template tracking, or prompt setup needed

## Available Workflows

### Coaching Call Asset Generation

**File:** `coaching-call-asset-generation.md`

**When to Use:**
- After any coaching client call (discovery, onboarding, consulting, review)
- Have call transcript + need structured analysis
- Need both client-facing summaries and internal specs

**Produces:**
1. Client Profile Intelligence
2. Buildable Solutions Matrix
3. Content Goldmine (quotes/insights)
4. Program Customization (learning path)
5. Client-Facing Summary
6. Internal Action Plan (prioritized builds)
7. Knowledge Base Updates

**Usage:**
```
"Here's transcript from call with André, please create assets"
"Process this transcript: assets/transcripts/andre-session-1.txt"
"Analyze coaching call: [paste transcript]"
```

**Execution Time:** 2-5 minutes  
**Context Loaded:** Brand voice + analysis framework + transcript  
**Outputs:** Markdown analysis (ready to save), client summary (ready to send), build specs (ready to execute)

## Creating Workflows

**Template Location:** `knowledge/governance/ORCHESTRATION-ENGINE-SPECIFICATION.md`

**Template Structure:**
```yaml
---
type: workflow
status: active
created: YYYY-MM-DD
updated: YYYY-MM-DD
name: "Workflow Name"
description: "What this does, when to use"
tags: [keyword1, keyword2]
version: 1.0
summary: "One sentence"

required_contexts:
  context_alias:
    type: file
    path: "path/to/file.md"
  user_input:
    type: placeholder
    prompt: "Question for user"
    optional: true

required_tools: ["none"]

prompt_template: |
  Your template here using {{context_alias}}
---
```

**Best Practices:**
- Discovery: Descriptive names, relevant tags, detailed descriptions
- Context: Load only needed, mark optional, use clear aliases
- Prompts: Specific output format, examples, structured sections
- Testing: Real data, verify placeholders, check outputs, handle errors

## Workflow Discovery

**Matching order:**
1. Exact name matching (highest priority)
2. Tag matching (keyword-based)
3. Semantic description matching (natural language)

**Good Triggers:** "Create coaching call assets" → "Analyze transcript" + "coaching" → "Generate client deliverables"

**Poor Triggers:** "Do the thing" (too vague) → "Process this" (no context)

**Pro Tip:** Name/describe workflows using phrases you'd actually say

## Future Workflow Ideas

**Content Creation:** draft-linkedin-post, create-email-sequence, write-case-study

**Sales/Client:** discovery-call-prep, proposal-generator, meeting-notes-summary

**Development:** code-review-summary, documentation-generator, test-case-generator

**Research:** market-research-analysis, competitive-intelligence, technology-evaluation

## Technical Details

| Aspect | Specification |
|--------|---------------|
| **Max context file** | 2000 lines (auto-truncated with warning) |
| **Context assembly** | All loaded before execution (no recursive) |
| **Optional contexts** | Show "[Context not available]" if missing |
| **Error handling** | Missing required files abort; bad YAML shows error; unreplaced placeholders warn |
| **Performance** | Fast = few small files; comprehensive = multiple large files |

## Future Enhancements

Workflow execution logs (to `logs/workflow-executions/`):
- Timestamp
- Workflow name
- Context loaded
- Execution time
- Success/failure
- Outputs generated

## Related Docs

| Document | Purpose |
|----------|---------|
| ORCHESTRATION-ENGINE-SPECIFICATION.md | Workflow specification |
| TIER-2-WORKSPACEOS-ARCHITECTURE.md | Tier 2 architecture |
| SYSTEM-GUIDE.md | System guide |

---

**Status:** Active | **Workflows Available:** 1 | **Updated:** 2025-11-01


