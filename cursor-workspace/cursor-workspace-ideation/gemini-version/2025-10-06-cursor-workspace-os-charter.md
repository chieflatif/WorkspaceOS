```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "Cursor Workspace Operating System (CWOS) Charter",
  "type": "doc",
  "project": "cursor-workspace",
  "owner": "Latif Horst",
  "created": "2025-10-06",
  "updated": "2025-10-06",
  "status": "draft",
  "tags": ["governance", "architecture", "charter", "cwos"],
  "related": [
    "../../context-engineering/memory-bank/active_context.md",
    "../../context-engineering/memory-bank/progress.md"
  ],
  "externalLinks": [],
  "summary": "The foundational charter that defines the vision, principles, architecture, and implementation plan for the Cursor Workspace Operating System.",
  "canonical": true
}
```

# 1. Vision Statement
To architect and implement a comprehensive, context-aware "Workspace Operating System" within Cursor. This OS will function as a dynamic, governed, and deeply personalized knowledge base, enabling the user to execute complex professional tasks with an AI assistant that acts as a surgical extension of their own thinking.

# 2. Core Principles
- **Documentation as the Brain**: The structured and cross-referenced document graph is the sacred, canonical system of record.
- **Chat as the Interface**: The chat interface is used for command, control, and collaboration. All significant decisions, ideas, and content generated from conversations must be memorialized within the document graph.
- **Strict Governance**: All interactions and modifications must be systematic, surgical, and logged, adhering to the established protocols for frontmatter, file naming, and cross-referencing.
- **Dynamic Context**: The OS is designed for the on-the-fly combination of disparate knowledge sources (documents) to tackle specific, hyper-customized tasks.
- **Exportability & Reusability**: The core framework, rules, and structure will be designed for portability, allowing other users to adopt and personalize the operating system.

# 3. Key Architectural Components
- **Governance Layer**: The foundational ruleset, including `.cursorrules`, agent protocols, validation scripts (`scripts/validate-frontmatter.sh`), and document schemas (`document-frontmatter.schema.json`).
- **Context Engineering Layer**:
  - **LLM Context**: The guardrails, rules, and instructions that govern AI behavior and ensure alignment with the OS principles.
  - **Knowledge Base**: The comprehensive collection of user-specific information, including personal context, business details, best practices, and deep research.
- **Information Architecture (The Content Matrix)**:
  - **Vertical Pillars**: Deep-dive subject matter areas that form the core of the user's expertise (e.g., the 12 sales stages).
  - **Horizontal Pillars**: Cross-cutting themes that apply across multiple verticals (e.g., software tools, prompt engineering, brand voice, humor).
  - **"Expert" Bibles**: Curated, authoritative knowledge bases on specific domains (e.g., LinkedIn strategy, lead magnet creation) that the AI can leverage to adopt an expert persona.
- **Automation & Agentic Layer**: The future-state architecture for creating interconnected, multi-step workflows using MCP servers (e.g., Airtable) and automation platforms.

# 4. Implementation Plan
This charter initiates a multi-phase project to build the CWOS. The high-level plan is tracked in the project's TODO list and includes:
1.  **Phase 1: Foundation & Architecture**: Formalize the charter, governance, and information architecture.
2.  **Phase 2: Core Content Implementation**: Build out the user's core context and best practices library.
3.  **Phase 3: Deep Content & Expert Development**: Populate the content pillars and develop "Expert Bibles".
4.  **Phase 4: Automation & Agent Evolution**: Integrate external tools and begin prototyping agentic workflows.
