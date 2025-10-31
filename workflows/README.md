---
type: document
status: active
created: 2025-10-16
updated: 2025-10-20 19:34
tags: [workflows, orchestration, tier-2, user-guide]
relations: ["ORCHESTRATION-ENGINE-SPECIFICATION.md"]
---

# Workflows Directory

This directory contains **workflow blueprints** that enable dynamic context orchestration in WorkspaceOS. Think of these as "Custom GPTs on the fly" - reusable, context-aware prompt templates that automatically assemble the right information and execute complex tasks.

## How Workflows Work

### The Magic Flow

1. **You make a natural language request** (e.g., "Analyze André's call transcript and create the assets")
2. **WorkspaceOS identifies your intent** (keywords: coaching, transcript, assets)
3. **Discovers the matching workflow** (semantic search through `/workflows/`)
4. **Assembles required context** (loads your voice, templates, etc.)
5. **Prompts for dynamic inputs** (asks for the transcript)
6. **Executes the workflow** (generates all deliverables)

### No Manual Setup Required

You don't need to:
- Remember where files are located
- Manually copy-paste context
- Track which templates to use
- Assemble prompts yourself

WorkspaceOS does all of this automatically based on the workflow definition.

---

## Available Workflows

### 1. Coaching Call Asset Generation

**File**: `coaching-call-asset-generation.md`

**Purpose**: Transforms coaching call transcripts into comprehensive client intelligence and deliverables

**When to Use**:
- After any coaching client call (discovery, onboarding, consulting, review)
- When you have a call transcript and need structured analysis
- To generate both client-facing summaries and internal build specifications

**What It Produces**:
1. **Client Profile Intelligence** - Technical capability assessment, role context, pain point matrix
2. **Buildable Solutions Matrix** - Detailed specifications for custom GPTs, automations, and integrations
3. **Content Goldmine** - Verbatim quotes and insights for marketing
4. **Program Customization** - Personalized learning path and GPT recommendations
5. **Client-Facing Summary** - Professional deliverable in your voice
6. **Internal Action Plan** - Prioritized build queue with time estimates
7. **Knowledge Base Updates** - System improvements and insights

**How to Use**:

**Simple Version**:
```
"Here's the transcript from my call with André, please create the assets"
```

**With File Reference**:
```
"Process this coaching call transcript: assets/transcripts/andre-session-1.txt"
```

**With Pasted Content**:
```
"Analyze this coaching call and generate deliverables:

[Paste full transcript here]
"
```

**Time to Execute**: 2-5 minutes depending on transcript length

**Context Loaded**:
- Your brand voice and communication style (from `personal-context/`)
- Complete analysis framework (from workflow template)
- The call transcript (you provide)

**Outputs**:
- Structured markdown analysis (ready to save)
- Client-facing summary (ready to send)
- Internal build specifications (ready to execute)

---

## Creating New Workflows

Workflows follow the specification in: `knowledge/governance/ORCHESTRATION-ENGINE-SPECIFICATION.md`

### Workflow Template Structure

```yaml
---
type: workflow
status: active
created: YYYY-MM-DD
updated: YYYY-MM-DD
name: "Human-Readable Workflow Name"
description: "Detailed description of what this workflow does and when to use it"
tags: [keyword1, keyword2, keyword3]
version: 1.0
relations: []
summary: "One sentence summary"

required_contexts:
  context_alias_1:
    type: file
    path: "relative/path/to/file.md"
  context_alias_2:
    type: placeholder
    prompt: "Question to ask user for this input"
  context_alias_3:
    type: file
    path: "another/path.md"
    optional: true

required_tools:
  - "none"

prompt_template: |
  Your complete prompt template here.
  
  Use {{context_alias_1}} to inject context.
  Use {{context_alias_2}} for user-provided data.
  
  The template can be as long as needed.
---
```

### Best Practices

**Discovery:**
- Use descriptive names that match natural language requests
- Include relevant tags for semantic search
- Write detailed descriptions that explain when to use the workflow

**Context:**
- Only load context that's truly needed
- Mark optional contexts as `optional: true`
- Use clear alias names (they'll appear in the prompt)

**Prompts:**
- Be specific about the expected output format
- Include examples when helpful
- Structure the prompt for clarity
- Use sections and markdown formatting

**Testing:**
- Test with real data before committing
- Verify all placeholders are replaced
- Check that outputs match expectations
- Ensure error cases are handled

---

## Workflow Discovery Tips

The orchestration engine finds workflows by:

1. **Exact name matching** (highest priority)
2. **Tag matching** (keyword-based)
3. **Semantic description matching** (natural language)

**Good Triggers** (easy to discover):
- "Create coaching call assets" → finds "Coaching Call Asset Generation"
- "Analyze transcript" + "coaching" → finds coaching workflow
- "Generate client deliverables" → semantic match

**Poor Triggers** (hard to match):
- "Do the thing" → too vague
- "Process this" → no context
- Using completely different terminology than workflow tags

**Pro Tip**: When creating workflows, think about the natural language phrases you'd actually say, and use those words in the name, description, and tags.

---

## Examples of Future Workflows

Here are workflow ideas for future development:

### Content Creation Workflows
- `draft-linkedin-post-from-notes.md` - Turn content pillars into LinkedIn posts
- `create-email-sequence.md` - Generate nurture email series
- `write-case-study.md` - Transform client results into case studies

### Sales & Client Workflows
- `discovery-call-prep.md` - Research and prepare for discovery calls
- `proposal-generator.md` - Create customized proposals
- `meeting-notes-summary.md` - Structure meeting notes with action items

### Development Workflows
- `code-review-summary.md` - Analyze code changes and provide feedback
- `documentation-generator.md` - Create docs from code and comments
- `test-case-generator.md` - Generate test cases from requirements

### Research Workflows
- `market-research-analysis.md` - Analyze industry trends and insights
- `competitive-intelligence.md` - Research and compare competitors
- `technology-evaluation.md` - Evaluate new tools and platforms

---

## Technical Notes

### File Limits
- Maximum 2000 lines per context file
- Files exceeding this are automatically truncated
- Truncation warning is shown to user

### Context Assembly
- All contexts are loaded before execution
- Single-pass placeholder substitution (no recursive replacement)
- Optional contexts use "[Context not available]" if missing

### Error Handling
- Missing required files abort execution
- Malformed YAML shows syntax error
- Unreplaced placeholders generate warnings

### Performance
- Fast workflows: Use few, small context files
- Comprehensive workflows: May load multiple large files
- User always sees what's being loaded

---

## Workflow Execution Logs

Future enhancement: Workflow executions will be logged to `logs/workflow-executions/` with:
- Timestamp
- Workflow name
- Context loaded
- Execution time
- Success/failure status
- Outputs generated

---

## Related Documentation

- **Orchestration Specification**: `knowledge/governance/ORCHESTRATION-ENGINE-SPECIFICATION.md`
- **Tier 2 Architecture**: `knowledge/governance/TIER-2-WORKSPACEOS-ARCHITECTURE.md`
- **System Guide**: `SYSTEM-GUIDE.md`

---

**Status**: Active  
**Workflows Available**: 1  
**Last Updated**: 2025-10-16


