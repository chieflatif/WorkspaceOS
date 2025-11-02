---
type: governance
status: active
created: 2025-10-21
updated: 2025-10-21
tags: [file-organization, filing-rules, governance]
---

# File Organization Rules - CRITICAL DISTINCTIONS

## THE PROBLEM: Coaching Clients vs. Prospects vs. Projects

**This was being filed incorrectly.** Need absolute clarity:

### DEFINITION 1: COACHING CLIENT
**What:** A person/team I have a signed engagement with for a defined program (weeks/months/ongoing)
**Status:** ACTIVE RELATIONSHIP (program in progress)
**Example:** André Gouyet - 12-week sales AI acceleration program

**Where to file:**
```
/clients/coaching/[client-name]/
├── CLIENT-RECORD.md (program details, goals, timeline)
├── DELIVERABLES/ (training materials, tools built)
├── SESSION-REPORTS/ (post-call summaries)
├── WORKING-DOCUMENTS/ (dev notes, iterations)
└── CALL-TRANSCRIPTS/ (session recordings)
```

**Why /clients/coaching/**
- Active client relationships (ongoing work)
- Easy to distinguish from prospects
- Centralized client management with B2B clients

---

### DEFINITION 2: B2B CLIENT
**What:** A business I have a signed contract with for services/project work
**Status:** ACTIVE ENGAGEMENT (project execution)
**Example:** UYSP - WhatsApp campaign, Kajabi integration, AI messaging system

**Where to file:**
```
/clients/b2b/[client-name]/
├── CLIENT-RECORD.md (contract details, project scope)
├── DELIVERABLES/ (project outputs, tools built)
├── SESSION-REPORTS/ (call summaries, progress updates)
├── CONTRACTS/ (signed agreements, SOW)
├── CALL-TRANSCRIPTS/ (project calls)
└── INVOICING/ (payment tracking)
```

**Why /clients/b2b/**
- Active client relationships (ongoing projects)
- Easy to distinguish from coaching clients
- Centralized with all client work

---

### DEFINITION 3: PROSPECT (B2B Sales Opportunity)
**What:** A company/person I've had discovery calls with but NO CONTRACT yet
**Status:** PRE-SALE (trying to win the deal)
**Example:** Brooke Beaver - Insurance Sales Team (analyzing opportunity, building bots)

**Where to file:**
```
/clients/b2b/prospects/[prospect-name]/
OR /clients/coaching/prospects/[prospect-name]/
├── PROSPECT-ANALYSIS.md (MEDDPICC, opportunity sizing)
├── CALL-TRANSCRIPTS/ (discovery calls, analysis input)
├── DELIVERABLES/ (client-facing proposals, pricing)
└── INTERNAL-STRATEGY/ (deal strategy, risks)
```

**Why /clients/[b2b|coaching]/prospects/**
- Keeps prospects with their eventual client folder
- Easy promotion to client when contract signed (move out of prospects/)
- Clear separation from active clients

---

### DEFINITION 4: ACTIVE PROJECT (Non-Client Work)
**What:** Internal projects, system enhancements, research initiatives
**Status:** ACTIVE DEVELOPMENT (not client work)
**Example:** workspaceos-2-upgrade, transcript-intake-consolidation, ai-literacy-research

**Where to file:**
```
/projects/active/[project-name]/
├── README.md (project overview)
├── DELIVERABLES/ (final outputs)
├── SESSION-REPORTS/ (project-specific session summaries)
├── SUPPORTING-MATERIALS/ (technical specs, research)
├── WORKING-DOCUMENTS/ (drafts, iterations)
└── ARCHIVE/ (superseded versions)
```

**Why /projects/active/**
- Internal projects and system work
- Not client-specific
- Research and development initiatives
- System enhancements

---

## THE FILING RULE (ABSOLUTE)

**BEFORE creating ANY folder with:**
- Client name
- Prospect name
- Company name

**ASK THESE QUESTIONS IN ORDER:**

1. **Is this a coaching client (signed engagement)?**
   - YES → File in `/clients/coaching/[client-name]/`
   - NO → Go to Q2

2. **Is this a B2B client (signed contract)?**
   - YES → File in `/clients/b2b/[client-name]/`
   - NO → Go to Q3

3. **Is this a prospect (no contract yet)?**
   - YES → File in `/clients/[b2b|coaching]/prospects/[name]/`
   - NO → Go to Q4

4. **Is this research/reference material (not person-specific)?**
   - YES → File in `/knowledge/[domain]/`
   - NO → This is an error - don't file it

---

## QUICK REFERENCE TABLE

| Relationship | Contract? | Status | Location | Example |
|--------------|-----------|--------|----------|---------|
| Coaching Client | ✅ YES | Active program | `/clients/coaching/[client-name]/` | André Gouyet |
| B2B Client | ✅ YES | Active engagement | `/clients/b2b/[client-name]/` | UYSP |
| Prospect (B2B) | ❌ NO | Pre-sale | `/clients/b2b/prospects/[name]/` | Brooke Beaver |
| Prospect (Coaching) | ❌ NO | Pre-sale | `/clients/coaching/prospects/[name]/` | New inquiry |
| Internal Project | N/A | Development | `/projects/active/[project-name]/` | workspaceos-2-upgrade |
| Research/Reference | N/A | Knowledge | `/knowledge/[domain]/` | Sales frameworks, best practices |
| Completed/Lost | N/A | Historical | `/projects/archive/` | Archived deals, past clients |

---

## VALIDATION CHECKLIST

**Before I file ANYTHING with a person/company name, verify:**

- [ ] Is this a coaching client? → Go to `/clients/coaching/[client-name]/`
- [ ] Is this a B2B client? → Go to `/clients/b2b/[client-name]/`
- [ ] Is this a prospect? → Go to `/clients/[b2b|coaching]/prospects/[name]/`
- [ ] Is this generic knowledge, not person-specific? → Go to `/knowledge/[domain]/`

**If none of these apply, DON'T FILE IT.**

---

## EXAMPLES OF CORRECT FILING

### ✅ CORRECT: André Gouyet
```
/clients/coaching/andre-gouyet/
├── CLIENT-RECORD.md
├── DELIVERABLES/
├── SESSION-REPORTS/
└── CALL-TRANSCRIPTS/

Reasoning: Signed coaching contract, active program
```

### ✅ CORRECT: Brooke Beaver (Pre-Contract)
```
/clients/b2b/prospects/brooke-beaver/
├── PROSPECT-ANALYSIS.md
├── CALL-TRANSCRIPTS/
├── DELIVERABLES/
└── INTERNAL-STRATEGY/

Reasoning: No contract yet, actively pursuing as B2B prospect
```

### ✅ CORRECT: Brooke Beaver (Post-Contract)
```
/clients/b2b/brooke-beaver/
├── CLIENT-RECORD.md (contract details)
├── DELIVERABLES/ (recruiting bot, training bot, lead system)
├── SESSION-REPORTS/ (progress updates)
├── CONTRACTS/ (signed SOW)
├── CALL-TRANSCRIPTS/ (project calls)
└── INVOICING/

Reasoning: Contract signed, now an active B2B client
```

### ❌ WRONG: Filing Client in /knowledge/
```
/knowledge/specialized/coaching-clients/andre-gouyet/

This is WRONG because:
- Clients are active relationships, not reference material
- Client work is operational, not methodological knowledge
- Should be /clients/coaching/ not /knowledge/
```

---

## ENFORCEMENT

**Any file or folder with a person/company name that doesn't follow this rule is MISFILED.**

When I'm about to file something, I MUST:
1. Check the filing rule above
2. Ask the three questions
3. Use the correct location
4. If uncertain, ASK before filing

**No exceptions. No assumptions. No "this seems right."**

---

**Last Updated:** October 21, 2025
**Critical for:** Preventing misfiled prospects/clients/projects



