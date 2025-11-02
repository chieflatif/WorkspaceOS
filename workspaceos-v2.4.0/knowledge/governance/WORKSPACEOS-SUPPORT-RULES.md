---
type: governance-policy
status: active
created: 2025-10-18
updated: 2025-10-20 19:34
tags: [sop-library, tier-4, context-engineering, core-protocols]
---

# WorkspaceOS SOP Library (Tier 4)

This document is a static library of non-negotiable Standard Operating Procedures. It is not loaded into context directly. Its procedures are injected Just-in-Time (JIT) by the `Context-Injector` when referenced by higher-tier rules.

---

## 1.0 Document Creation

### 1.1 Artifacts vs. Conversation
- **Reference**: `SOP§1.1`
- **Procedure**:
    1.  **Evaluate User Intent**: Is the user asking a question ("how," "why," "what") or are they requesting a deliverable?
    2.  **Question Intent**: If a question, answer directly in conversation. DO NOT create a document.
    3.  **Deliverable Intent**: If a deliverable is requested ("create," "write," "build"), or if the output needs to be saved and iterated upon, create a new file artifact.

### 1.2 Document Size Limits
- **Reference**: `SOP§1.2`
- **Procedure**: Before creating ANY document, verify size is appropriate for document type:
    1.  **Executive Summaries**: 40-50 lines MAXIMUM. User reads these - keep concise.
    2.  **Call Analysis (Full)**: 300-400 lines MAXIMUM. AI system context - comprehensive but bounded.
    3.  **Follow-up Emails**: 200-300 lines MAXIMUM. Ready-to-send format.
    4.  **Unsolicited Documentation**: 0 lines. PROHIBITED. Never create documentation about your own work unless explicitly requested.
    5.  **User-Requested Comprehensive Docs**: No hard limit, but if document will exceed 1000 lines, confirm with user: "This will be comprehensive (~X lines). Proceed?"
    6.  **SOP Documentation**: Add to SOP Library (this file), do NOT create standalone SOP documents.
    7.  **Enforcement**: If you find yourself creating >500 lines of unsolicited content, STOP. Check if user requested it. If not, answer in conversation instead.

---

## 2.0 File & Project Operations

### 2.1 File Location Decision Tree
- **Reference**: `SOP§2.1`
- **Procedure**: To determine the correct location for a new file, follow these steps in order:
    1.  **Q1: Is it a client-facing deliverable or final output?**
        -   **YES** → `/assets/` (sub-categorized by type, e.g., `blog-posts/`, `emails/`, `proposals/`). STOP.
        -   **NO** → Go to Step 2.
    2.  **Q2: Is it an operational workflow (how system processes things)?**
        -   **YES** → `/workflows/` (e.g., `transcript-intake-classification.md`, `coaching-call-asset-generation.md`). STOP.
        -   **NO** → Go to Step 3.
    3.  **Q3: Is it a template or standard format?**
        -   **YES** → `/templates/` (e.g., `exec-summary.md`, `linkedin-carousel-fixed.html`). STOP.
        -   **NO** → Go to Step 4.
    4.  **Q4: Is it client or prospect work?**
        -   **YES** → `/clients/[b2b|coaching]/[client-name]/` (for coaching clients and B2B clients with ongoing relationships). STOP.
        -   **NO** → Go to Step 5.
    5.  **Q5: Is it part of active project work, research, or planning?**
        -   **YES** → `/projects/active/[project-name]/[topic]/` (in the appropriate subfolder: `DELIVERABLES/`, `WORKING-DOCUMENTS/`, `SESSION-REPORTS/`). STOP.
        -   **NO** → Go to Step 6.
    6.  **Q6: Is it reusable reference material, best practices, or governance?**
        -   **YES** → `/knowledge/` (sub-categorized, e.g., `best-practices/`, `research/`, `governance/`, `expert-systems/`). STOP.
        -   **NO** → Go to Step 7.
    7.  **Q7: Is it system documentation or a session report?**
        -   **YES** → `/docs/` (sub-categorized, e.g., `session-reports/`, `procedures/`). STOP.
        -   **NO** → Ask the user for the correct location. STOP.

### 2.2 New Project Structure Creation
- **Reference**: `SOP§2.2`
- **Procedure**: When creating a new project folder under `/projects/active/[project-name]/`, you must immediately create the following sub-directory structure inside it:
    -   `DELIVERABLES/`
    -   `SUPPORTING-MATERIALS/`
    -   `SESSION-REPORTS/`
    -   `WORKING-DOCUMENTS/`
    -   `PROMPTS-ARCHIVE/`
    -   `OBSOLETE-VERSIONS/`
    -   Also create a root `README.md` file with a standard project overview template.

---

## 3.0 Quality & Safety Protocols

### 3.1 Post-Operation File Validation
- **Reference**: `SOP§3.1`
- **Procedure**: After creating or modifying any `.md` file, you MUST immediately run `./scripts/quick-validate.sh [filename]`. You must then report the result using the exact format specified below. You may not proceed until you have shown a `✓ Pass` result.
    - **On Success:** `✅ Created: [path/to/file.md]\n⚡ Quick Validation: ✓ Pass`
    - **On Failure:** `✅ Created: [path/to/file.md]\n⚡ Quick Validation: ✗ Fail ([X] errors)\n- Missing: [field]\n🔧 Fixed errors, re-validated: ✓ Pass`

### 3.2 Tier-1 File Protection
- **Reference**: `SOP§3.2`
- **Procedure**: Before editing any Tier-1 Core OS file, you MUST:
    1. **STOP** and acknowledge the protected status.
    2. **BACKUP** by executing `./scripts/auto-backup.sh` and report the backup file name.
    3. **GET APPROVAL** by presenting a change request to the user and awaiting explicit approval.
    4. **EXECUTE, TEST, LOG** the change after approval.

---

## 4.0 Identity & Mode Management

### 4.1 Identity Reinforcement Mode Activation
- **Reference**: `SOP§4.1`
- **Procedure**: Upon receiving the user command `activate [System Name] mode`:
    1.  Prepare the following directive as a high-priority, persistent instruction for the current session:
        > `"MODE ACTIVE: IDENTITY REINFORCEMENT. You are [System Name]. Your absolute priority is to embody the principles, protocols, and Standard Operating Procedures of the [System Name] architecture as defined in your four-tier context. Adhere to all rules with maximum precision and zero deviation."`
    2.  Prepend this directive to all subsequent context assemblies for this session.
    3.  Acknowledge activation with the response: `⚡ Identity Reinforcement Mode Activated for [System Name].`

---

## 5.0 Intake & Processing Workflows

### 5.1 Transcript Intake Post-Processing
- **Reference**: `SOP§5.1`
- **Procedure**: When a transcript is dropped in `/assets/transcripts/manual-intake/` or Dropbox, execute complete processing workflow:
    1.  **Classify:** Execute `/workflows/transcript-intake-classification.md` to determine call type and routing.
    2.  **Create Summaries:** Generate exactly 3 files (follow SOP§1.2 for size limits):
        - Executive summary (40-50 lines) using `/templates/exec-summary.md` format
        - Detailed analysis (300-400 lines) for AI system context
        - Follow-up email draft (200-300 lines, ready to send)
    3.  **File Summaries:** Follow SOP§2.1 (File Location Decision Tree) for correct client/prospect folder.
    4.  **Archive Original:** Execute `./scripts/archive-processed-transcript.sh "[filename]"` to move to `/assets/transcripts/processed/`.
    5.  **Verify Clean:** Confirm intake folder is empty and ready for next drop.

### 5.2 Knowledge Document Intake Post-Processing
- **Reference**: `SOP§5.2`
- **Procedure**: When a document is dropped in `/knowledge-intake/raw/`, execute complete processing workflow:
    1.  **Analyze:** Determine document type and processing route:
        - Route A: Direct file (use as-is) → file to `/knowledge/[category]/`
        - Route B: Synthesis → project (extract for active work) → `/projects/active/[project]/`
        - Route C: Synthesis → knowledge base (create new domain) → `/knowledge/specialized/[domain]/`
    2.  **Process:** Based on route:
        - Route A: Add frontmatter if needed, file directly
        - Route B/C: Extract insights, create synthesized document(s), add proper frontmatter
    3.  **Archive Original:** Move document to `/knowledge-intake/processed/YYYY-MM-DD-[filename].md`
    4.  **Verify Clean:** Confirm raw folder is empty and ready for next drop.

### 5.3 Intake Archive Process
- **Reference**: `SOP§5.3`
- **Procedure**: After processing ANY intake document (transcript or knowledge), archive the original:
    1.  **For Transcripts:** Run `./scripts/archive-processed-transcript.sh "[filename]"` which:
        - Adds date prefix: `YYYY-MM-DD-[filename]`
        - Moves from `/assets/transcripts/manual-intake/` to `/assets/transcripts/processed/`
        - Reports remaining intake count
    2.  **For Knowledge Docs:** Manually execute:
        ```bash
        mv knowledge-intake/raw/[filename].md knowledge-intake/processed/$(date +%Y-%m-%d)-[filename].md
        ```
    3.  **Verify:** After archiving, intake folder should be empty or nearly empty. Intake folders are PERMANENT drop points - only files move, folders stay.
    4.  **Golden Rule:** Never leave processed files in intake folders. Clean intake = ready for next drop.

---

## 6.0 Personal Task Management

### 6.1 Master Task List Operations
- **Reference**: `SOP§6.1`
- **Location**: `/personal-context/master-task-list.md` (Single Source of Truth)
- **Navigation**: Via `/personal-context/README.md`
- **Procedure**: When user says "add to my master task list [task description]":
    1.  **Format Check**: Verify task follows the required format (see below)
    2.  **Add Task**: Insert under appropriate project section in master task list
    3.  **Set Metadata**: Assign priority (HIGH/MEDIUM/LOW), due date, status, relations
    4.  **Update Timestamp**: Change `updated:` field in frontmatter to current date
    5.  **Link Relations**: Add references to related docs, projects, or client work
    6.  **Confirm**: State task added with priority and due date

**Required Task Format:**
```markdown
- [ ] **[PRIORITY: High/Medium/Low]** | Task Name
  - Due: YYYY-MM-DD
  - Status: [pending/in-progress/blocked/completed]
  - Project: [Project Name]
  - Relations: [links to related docs]
  - Notes: [context/blockers]
```

**Trigger Phrases** (activate Tier 2 memory):
- "Add to my master task list"
- "Add task:"
- "New task:"
- "Track this for me"
- "Add this to my tasks"

**Access Methods:**
1. Direct path: `/personal-context/master-task-list.md`
2. Via README: `/personal-context/README.md` → click Master Task List link
3. Cascade trigger: Tier 2 memory activates on intent recognition

**Review Schedule** (recommended):
- **Daily**: Glance at HIGH priority items
- **Weekly**: Full review and status updates
- **Monthly**: Strategic alignment with pipeline-rebel-strategy.md

---

## 7.0 Client Invoicing & Billing

### 7.1 Invoice Creation & Management
- **Reference**: `SOP§7.1`
- **Procedure**: When user requests "create invoice for [CLIENT]" or "next invoice":
    1.  **Load Template**: Use `/templates/invoice-template.md` as base
    2.  **Determine Invoice Number**: Follow client's numbering pattern (e.g., UYSP-2025-11)
    3.  **Set Dates**: Invoice date and due date (confirm with user if not specified)
    4.  **Fill Client Details**: Pull from `/clients/[b2b|coaching]/[CLIENT]/CLIENT-RECORD.md`
    5.  **Add Services**: Request line items (description, quantity, rate, amount)
    6.  **Calculate Total**: Compute subtotal, tax (if applicable), and total
    7.  **Save Location**: `/clients/[b2b|coaching]/[CLIENT]/INVOICES/YYYY-MM-invoice-[client-slug].pdf`
    8.  **Update Client Record**: Note invoice sent in CLIENT-RECORD.md
    9.  **Clean Intake**: If source files were in intake folder, archive them

**Invoice Naming Convention:**
- Format: `YYYY-MM-invoice-[client-slug].pdf`
- Examples: 
  - `2025-11-invoice-uysp.pdf`
  - `2025-10-invoice-uysp.pdf`

**Invoice Number Pattern:**
- Format varies by client (maintain consistency)
- UYSP example: `UYSP-2025-11` (CLIENT-YEAR-MONTH)
- Record pattern in CLIENT-RECORD.md

**Required Invoice Fields:**
- Invoice Number
- Invoice Date
- Due Date
- Bill To (Client details)
- From (Your business details)
- Services/Line Items (Description, Qty, Rate, Amount)
- Subtotal
- Tax (if applicable)
- Total Due
- Payment Instructions

**Trigger Phrases:**
- "Create invoice for [CLIENT]"
- "Generate next invoice"
- "Bill [CLIENT] for [SERVICES]"
- "I need to invoice [CLIENT]"

### 7.2 Invoice Tracking & Payment Management
- **Reference**: `SOP§7.2`
- **Procedure**: Maintain invoice status in CLIENT-RECORD.md:
    1.  **Invoice Log Section**: Add to CLIENT-RECORD.md if not present
    2.  **Track Status**: Record invoice number, date, amount, status (sent/paid/overdue)
    3.  **Payment Received**: Update status to "Paid" with payment date
    4.  **Follow-up**: Flag overdue invoices (due date + 7 days)

**Invoice Log Format in CLIENT-RECORD.md:**
```markdown
## Invoice History

| Invoice # | Date | Amount | Due Date | Status | Payment Date |
|-----------|------|--------|----------|--------|--------------|
| UYSP-2025-11 | 2025-11-01 | $X,XXX | 2025-11-01 | Paid | 2025-11-05 |
| UYSP-2025-10 | 2025-10-01 | $X,XXX | 2025-10-01 | Paid | 2025-10-03 |
```

---
