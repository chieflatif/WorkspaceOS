---
type: index
status: active
created: 2025-10-26 21:00
updated: 2025-10-26 21:00
tags: [pickaxe, platform-knowledge, index]
relations:
  - ./platform-strategic-analysis.md
  - ./capabilities-deep-dive.md
  - ./research-findings.md
  - ../custom-gpts/README.md
  - ../../../projects/active/custom-gpts-architecture/README.md
summary: "Index for Pickaxe platform knowledge - strategic analysis, capabilities, research findings, and technical documentation"
---

# Pickaxe Platform Knowledge Base

**Purpose:** Complete reference library for Pickaxe platform capabilities, integration patterns, and strategic implementation.

**Use Case:** Reference these documents when building custom GPTs with Pickaxe or designing multi-tenant OAuth architectures.

---

## Contents

### 1. Platform Strategic Analysis
**File:** `platform-strategic-analysis.md` (21K, 681 lines)

**What it covers:**
- Complete platform overview and capabilities
- Multi-tenancy architecture analysis
- Monetization and pricing models
- Studio system and deployment options
- Critical questions and testing requirements
- Integration with n8n workflows

**When to use:** Planning new Pickaxe projects, understanding platform capabilities, designing architecture

---

### 2. Capabilities Deep Dive
**File:** `capabilities-deep-dive.md` (14K, 124 lines)

**What it covers:**
- Technical analysis of multi-tenancy features
- User Memory feature (Pro accounts)
- Knowledge Base architecture and limitations
- n8n integration patterns
- Webhook action configuration
- Monetization implementation

**When to use:** Technical implementation details, troubleshooting multi-tenant issues, webhook setup

---

### 3. Research Findings
**File:** `research-findings.md` (16K, 403 lines)

**What it covers:**
- Answers to specific research questions
- User-specific data storage capabilities
- Knowledge base scope and sharing
- Webhook authentication patterns
- Community forum insights

**When to use:** Quick reference for specific questions, validation of assumptions

---

## Related Resources

### Active Projects
- `/projects/active/custom-gpts-architecture/` - Multi-tenant OAuth implementation
- `/projects/active/gpt-foundation-build-8week/` - 8-week GPT build sprint

### Related Knowledge
- `/knowledge/specialized/custom-gpts/` - Complete GPT catalog for all sales stages
- `/personal-context/business/pipeline-rebel-strategy.md` - Business model context

---

## Quick Reference

**Key Insights:**
- ✅ User Memory feature enables user-specific data (Pro plan only)
- ✅ Knowledge Base is Studio-level (not per-user)
- ✅ Webhooks can pass user context to n8n
- ✅ Built-in monetization via Stripe
- ⚠️ Embedded Pickaxes don't persist sessions (iframe limitation)

**Critical Questions Still Open:**
- How exactly does Pickaxe pass user_id to webhook actions?
- What's the recommended multi-tenant pattern?
- Can user context be passed automatically or needs Memory?

---

**Created:** 2025-10-26  
**Last Updated:** 2025-10-26  
**Maintained By:** WorkspaceOS

