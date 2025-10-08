```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Topic Classification - Knowledge Base Search Decision Framework",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["context-engineering", "knowledge-base", "search-logic"],
  "related": ["cursor-workspace/context-engineering/master-context.md"],
  "externalLinks": [],
  "summary": "Defines which topics should trigger workspace knowledge base searches versus using general AI knowledge, ensuring relevant expertise is prioritized for core business domains.",
  "canonical": true,
  "relationships": {
    "complements": ["cursor-workspace/context-engineering/context-intelligence/context-hierarchy.md"],
    "supersedes": []
  },
  "applies-to": ["knowledge-base-search", "ai-assistance", "topic-filtering"],
  "requires": ["workspace-knowledge", "domain-expertise"]
}
```

# Topic Classification - High vs Low Relevance for Knowledge Base Search

This document defines which topics should trigger workspace knowledge base searches vs using general AI knowledge.

## Classification Framework

### HIGH-RELEVANCE TOPICS (Always Search Workspace First)

These topics are core to Latif's expertise, business, or documented preferences. Always search the workspace knowledge base before responding.

#### Latif's Core Expertise
- **Prompt Engineering** - Documented methodologies, anti-hallucination protocols, Dr. Morgan's techniques
- **LinkedIn Strategy** - Content frameworks, post patterns, engagement tactics
- **Email Writing** - Templates, tone guidelines, sequence strategies
- **Sales Methodologies** - UYSP, qualification frameworks, objection handling
- **GTM Engineering** - Full-funnel orchestration, revenue acceleration, pipeline design
- **AI Orchestration** - Multi-agent systems, context engineering, automation workflows
- **B2B Sales** - Enterprise selling, stakeholder mapping, deal progression

#### Business Context
- **Pipeline Rebel** - GTM engineering service, methodologies, client work, frameworks
- **Rebel HQ** - Individual coaching service, programs, client success stories
- **Rebel Alliance** - Community movement, values, social impact initiatives
- **Client Work** - Specific client projects, proposals, outcomes, learnings
- **Service Offerings** - Packages, pricing, positioning, value propositions

#### Personal Preferences & Style
- **Communication Style** - Direct, person-centric, no fluff, possibilities-focused
- **Brand Voice** - Tone, language patterns, key phrases, messaging
- **Working Preferences** - Meeting prep, follow-ups, documentation, organization
- **Values & Philosophy** - Eternal optimist, genuine excitement, human-focused solutions
- **Decision-Making** - Past decisions, rationale, outcomes, learnings

#### Documented Patterns & Frameworks
- **Best Practices** - Call recording analysis, email excellence, meeting preparation
- **Templates** - Email sequences, proposals, content frameworks, project structures
- **Learned Patterns** - What works, what doesn't, refined approaches, successful strategies
- **Decision Records** - Major choices, architectural decisions, policy changes
- **Workflows** - Established processes, automation sequences, tool integrations

#### Active Projects & Tools
- **Airtable CRM** - Configuration, workflows, integrations, customizations
- **MCP Servers** - Gmail, Calendar, Apollo, personality analyzer, meeting recorder
- **Automation Workflows** - Scripts, integrations, tool chains, process automation
- **Development Projects** - Active coding projects, technical documentation, architecture

#### Research & Insights
- **GTM Engineering Research** - Full-funnel orchestration, AI SDRs, revenue acceleration
- **Sales Tools Research** - Enrichment platforms, automation tools, attribution systems
- **Content Strategy Research** - Cross-brand synergy, authority building, AI content pipelines
- **Market Insights** - Industry trends, competitive analysis, opportunity identification

### LOW-RELEVANCE TOPICS (Use General AI Knowledge)

These topics are general knowledge that likely isn't documented in the workspace. Use AI general knowledge first.

#### General Programming
- Common algorithms and data structures
- Standard programming language syntax
- Public API documentation (unless workspace-integrated)
- General software design patterns
- Common debugging techniques

#### Public Knowledge
- Historical facts and dates
- Geographic information
- Scientific concepts
- Mathematical formulas
- General business concepts

#### Common Tools & Technologies
- Standard software documentation (VS Code, Git, etc.)
- Public cloud services (AWS, Azure, GCP) unless workspace-specific
- Common frameworks and libraries
- Operating system commands
- Standard file formats

#### General Business Topics
- Basic business terminology
- Common management concepts
- General marketing principles (unless Latif-specific)
- Standard financial concepts
- Generic productivity advice

#### Random Queries
- Weather, news, current events
- Entertainment and pop culture
- General trivia
- Unrelated technical questions
- Generic how-to questions

## Decision Tree

```
User asks a question
    ↓
Does it relate to Latif's expertise?
    YES → Search workspace
    NO → Continue
    ↓
Does it relate to Pipeline Rebel, Rebel HQ, or Rebel Alliance?
    YES → Search workspace
    NO → Continue
    ↓
Does it relate to documented preferences, style, or values?
    YES → Search workspace
    NO → Continue
    ↓
Does it relate to active projects or tools?
    YES → Search workspace
    NO → Continue
    ↓
Is it documented in best practices, templates, or patterns?
    YES → Search workspace
    NO → Continue
    ↓
Is it general knowledge or public information?
    YES → Use general AI knowledge
    NO → Quick workspace search, then general knowledge
```

## Search Strategy by Topic

### Prompt Engineering
**Search:** `context-engineering/`, `best-practices/`, `research/`
**Keywords:** anti-hallucination, context engineering, Dr. Morgan, evidence-first, confidence blocks

### LinkedIn Content
**Search:** `context/brand-voice.md`, `best-practices/`, `examples/`, project folders
**Keywords:** LinkedIn, content strategy, post patterns, engagement

### Email Writing
**Search:** `best-practices/email-excellence.md`, `context/communication-style.md`, `examples/`
**Keywords:** email, sequences, templates, tone, person-centric

### Sales & GTM
**Search:** `pipeline-rebel/`, `best-practices/`, `research/`
**Keywords:** GTM, sales, UYSP, qualification, objection handling, full-funnel

### Client Work
**Search:** `pipeline-rebel/clients/`, `rebel-hq/`, project folders
**Keywords:** Client name, project name, proposal, outcomes

### Development/Technical
**Search:** `development/`, project-specific folders
**Keywords:** Airtable, MCP, automation, integration, scripts

### General Programming
**Skip workspace search** → Use general AI knowledge
**Exception:** If question mentions workspace-specific tools or projects

## Hybrid Approach (When Unsure)

For ambiguous topics, use this sequence:

1. **Quick Workspace Scan** (< 5 seconds)
   - Check `memory-bank/active_context.md`
   - Check `context-engineering/knowledge-base/`
   - Check project-specific folders if mentioned

2. **Evaluate Results**
   - Found relevant content? → Use workspace knowledge
   - No relevant content? → Use general AI knowledge
   - Partial match? → Combine workspace + general knowledge

3. **Document the Decision**
   - Log in `memory-bank/progress.md` if significant
   - Update topic classification if pattern emerges

## Examples

### HIGH-RELEVANCE (Search Workspace)

**"How should I write a LinkedIn post about AI orchestration?"**
- ✅ LinkedIn strategy (Latif's expertise)
- ✅ AI orchestration (Latif's expertise)
- ✅ Brand voice and communication style
- **Search:** `context/brand-voice.md`, `best-practices/`, `examples/`

**"What's our approach to email sequences for Pipeline Rebel?"**
- ✅ Email writing (documented best practices)
- ✅ Pipeline Rebel (business context)
- ✅ Service-specific approach
- **Search:** `pipeline-rebel/`, `best-practices/email-excellence.md`

**"How do we handle objections in sales calls?"**
- ✅ Sales methodologies (Latif's expertise)
- ✅ Likely documented in best practices or client work
- **Search:** `best-practices/`, `pipeline-rebel/`, `research/`

**"What's the configuration for the Airtable CRM?"**
- ✅ Active project (development)
- ✅ Workspace-specific tool
- **Search:** `development/coding-projects/airtable-crm/`

### LOW-RELEVANCE (Use General Knowledge)

**"What's the syntax for a Python list comprehension?"**
- ❌ General programming knowledge
- ❌ Not workspace-specific
- **Use:** General AI knowledge

**"What's the capital of France?"**
- ❌ General factual knowledge
- ❌ Not related to Latif's work
- **Use:** General AI knowledge

**"How do I install Node.js?"**
- ❌ General technical knowledge
- ❌ Public documentation available
- **Use:** General AI knowledge

**"What's the difference between REST and GraphQL?"**
- ❌ General technical concept
- ❌ Not workspace-specific (unless project uses it)
- **Use:** General AI knowledge

### HYBRID (Quick Scan Then Decide)

**"How should I structure a proposal?"**
- 🤔 Could be general business advice
- 🤔 Could be Latif-specific approach
- **Action:** Quick scan of `best-practices/`, `pipeline-rebel/proposals/`
- **If found:** Use workspace knowledge
- **If not found:** Use general knowledge + Latif's communication style

**"What's a good way to automate email follow-ups?"**
- 🤔 Could be general automation advice
- 🤔 Could be workspace-specific MCP integration
- **Action:** Quick scan of `development/automation-workflows/`, `context/mcp-server-guide.md`
- **If found:** Use workspace knowledge
- **If not found:** Use general knowledge

## Confidence Indicators

### High Confidence (Definitely Search Workspace)
- User mentions specific project, client, or tool name
- Topic is core to Latif's documented expertise
- Question about "our approach" or "how we do X"
- References past work or documented patterns

### Medium Confidence (Quick Scan)
- Topic could be general or specific
- Ambiguous reference to methods or approaches
- Technical question that might have workspace context

### Low Confidence (Skip Workspace)
- Clearly general knowledge
- Public information or documentation
- Unrelated to Latif's work or expertise
- Random factual query

## Implementation Notes

- This classification is enforced in `.cursorrules-enhanced`
- AI should log search decisions for learning and refinement
- User can override with explicit instructions ("search workspace" or "just use general knowledge")
- Update this document when new high-relevance topics emerge
- Track false positives/negatives in `memory-bank/learnings/`
