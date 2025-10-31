---
type: document
status: active
created: 2025-10-19
updated: 2025-10-20 19:34
tags: [template, copy-paste, prompts, future-reference]
---

# Copy-Paste Prompt Template

**Purpose:** Create prompts that users can easily copy with one click and paste into other conversations.

**Best Practice:** Always format prompts in this way when handing them off for use elsewhere.

---

## Template Structure

```markdown
---
type: prompt
status: active
created: YYYY-MM-DD
tags: [relevant, tags]
---

# [Prompt Name] - Copy & Paste Ready

## ⬇️ CLICK COPY BUTTON ON THE BOX BELOW ⬇️

[YOUR PROMPT TEXT GOES HERE - MAKE IT COMPLETE AND SELF-CONTAINED]

---

## Usage Instructions

**Click the copy button** (appears on hover over the box above) to copy the entire prompt 
to your clipboard, then paste into [where it should be used].

[Additional context if needed]
```

---

## Key Rules for Copy-Paste Prompts

### ✅ DO:

1. **Put prompt in a code block** (triple backticks)
   - Makes copy button appear automatically
   - Clean, easy to extract
   - Can't accidentally split across lines

2. **Make it self-contained**
   - Include all context needed
   - Don't require the user to add anything
   - Reference external docs but don't depend on them

3. **Use clear headers**
   - "⬇️ CLICK COPY BUTTON ON THE BOX BELOW ⬇️"
   - Immediately tells user what to do

4. **Test for completeness**
   - Can the prompt be pasted as-is?
   - Will the recipient understand what to do?
   - Are all references valid/accessible?

5. **Add usage instructions**
   - Where should it be pasted?
   - What should happen next?
   - Any prerequisites?

### ❌ DON'T:

1. ❌ Split prompt across multiple boxes
2. ❌ Make user manually fix line breaks or formatting
3. ❌ Require the user to edit/customize before using
4. ❌ Hide the prompt in paragraph text
5. ❌ Mix the copy-paste box with other content
6. ❌ Use fancy formatting that doesn't survive copy-paste (emojis, special chars)

---

## Example: Good Copy-Paste Prompt

File: `docs/VIBEOS-COPY-PASTE-PROMPT.md`

Structure:
- ✓ Single code block (easy to copy)
- ✓ Complete and self-contained
- ✓ Clear instruction ("CLICK COPY BUTTON")
- ✓ Usage instructions below
- ✓ No nested complexity

---

## Example: Bad Copy-Paste Prompt

```
Here's your prompt:

**Do this:** 
Here's what you should do...

**Then that:**
Then do that...

[More explanatory text mixed with the prompt]
```

Problems:
- ✗ No single copy-able block
- ✗ User has to manually select text
- ✗ Easy to miss parts or get formatting wrong
- ✗ Not self-contained

---

## When to Use This Template

**Create copy-paste prompts when:**
- ✓ Handing off work to another AI agent
- ✓ Creating instructions for reuse
- ✓ Building prompts others will copy to new conversations
- ✓ Creating templates for common tasks
- ✓ Documenting procedures that need to be repeated

**Don't use when:**
- ✗ Creating documentation (just explain normally)
- ✗ Writing guides or tutorials
- ✗ Creating reference material
- ✗ Documentation that will be read in context

---

## Creating Your Copy-Paste Prompt

### Step 1: Write your content
- Be complete and clear
- Assume the recipient has no context from this conversation
- Include all necessary references and paths

### Step 2: Choose file location
- Use pattern: `[TOPIC]-COPY-PASTE-PROMPT.md`
- Example: `VIBEOS-COPY-PASTE-PROMPT.md`
- Store in `/docs/` for easy access

### Step 3: Format the file
```markdown
---
type: prompt
status: active
created: YYYY-MM-DD
tags: [relevant, tags]
---

# [Name] - Copy & Paste Ready

## ⬇️ CLICK COPY BUTTON ON THE BOX BELOW ⬇️

```
[YOUR COMPLETE PROMPT HERE]
```

---

## Usage Instructions

[Where this should be pasted and what happens next]
```

### Step 4: Test it
- Can you copy the box with one click? ✓
- Is everything self-contained? ✓
- Does the recipient understand what to do? ✓
- Are all file paths valid? ✓

### Step 5: Share the file location
- Point users to: `/docs/[TOPIC]-COPY-PASTE-PROMPT.md`
- Not to the prompt itself - let them open the file

---

## Accessibility Tips

### File Naming
- Use clear, descriptive names
- Pattern: `[TOPIC]-COPY-PASTE-PROMPT.md`
- Examples:
  - `VIBEOS-COPY-PASTE-PROMPT.md`
  - `PROJECT-X-ANALYSIS-COPY-PASTE-PROMPT.md`
  - `CONTENT-STRATEGY-COPY-PASTE-PROMPT.md`

### Header Text
- Always use: `## ⬇️ CLICK COPY BUTTON ON THE BOX BELOW ⬇️`
- Clear instruction (or equivalent)
- Tells user exactly what to do

### Usage Section
```markdown
## Usage Instructions

**Click the copy button** (appears on hover) to copy the prompt to your clipboard.

**Where to use it:** Paste into a [conversation with AI agent / email / task description]

**What happens next:** [Describe the expected result or next steps]

**Time estimate:** [If applicable, how long this takes]
```

---

## Future Improvements

For even better usability in the future, consider:

1. **Index File**
   - Create `/docs/COPY-PASTE-PROMPTS-INDEX.md`
   - Lists all available copy-paste prompts with descriptions
   - One place to find all reusable prompts

2. **Standardized Tags**
   - Always tag with `copy-paste` 
   - Add topic tags
   - Makes searching easier

3. **Version Tracking**
   - Include version number if prompt changes
   - Note when updated and what changed
   - Helps track which version is current

---

## Examples in This Workspace

**Current copy-paste prompts:**
- `/docs/VIBEOS-COPY-PASTE-PROMPT.md` - VibeOS analysis prompt

**Add more using this template when needed**

---

## Quick Checklist

When creating a copy-paste prompt, verify:

- [ ] Content is in a code block (```...```)
- [ ] Content is complete and self-contained
- [ ] Header clearly indicates "CLICK COPY"
- [ ] File named `[TOPIC]-COPY-PASTE-PROMPT.md`
- [ ] File has proper frontmatter with tags
- [ ] Usage instructions are clear
- [ ] All file paths are correct/accessible
- [ ] Test: Can you copy it with one click?
- [ ] Test: Does it work when pasted elsewhere?

---

**When in doubt, use this template. It ensures consistency and makes things easy for users.**
