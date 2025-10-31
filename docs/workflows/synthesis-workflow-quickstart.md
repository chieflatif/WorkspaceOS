---
type: documentation
status: active
created: 2025-10-20
updated: 2025-10-20 19:34
tags: [synthesis, workflow, quick-start]
relations: [./README.md]
---

# Synthesis Generation - Quick Start Workflow

## The Complete Workflow (5 Minutes)

### Step 1: Drop Research Documents

```bash
# Drop expert knowledge in intake
cp ~/Downloads/linkedin-research/*.md knowledge-intake/raw/
```

### Step 2: Run Ingestion (Auto-Filing)

```bash
./scripts/ingest-knowledge.sh
```

**Result:** Documents automatically classified and filed to correct pillar.

### Step 3: Check What Needs Synthesis

```bash
./scripts/check-synthesis-health.sh
```

**Output:**
```
LinkedIn synthesis: 3 new docs since last update
[ACTION] Regeneration recommended
```

### Step 4: Generate Synthesis Prompt

```bash
./scripts/smart-synthesis-generator.py content-strategy
```

**Result:** Script creates comprehensive prompt file with:
- All research documents (full content)
- Your brand voice guidelines
- Structure requirements
- Citation rules
- Quality guardrails

**Saved to:** `synthesis-prompt-content-strategy.md`

### Step 5: Send to Cursor AI

**Manual Steps:**

1. **Open prompt file:**
   ```bash
   open synthesis-prompt-content-strategy.md
   ```

2. **Copy ENTIRE content** (Cmd+A, Cmd+C)

3. **Open Cursor Composer** (Cmd+I or Cmd+L)

4. **Paste prompt** (Cmd+V)

5. **Choose model:**
   - **Claude Opus** (best quality, voice preservation)
   - **Claude Sonnet** (good quality, faster)

6. **Send** (Enter)

7. **Wait for AI** to read all research and generate synthesis

### Step 6: Save AI Response

1. **Copy AI response** (entire synthesis)

2. **Run save script:**
   ```bash
   ./scripts/save-synthesis-response.sh content-strategy
   ```

3. **Paste AI response when prompted** (Cmd+V, then Ctrl+D)

**Result:** Synthesis saved as draft: `_SYNTHESIS.DRAFT.md`

### Step 7: Review and Approve

```bash
./scripts/approve-synthesis.sh content-strategy
```

**Shows git-style diff** of what changed.

**You decide:**
- Type `yes` to approve → Draft becomes authoritative
- Type `no` to reject → Keep current version

**If approved:** New synthesis is live ✅

**If you want to give feedback:**
1. Reject the draft
2. Tell AI what to improve
3. Regenerate (repeat Step 4-7)

---

## Quick Reference

### Full Command Sequence

```bash
# 1. Ingest
cp ~/research/*.md knowledge-intake/raw/
./scripts/ingest-knowledge.sh

# 2. Check health
./scripts/check-synthesis-health.sh

# 3. Generate prompt
./scripts/smart-synthesis-generator.py [pillar-name]

# 4. Open prompt, paste to Cursor AI, copy response

# 5. Save response
./scripts/save-synthesis-response.sh [pillar-name]
# (paste AI response, Ctrl+D)

# 6. Approve or reject
./scripts/approve-synthesis.sh [pillar-name]
```

---

## Available Pillars

Generate synthesis for any of these:

1. `personal-story`
2. `sales-gtm-technology`
3. `ai-literacy-governance`
4. `ai-workflows-agents`
5. `sales-matrix`
6. `content-strategy`

**Sub-pillars also work:**
- `content-strategy/social-media/linkedin`
- `ai-literacy-governance/prompt-engineering`
- `sales-matrix/pipeline-stages/1-prospecting`

---

## Iteration & Feedback

### If Synthesis Quality Isn't Good

**Don't approve it.** Give feedback instead:

```bash
# 1. Reject
./scripts/reject-synthesis.sh content-strategy

# 2. Tell AI what to fix
"The synthesis is too generic. Make it more direct and opinionated.
Add specific examples from the research.
The section on carousels needs more tactical detail."

# 3. Regenerate
./scripts/smart-synthesis-generator.py content-strategy

# 4. Paste same prompt + feedback to Cursor AI

# 5. Review new response
./scripts/save-synthesis-response.sh content-strategy
./scripts/approve-synthesis.sh content-strategy
```

**Keep iterating until synthesis is authoritative.**

---

## Rollback (If Needed)

If you approve something and then realize it's not good:

```bash
./scripts/rollback-synthesis.sh content-strategy
```

**Shows available backups**, you pick which to restore.

---

## Quality Checklist

Before approving synthesis, check:

- [ ] Written in YOUR voice (not generic)
- [ ] Every claim has citation [[N]]
- [ ] 1,500-3,000 words
- [ ] Sections match existing structure
- [ ] Specific and actionable (not fluffy)
- [ ] Examples and data included

**If all ✓:** Approve it.  
**If any ✗:** Reject and give feedback.

---

## Tips for Best Results

### 1. Use Claude Opus for First Draft

Opus has best:
- Voice preservation
- Context handling (100+ pages)
- Nuance and quality

### 2. Be Specific in Feedback

**Bad feedback:** "Make it better"  
**Good feedback:** "Section 2 is too generic. Add the specific stats from Document 3 and make the tone more direct."

### 3. Iterate Don't Settle

First draft might be 70% there.  
Give feedback, regenerate.  
Second draft usually 90%+.

### 4. Build Incrementally

Don't wait until you have 100 docs.  
Generate synthesis with 5-10 docs.  
Regenerate as you add more.

---

## Common Issues

### Issue: Prompt too long for Cursor

**Solution:** Generate prompt for sub-pillar instead of entire pillar.

```bash
# Instead of entire content-strategy:
./scripts/smart-synthesis-generator.py content-strategy/social-media/linkedin
```

### Issue: AI response doesn't have citations

**Solution:** Regenerate with emphasis:

"CRITICAL: Every factual claim MUST have inline citation [[N]]. 
Add citations to every paragraph."

### Issue: Voice is too generic

**Solution:** 
1. Check brand voice synthesis exists and is comprehensive
2. Regenerate with: "Write in more direct, opinionated tone. Less Wikipedia, more authoritative expert."

---

## Example Session

```bash
# You have 5 LinkedIn docs in knowledge-intake/raw/

$ ./scripts/ingest-knowledge.sh
[SUCCESS] Filed 5 documents

$ ./scripts/check-synthesis-health.sh
[!] LinkedIn synthesis: 5 new docs, regeneration recommended

$ ./scripts/smart-synthesis-generator.py content-strategy
[SUCCESS] Prompt saved: synthesis-prompt-content-strategy.md

# You: Open file, copy, paste to Cursor Opus, send
# AI: Generates 2,400-word synthesis with 45 citations
# You: Copy response

$ ./scripts/save-synthesis-response.sh content-strategy
[Paste response, Ctrl+D]
[SUCCESS] Synthesis saved to draft

$ ./scripts/approve-synthesis.sh content-strategy
[Shows diff]
Approve? yes
[SUCCESS] Synthesis is now authoritative
```

**Done. LinkedIn expertise synthesized and ready to use.**

---

## Next Steps

1. **Add brand voice** to `/personal-context/communication/`
2. **Drop first batch** of research (5-10 docs)
3. **Run this workflow** end-to-end
4. **Validate quality** of synthesis
5. **Iterate until perfect**

Then scale to all 6 pillars.

---

**Total Time Per Synthesis:** ~5 minutes  
**Manual Steps:** Copy/paste (3 times)  
**AI Does:** Reads 30+ docs, synthesizes, cites  
**You Do:** Editorial review and approval

---

**This is the system. Ready to use NOW.**

