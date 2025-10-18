---
type: specification
status: active
created: 2025-10-16
updated: 2025-10-16
tags: [orchestration-engine, workflows, specification, tier-2, context-assembly]
purpose: "Formal specification of the Context Orchestration Engine - defines how WorkspaceOS discovers, assembles, and executes user-defined workflows within Cursor IDE constraints."
relations: ["TIER-2-WORKSPACEOS-ARCHITECTURE.md", "TIER-1-ARCHITECTURE.md"]
summary: "Complete implementation specification for the workflow orchestration engine including discovery, parsing, context assembly, template injection, and error handling."
---

# Orchestration Engine Specification

**Version:** 1.0.0  
**Status:** Active  
**Last Updated:** 2025-10-16  
**Applies To:** WorkspaceOS v2.0.2+

---

## Section 1: Overview & Core Principles

### 1.1 Purpose

The **Context Orchestration Engine** enables WorkspaceOS to execute user-defined workflows by:
1. Discovering workflow blueprints that match user intent
2. Dynamically assembling required context (files, user input, expert systems)
3. Generating meta-prompts by injecting context into templates
4. Executing the assembled prompt to complete the user's task

This creates "custom GPTs on the fly" - allowing users to define powerful, reusable workflows without coding.

### 1.2 Core Principles

**Simplicity First:**
- The engine must be implementable by an AI reading rules
- No external parsers or complex infrastructure required
- Works natively within Cursor IDE constraints

**Single-Pass Execution:**
- Context is assembled once
- Placeholders are substituted once (never recursively)
- Clean, predictable behavior

**Graceful Degradation:**
- Errors don't crash the system
- Clear error messages guide the user to resolution
- Missing files, malformed YAML, etc. are handled gracefully

**Extensibility:**
- Schema supports future enhancements (tools, API calls)
- Blueprint structure can evolve without breaking existing workflows

---

## Section 2: Workflow Discovery Mechanism

### 2.1 Trigger Conditions

The orchestration engine activates when:
1. User makes a request via natural language
2. The AI determines (via Stage 2: Intent Understanding) that the request might match a workflow
3. The AI searches the `/workflows/` directory for matching blueprints

### 2.2 Search Algorithm

**Step 1: Semantic Search**
```
1. Read user's request
2. Extract key concepts and intent
3. Search /workflows/*.md files
4. Compare user intent against workflow frontmatter:
   - name field (exact or partial match)
   - description field (semantic similarity)
   - tags array (keyword matching)
5. Rank results by relevance score
```

**Relevance Scoring:**
- Exact `name` match: Score = 100
- Partial `name` match: Score = 80
- `tags` match (each tag): Score += 20
- `description` semantic similarity: Score += 0-50

**Step 2: Selection Logic**
```
IF no workflows score above 40:
    RETURN null (no workflow found, proceed with normal AI response)
ELSE IF exactly one workflow scores above 60:
    SELECT that workflow automatically
ELSE IF multiple workflows score above 60:
    PRESENT top 2-3 to user for clarification
    WAIT for user selection
    SELECT chosen workflow
```

### 2.3 Example

**User Request:** "Draft a LinkedIn post from my content pillar notes"

**Engine Process:**
1. Search `/workflows/` directory
2. Find `draft-linkedin-post-from-notes.md`
3. Check frontmatter:
   - `name`: "Draft LinkedIn Post from Notes" → Partial match (score: 80)
   - `tags`: ["linkedin", "content-creation"] → Match (score: +40)
   - **Total Score: 120**
4. Auto-select this workflow (score > 60, only match)

---

## Section 3: Workflow Blueprint Schema

### 3.1 Required Frontmatter Fields

Every workflow MUST have this frontmatter structure:

```yaml
---
name: "Human-readable workflow name"
description: "Detailed description of what this workflow does and when to use it"
tags: [tag1, tag2, tag3]
version: 1.0

required_contexts:
  context_alias_1:
    type: file
    path: "relative/path/to/file.md"
  context_alias_2:
    type: placeholder
    prompt: "Question to ask the user for this input"
  context_alias_3:
    type: file
    path: "another/path.md"
    optional: true  # If file doesn't exist, skip it (don't error)

required_tools:
  - "none"  # For v2.0.2 - future: ["grep", "run_command", etc.]

prompt_template: |
  [Multi-line template string using {{alias}} placeholders]
---
```

### 3.2 Field Definitions

**name** (string, required)
- Human-readable name for the workflow
- Used in discovery matching
- Should be descriptive and unique

**description** (string, required)
- Detailed explanation of workflow purpose
- When to use it, what it produces
- Used in semantic search

**tags** (array, required)
- Keywords for discovery
- Use lowercase, kebab-case
- Examples: ["linkedin", "blog-post", "meeting-notes"]

**version** (number, required)
- Semantic versioning (major.minor)
- Allows future workflow evolution

**required_contexts** (object, required)
- Key-value pairs where:
  - **Key**: Alias name (used in template)
  - **Value**: Context definition object

**Context Definition Object:**
```yaml
type: file | placeholder | tool_output  # v2.0.2 supports file and placeholder only
path: "..." # Required if type=file
prompt: "..." # Required if type=placeholder
optional: true|false # Default: false
```

**required_tools** (array, required)
- List of tools needed for execution
- v2.0.2: Must be ["none"]
- Future: ["grep", "run_command", "web_search"]

**prompt_template** (string, required)
- Multi-line template using `{{alias}}` placeholders
- Will be assembled into final meta-prompt
- Must reference all non-optional required_contexts

### 3.3 Complete Example

```yaml
---
name: "Draft LinkedIn Post from Notes"
description: "Uses a specific set of notes to draft a LinkedIn post in the user's brand voice, following proven engagement strategies."
tags: [linkedin, content-creation, social-media]
version: 1.0

required_contexts:
  brand_voice:
    type: file
    path: "personal-context/communication/brand-voice.md"
  linkedin_strategy:
    type: file
    path: "knowledge/expert-systems/content-expert/linkedin-strategy.md"
    optional: true
  source_notes:
    type: placeholder
    prompt: "Which content pillar notes file should I use? (provide path)"

required_tools:
  - "none"

prompt_template: |
  **Context:**
  1. **Brand Voice & Style Guide:**
      ```
      {{brand_voice}}
      ```
  2. **LinkedIn Content Strategy:**
      ```
      {{linkedin_strategy}}
      ```
  3. **Source Notes:**
      ```
      {{source_notes}}
      ```

  **Task:**
  Using the provided context, please perform the following actions:
  1. **Analyze:** Read the Brand Voice, LinkedIn Strategy, and Source Notes.
  2. **Draft:** Write a new LinkedIn post based on the key ideas in the Source Notes.
  3. **Apply Strategy:** The post's structure MUST follow the principles outlined in the LinkedIn Content Strategy.
  4. **Apply Voice:** The post's tone and style MUST adhere to the Brand Voice & Style Guide.
  5. **Output:** Provide only the final, complete, and ready-to-publish LinkedIn post. Do not include any of your own commentary or preamble.
---
```

---

## Section 4: Context Assembly Algorithm

### 4.1 High-Level Process

```
1. Parse workflow frontmatter (required_contexts object)
2. For each context in required_contexts:
   a. If type=file: Read file content
   b. If type=placeholder: Prompt user for input
   c. If optional=true and action fails: Skip, continue
   d. If optional=false and action fails: Error, abort
3. Store all assembled context in variables (keyed by alias)
4. Proceed to meta-prompt generation
```

### 4.2 Detailed Algorithm

#### Step 4.2.1: Parse Required Contexts

```javascript
// Pseudocode for AI interpretation

function parseRequiredContexts(workflow_frontmatter):
    contexts = workflow_frontmatter.required_contexts
    assembled_context = {}
    
    for alias, definition in contexts:
        try:
            if definition.type == "file":
                content = readFile(definition.path)
                assembled_context[alias] = content
            
            elif definition.type == "placeholder":
                user_input = promptUser(definition.prompt)
                
                // If placeholder response looks like a file path, read it
                if user_input.endsWith('.md') or user_input.contains('/'):
                    content = readFile(user_input)
                    assembled_context[alias] = content
                else:
                    // Treat as literal text
                    assembled_context[alias] = user_input
            
            else:
                throw Error("Unknown context type: " + definition.type)
        
        catch error:
            if definition.optional == true:
                // Skip this context, continue with others
                assembled_context[alias] = "[Context not available]"
                log_warning("Optional context " + alias + " not found: " + error)
            else:
                // Abort execution, report error
                throw Error("Required context " + alias + " failed: " + error)
    
    return assembled_context
```

#### Step 4.2.2: File Reading Rules

**Size Limits:**
- Maximum file size per context: **2000 lines**
- If file exceeds 2000 lines:
  - Read first 2000 lines
  - Append notice: `\n\n[... content truncated at 2000 lines ...]`
  - Log warning to user

**File Reading Implementation:**
```python
# Pseudocode

def readFile(path):
    full_path = resolve_workspace_path(path)
    
    if not file_exists(full_path):
        raise FileNotFoundError(f"Context file not found: {path}")
    
    lines = read_file_lines(full_path)
    
    if len(lines) > 2000:
        lines = lines[:2000]
        lines.append("\n\n[... content truncated at 2000 lines ...]")
        warn_user(f"Context file {path} exceeded 2000 lines and was truncated")
    
    return "\n".join(lines)
```

#### Step 4.2.3: User Prompting Rules

When type=placeholder:
1. Display the `prompt` text to the user
2. Wait for user response
3. Validate response is not empty
4. Determine if response is a file path or literal text
5. Process accordingly

**Example Interaction:**
```
AI: "Which content pillar notes file should I use? (provide path)"
User: "assets/content-pillars/ai-orchestration.md"
AI: [Reads that file, stores content in source_notes variable]
```

---

## Section 5: Meta-Prompt Generation & Execution

### 5.1 Placeholder Syntax

**Official Syntax:** `{{alias_name}}`

**Rules:**
- Double curly braces required
- Alias must match a key in required_contexts
- Whitespace inside braces is ignored: `{{alias}}` == `{{ alias }}`
- Case-sensitive: `{{Brand_Voice}}` ≠ `{{brand_voice}}`

### 5.2 Substitution Algorithm

**CRITICAL: Single-Pass Substitution Rule**

```python
# Pseudocode

def generateMetaPrompt(prompt_template, assembled_context):
    final_prompt = prompt_template
    
    # Single-pass substitution: iterate once, replace all
    for alias, content in assembled_context.items():
        placeholder = "{{" + alias + "}}"
        
        # Replace ALL occurrences of this placeholder
        final_prompt = final_prompt.replace(placeholder, content)
    
    # Check for unreplaced placeholders (indicates error)
    remaining_placeholders = find_all_patterns(final_prompt, r'\{\{.*?\}\}')
    
    if remaining_placeholders:
        warn_user(f"Warning: These placeholders were not replaced: {remaining_placeholders}")
        warn_user("This may indicate a typo in the workflow template")
    
    return final_prompt
```

**Why Single-Pass?**
- Prevents recursive substitution bugs
- If a context file contains `{{something}}`, it's treated as literal text
- Predictable, safe behavior

**Example:**
```
Template: "Use this voice: {{brand_voice}}"
brand_voice content: "Be authentic and use {{emotion}} in writing"
Result: "Use this voice: Be authentic and use {{emotion}} in writing"

Note: {{emotion}} is NOT substituted (not in required_contexts)
This is literal text from the brand_voice file
```

### 5.3 Execution

Once meta-prompt is generated:
1. The AI executes the final prompt
2. The prompt now contains all context, properly assembled
3. The AI's response is the workflow output

**Integration Point:**
- This execution happens in **Stage 4 (Solution Generation)** of the 7-stage pipeline
- The workflow engine is a specialized mode within Solution Generation

---

## Section 6: Error Handling & Edge Cases

### 6.1 Error Taxonomy

| Error Type | Cause | Severity | Handling |
|------------|-------|----------|----------|
| Malformed YAML | Syntax error in frontmatter | CRITICAL | Abort, show syntax error location |
| Missing Required File | Context file not found, optional=false | CRITICAL | Abort, show file path attempted |
| Missing Optional File | Context file not found, optional=true | WARNING | Continue, insert "[Context not available]" |
| File Too Large | Context file > 2000 lines | WARNING | Truncate at 2000, append notice |
| Empty Placeholder | User provides no input for placeholder | MODERATE | Prompt again, or use empty string |
| Context Overflow | Total meta-prompt exceeds token limit | CRITICAL | Attempt summarization, or abort |
| Unknown Context Type | type field has invalid value | CRITICAL | Abort, show valid types |
| Unreplaced Placeholders | Template has {{alias}} not in contexts | WARNING | Show warning, continue execution |

### 6.2 Detailed Error Handling

#### 6.2.1 Malformed YAML

**Detection:** YAML parser fails when reading workflow frontmatter

**Response:**
```
❌ Workflow Error: Malformed YAML in workflow file

File: workflows/draft-linkedin-post.md
Error: Invalid YAML syntax at line 8

The workflow frontmatter could not be parsed. Please check the YAML syntax.

Common issues:
- Missing quotes around strings with special characters
- Incorrect indentation (use 2 spaces, not tabs)
- Unclosed brackets or braces

Would you like me to help fix the YAML syntax?
```

#### 6.2.2 Missing Required File

**Detection:** File read fails, optional=false

**Response:**
```
❌ Workflow Error: Required context file not found

Workflow: Draft LinkedIn Post from Notes
Missing Context: brand_voice
Expected Path: personal-context/communication/brand-voice.md

This file is required for the workflow to execute.

Options:
1. Create the file at the expected path
2. Update the workflow to use a different path
3. Mark this context as optional (if appropriate)

Would you like me to help create this file?
```

#### 6.2.3 Context Overflow

**Detection:** Total meta-prompt length exceeds token limit

**Response:**
```
⚠️  Workflow Warning: Context overflow detected

The assembled meta-prompt exceeds the AI's context window.

Total tokens: ~85,000 (limit: ~80,000)

Attempting automatic resolution:
1. Summarizing less critical context sections...
2. Retrying with compressed context...

[If retry fails]

❌ Unable to execute workflow with current context

The assembled context is too large. Options:
1. Reduce the size of context files
2. Mark some contexts as optional
3. Split this into multiple smaller workflows

Would you like me to analyze which contexts are largest?
```

### 6.3 Edge Case Handling

#### Edge Case 1: Multiple Matching Workflows

**Scenario:** 2+ workflows score above 60 on relevance

**Handling:**
```
🔍 Multiple workflows found for your request:

1. **Draft LinkedIn Post from Notes**
   Tags: linkedin, content-creation
   Description: Uses notes to draft a LinkedIn post in your brand voice

2. **Create Social Media Post**
   Tags: social-media, content-creation  
   Description: General-purpose social media post creator

3. **LinkedIn Comment Reply**
   Tags: linkedin, engagement
   Description: Craft thoughtful replies to LinkedIn comments

Which workflow would you like to use? (Enter 1, 2, or 3)
```

#### Edge Case 2: No Matching Workflows

**Scenario:** No workflows score above 40

**Handling:**
- Engine returns null
- AI proceeds with normal response (no workflow)
- User doesn't see any error (seamless fallback)

#### Edge Case 3: Placeholder is File Path

**Scenario:** User provides "assets/notes.md" for a placeholder

**Handling:**
```python
if placeholder_response.endsWith('.md') or '/' in placeholder_response:
    # Treat as file path
    content = readFile(placeholder_response)
else:
    # Treat as literal text
    content = placeholder_response
```

This allows flexible input:
- User can provide file path: "assets/notes.md"
- Or paste content directly: "Here are my notes: ..."

---

## Section 7: Future Enhancements (v2.1+)

### 7.1 Tool Integration

**Planned:** `required_tools` will support actual tool execution

**Example Schema:**
```yaml
required_contexts:
  search_results:
    type: tool_output
    tool: grep
    args:
      pattern: "TODO"
      path: "src/"
```

**Implementation:** Engine will execute tool, capture output, inject into context

### 7.2 API Context

**Planned:** Fetch context from external APIs

**Example Schema:**
```yaml
required_contexts:
  latest_analytics:
    type: api_call
    endpoint: "https://api.example.com/analytics"
    auth: "env:API_KEY"
```

### 7.3 Conditional Context

**Planned:** Load context based on conditions

**Example Schema:**
```yaml
required_contexts:
  error_logs:
    type: file
    path: "logs/errors.log"
    condition: "if logs/errors.log exists"
```

### 7.4 Context Transformations

**Planned:** Apply transformations before injection

**Example Schema:**
```yaml
required_contexts:
  code_snippet:
    type: file
    path: "src/main.py"
    transform: "extract_functions"  # Only inject function signatures
```

---

## Appendix A: Validation Checklist

Use this checklist when creating new workflows:

✅ **Frontmatter Validation**
- [ ] `name` is descriptive and unique
- [ ] `description` is detailed (2-3 sentences)
- [ ] `tags` array has 2-5 relevant keywords
- [ ] `version` is specified (start with 1.0)

✅ **Context Validation**
- [ ] All `required_contexts` use alias keys (not file paths as keys)
- [ ] Each context has `type` field (file or placeholder)
- [ ] File contexts have valid `path` field
- [ ] Placeholder contexts have clear `prompt` field
- [ ] Optional contexts marked with `optional: true`

✅ **Template Validation**
- [ ] `prompt_template` uses `{{alias}}` syntax (double braces)
- [ ] All non-optional context aliases referenced in template
- [ ] Template provides clear instructions to AI
- [ ] Expected output format is specified

✅ **Test Execution**
- [ ] Workflow executes without errors
- [ ] Context is assembled correctly
- [ ] Output matches expected format
- [ ] Error cases handled gracefully

---

## Appendix B: Example Workflows

### Example 1: Create Meeting Notes

```yaml
---
name: "Create Meeting Notes"
description: "Structures meeting notes using a standardized template with action items, decisions, and follow-ups"
tags: [meeting, notes, documentation]
version: 1.0

required_contexts:
  meeting_template:
    type: file
    path: "templates/meetings/standard-meeting-notes.md"
  raw_notes:
    type: placeholder
    prompt: "Paste your raw meeting notes or transcript here"

required_tools:
  - "none"

prompt_template: |
  **Template:**
  {{meeting_template}}

  **Raw Notes:**
  {{raw_notes}}

  **Task:**
  Structure the raw notes using the template format. Extract:
  - Attendees
  - Key discussion points
  - Decisions made
  - Action items (with owners)
  - Follow-up items

  Output the structured notes in markdown format.
---
```

### Example 2: Code Review Summary

```yaml
---
name: "Code Review Summary"
description: "Analyzes code changes and creates a structured review summary"
tags: [code-review, development, analysis]
version: 1.0

required_contexts:
  review_guidelines:
    type: file
    path: "knowledge/best-practices/code-review-checklist.md"
    optional: true
  code_diff:
    type: placeholder
    prompt: "Paste the code diff or file path to review"

required_tools:
  - "none"

prompt_template: |
  **Review Guidelines:**
  {{review_guidelines}}

  **Code to Review:**
  {{code_diff}}

  **Task:**
  Analyze the code and provide:
  1. Summary of changes
  2. Potential issues or bugs
  3. Performance considerations
  4. Security concerns
  5. Suggestions for improvement

  Use the review guidelines as a framework.
---
```

---

**End of Orchestration Engine Specification**

**Status:** Complete  
**Version:** 1.0.0  
**Ready for Implementation:** Yes

