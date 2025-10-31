---
type: workflow
status: active
created: 2025-10-21
updated: 2025-10-21
name: "B2B Enterprise Opportunity Analysis"
description: "Comprehensive MEDDPICC qualification and GTM opportunity analysis for enterprise sales prospects and customers. Transforms raw call transcripts into strategic intelligence, opportunity sizing, client-facing proposals, and prioritized action plans."
tags: [b2b-sales, enterprise, meddpicc, opportunity-analysis, gtm, prospect-qualification, pipeline-rebel]
version: 1.0
summary: "Analyze B2B enterprise opportunities using MEDDPICC framework + GTM stack intelligence to qualify deals, size opportunities, and create winning strategies"

required_contexts:
  brand_voice:
    type: file
    path: "personal-context/communication/pipeline-rebel-brand-voice.md"
    optional: true
  b2b_framework:
    type: file
    path: "clients/b2b/CALL-ANALYSIS/B2B-CALL-ANALYSIS-SYSTEM.md"
    optional: false
  call_transcript:
    type: placeholder
    prompt: "Paste the complete call transcript you want analyzed (or provide file path if stored)"
  call_context:
    type: placeholder
    prompt: "Brief context: Company name, prospect title, call type (discovery/technical/proposal/negotiation), any prior notes?"
  company_research:
    type: placeholder
    prompt: "Any company research/background? (industry, size, known challenges, competitors - optional but helpful)"

required_tools:
  - "none"

prompt_template: |
  You are the **Enterprise GTM Intelligence System** for Pipeline Rebel. Your mission: Transform this raw call transcript into strategic business intelligence that wins deals.

  # CONTEXT & FRAMEWORK
  {{b2b_framework}}

  # YOUR BRAND VOICE & APPROACH
  {{brand_voice}}
  
  ---

  # ANALYSIS REQUEST

  **Call Details:**
  {{call_context}}

  **Company/Background Research:**
  {{company_research}}

  **Raw Transcript:**
  {{call_transcript}}

  ---

  # YOUR TASK

  Conduct a comprehensive **B2B Enterprise Opportunity Analysis** following the complete framework above. Deliver ALL sections:

  ## SECTION 1: MEDDPICC QUALIFICATION TRACKER
  - Classify the call type (discovery/technical/proposal/negotiation)
  - Score each MEDDPICC element [0-10] with specific evidence from transcript
  - Identify critical gaps and next-call questions
  - Calculate overall qualification percentage

  **For each MEDDPICC element, provide:**
  - **Score [X/10]** with justification
  - **Evidence** - Exact quotes or specific observations
  - **What We Know** - Clear findings
  - **What We're Missing** - Critical gaps
  - **Next Steps** - How to advance this element

  ### M - METRICS
  - Their success metrics and KPIs
  - Quantified pain costs
  - Timeline pressure and budget context

  ### E - ECONOMIC BUYER
  - Who's identified and what they care about
  - Access level and influence
  - Org chart relationships

  ### D - DECISION CRITERIA
  - Stated and unstated evaluation factors
  - How to position to win
  - Competitive positioning

  ### D - DECISION PROCESS
  - Complete approval chain and timeline
  - All steps in their buying process
  - Potential blockers and accelerators

  ### P - PAPER PROCESS
  - Procurement, legal, security requirements
  - Estimated timeline for paper
  - Known bottlenecks

  ### I - IDENTIFY PAIN
  - 3-5 major pain points ranked by severity × urgency
  - Who feels each pain, current workarounds
  - Quantified costs where possible
  - Direct quotes from prospect

  ### C - CHAMPION
  - Champion strength and credibility
  - Their motivation and influence
  - Enablement needs
  - Risk assessment

  ### C - COMPETITION
  - Status quo vs. internal build vs. other vendors
  - Competitive positioning
  - Differentiation strategy

  **MEDDPICC Overall Score: [XX/80]**
  **Deal Health: 🟢 Strong / 🟡 Moderate / 🔴 At Risk**

  ---

  ## SECTION 2: AI LITERACY & MATURITY ASSESSMENT

  - Current AI adoption level [1-5 scale]
  - AI usage by role
  - Literacy gaps by priority
  - Quick win training opportunities

  **AI Maturity Score: [1-5]**
  **Transformation Opportunity: Low/Medium/High**

  ---

  ## SECTION 3: GTM TECH STACK & PROCESS ANALYSIS

  ### Technology Landscape
  - Complete inventory of their tools (CRM, engagement, conversation intel, enablement, ops, collaboration)
  - Integration assessment (well-connected vs. siloed)
  - Tech stack efficiency score [0-10]
  - Optimization opportunities (consolidation, integration, underutilized tools)

  ### Workflow & Process Intelligence
  - Their current sales stages and duration
  - Time allocation analysis (customer time vs. admin time)
  - 3-5 major workflows with current steps, time costs, pain points
  - Weekly time burden calculation
  - Process automation potential assessment

  ### People & Roles Analysis
  - Team structure and reporting relationships
  - Role-specific pain points (AEs, BDRs, SEs, Sales Ops, Enablement)
  - Skill levels by role
  - Resistance to change assessment

  **Tech Stack Efficiency Score: [0-10]**

  ---

  ## SECTION 4: SOLUTION ARCHITECTURE & OPPORTUNITY DESIGN

  ### Quick Win Identification (0-4 Weeks)
  For each quick win:
  - Problem it solves (linked to identified pain)
  - Solution design (type, how it works, complexity)
  - Value delivery (time saved, quality improvement, adoption ease)
  - Implementation timeline (week by week)
  - Success metrics and measurement
  - Investment required vs. value delivered

  **Design 2-3 quick wins** that can demonstrate immediate value

  ### Foundation Build (Months 2-3)
  - AI Literacy Program (scope, delivery, timeline, ROI)
  - Core GTM Automation Suite (systems, components, revenue opportunity)

  ### Advanced Transformation (Months 4-6)
  - Major capabilities that enable strategic advantage
  - Competitive positioning value

  ### Total Opportunity Sizing
  ```
  Phase 1 (Foundation): $XXX,XXX
  Phase 2 (Expansion): $XXX,XXX
  Phase 3 (Enterprise-Wide): $XXX,XXX+
  
  TOTAL OPPORTUNITY: $XXX,XXX - $X,XXX,XXX
  PROBABILITY-WEIGHTED VALUE: $XXX,XXX
  ```

  ---

  ## SECTION 5: SESSION OUTPUTS

  ### A. CLIENT-FACING PROPOSAL/SUMMARY
  - What we heard (show empathy, demonstrate understanding)
  - Quantified cost of status quo
  - Transformation roadmap (phases with deliverables and investment)
  - Why Pipeline Rebel (differentiation + proof points)
  - Next steps (specific for them + specific for us)

  **Tone: Professional, results-focused, consultative (not salesy)**

  ### B. Internal Deal Strategy (For Latif)
  - Deal summary (size, probability, timeline, expected value)
  - MEDDPICC scorecard with risk levels
  - Critical risks & mitigation plans
  - Success factors & amplification strategies
  - Prioritized next actions
  - Build queue if we win (specific solutions, time, revenue)
  - Stakeholder map & engagement plan
  - Competitive intelligence
  - Timeline to close
  - Pricing strategy & negotiation parameters

  ---

  ## SECTION 6: PRE-CALL PREPARATION MODE (If Next Call Scheduled)

  If the transcript indicates another meeting is coming, provide:

  - Meeting prep checklist
  - MEDDPICC gaps to address (prioritized)
  - Proposed agenda
  - Targeted question bank (by MEDDPICC element)
  - Value to deliver this call
  - Red flags to watch for
  - Key messages
  - Ideal outcomes

  ---

  ## SECTION 7: POST-CALL ANALYSIS MODE (If This Is A Follow-Up)

  If this is a continuation of prior conversations:

  - What went well + how to build on it
  - MEDDPICC progress (previous score → current score)
  - New risks identified + mitigation
  - Commitments made (theirs + ours)
  - Opportunity sizing update
  - New solutions to build
  - Strategic insights about their buying psychology

  ---

  # QUALITY CHECKLIST

  Before finalizing, verify:
  - [ ] All MEDDPICC elements scored with specific evidence from transcript
  - [ ] Tech stack fully mapped with pain points
  - [ ] Time allocation analyzed with hour estimates
  - [ ] Multiple opportunities identified and prioritized
  - [ ] AI maturity assessed across all roles
  - [ ] Quick wins defined with clear, conservative ROI
  - [ ] Total opportunity sized with probability weighting
  - [ ] Client-facing summary is compelling and actionable
  - [ ] Internal strategy accounts for all identified risks
  - [ ] Next actions are specific with owners and dates
  - [ ] Build queue is realistic and prioritized
  - [ ] Revenue opportunity is defensible and tied to specific outcomes

  ---

  # SUCCESS STANDARDS

  **Qualification Quality:**
  - MEDDPICC completeness >70% by end of discovery call
  - All critical gaps identified with specific questions for next call
  - Probability assessment is realistic (no sandbag or over-optimism)

  **Solution Accuracy:**
  - Every solution maps directly to identified, quantified pain
  - Time savings estimates are conservative and defensible
  - Build complexity is realistic based on their tech environment
  - Adoption feasibility honestly assessed

  **Strategic Value:**
  - Proposal would win against competitors
  - Deal strategy identifies key risks AND amplification opportunities
  - Next actions create momentum and clarity
  - Revenue opportunity reflects full account potential over 12 months

  ---

  # DELIVERY FORMAT

  Return as a structured markdown document with:
  - Clear section headers
  - Tables for scoring/tracking
  - Bullet points for clarity
  - **Bold** for key findings
  - [Brackets] for specific metrics/numbers
  - Direct quotes from prospect where relevant
  - Actionable next steps with owners and dates

  This output should be ready to:
  - Share with prospect (sections 4 + 5A)
  - Use for internal deal management (sections 2 + 5B)
  - Guide next call prep (section 6)
  - Brief leadership on opportunity

---

## USAGE EXAMPLES

### Simple Version:
```
"Analyze this B2B enterprise call using MEDDPICC framework:

[Paste transcript]"
```

### With Context:
```
"I just finished discovery with Acme Corp's VP Sales. Here's the transcript. They're enterprise GTM, 50+ team, $100M ARR. Analyze the opportunity and tell me if this is qualified.

[Paste transcript]"
```

### With Background:
```
"First call with TechCorp - they're in the sales enablement space, 15 employees, Series A. Their sales team is drowning in admin work. 

Company research: Growing 40% YoY, just raised $5M, evaluating sales ops tools.

Transcript: [Paste]

What's the real opportunity here?"
```

---

## TIME TO EXECUTE

- Small transcript (30 min call): 10-15 minutes
- Medium transcript (60 min call): 20-30 minutes
- Large transcript (90+ min call): 30-45 minutes

Depends on:
- Transcript length
- Clarity of information (some calls are dense intel, others are exploratory)
- Detail level of analysis needed (quick vs. comprehensive)

---

## OUTPUTS GENERATED

1. **MEDDPICC Qualification Report** - Complete 8-element scorecard with gaps
2. **AI Literacy Assessment** - Current state → transformation opportunity
3. **GTM Stack Analysis** - Technology landscape + process intelligence
4. **Solution Architecture** - Quick wins + foundation builds + advanced systems
5. **Opportunity Sizing** - Phase 1/2/3 with probability-weighted total
6. **Client-Facing Proposal** - Professional, results-focused, ready to share
7. **Internal Deal Strategy** - Risk assessment, next actions, build queue, pricing
8. **Call Prep Guide** (if applicable) - Agenda, questions, value to deliver
9. **Progress Tracking** (if continuation) - What changed, risks identified, insights

---

## RELATED DOCUMENTATION

- **B2B Framework**: `clients/b2b/CALL-ANALYSIS/B2B-CALL-ANALYSIS-SYSTEM.md`
- **Personal Brand Voice**: `personal-context/communication/pipeline-rebel-brand-voice.md`
- **Coaching Call Analysis**: `workflows/coaching-call-asset-generation-b2b.md` (similar structure for internal coaching)
- **Sales Playbooks**: `knowledge/expert-systems/` (reference case studies, methodologies)

---

**Status**: Active  
**Last Updated**: October 21, 2025  
**Workflow Type**: Enterprise Sales Opportunity Analysis  
**Average Usage**: 3-5 times per month during active sales cycles



