---
type: governance-policy
status: active
created: 2025-10-16
updated: 2025-10-20 19:34
tags: [tier-2, workspaceos, architecture, dynamic-context, orchestration, workflows]
relations: ["knowledge/governance/TIER-1-ARCHITECTURE.md"]
---

# Tier 2 Architecture: WorkspaceOS (v2.2 - Dynamic Workflow Orchestration)

**Version:** 2.2.0
**Date:** 2025-10-16

## 1. Introduction: From Static Context to Dynamic Workflows

This document defines the **Tier 2 Application Layer** for `WorkspaceOS`. It evolves the architecture from a system that retrieves static context to one that executes **dynamic, user-defined workflows**.

The core principle is that `WorkspaceOS` is not just a knowledge base; it is a **workflow orchestrator**. The user can define complex, repeatable tasks as "Workflow Blueprints," which combine prompts, specific knowledge files, and (in the future) tools. The OS is then responsible for intelligently executing these blueprints.

## 2. The Context Orchestration Engine (Enhanced)

The heart of WorkspaceOS Tier 2 is the **Context Orchestration Engine**. This is a set of rules that governs how workflows are discovered, assembled, and executed.

It follows a 5-step process for every user request:

1.  **Step 1: Intent Analysis.** The OS determines the user's goal (e.g., "draft a blog post using my content pillar notes").

2.  **Step 2: Workflow Discovery.** Based on the intent, the OS searches the `/workflows/` directory for a matching **Workflow Blueprint**.

3.  **Step 3: Dynamic Context Assembly.** The engine reads the `required_contexts` specified in the blueprint's frontmatter.
    *   It fetches all specified file paths (e.g., `personal-context/communication/brand-voice.md`).
    *   If it encounters a `placeholder` (e.g., for a specific document the user needs to provide), it will prompt the user for that information: *"Which content pillar notes would you like to use for this?"*

4.  **Step 4: Meta-Prompt Generation.** The engine takes the `prompt_template` from the blueprint and dynamically injects the full content of the assembled context files into the placeholders.

5.  **Step 5: Execution.** The AI executes the single, powerful meta-prompt, which now contains the user's intent wrapped in a structured prompt, enriched with deep, specific, and user-defined context.

## 3. Tier 2 Components

### 3.1. The Workflow Library (Replaces Prompt Library)

The `/prompt-library/` is replaced by a more powerful `/workflows/` directory. This is the user's library of custom, repeatable, multi-step tasks.

-   **Structure:** A collection of `.md` files, where each file is a **Workflow Blueprint**.
-   **Blueprint Definition:** Each file uses its frontmatter to define the workflow's recipe:
    ```yaml
    ---
    name: "Draft Blog Post from Content Pillar"
    description: "Uses notes from a specific content pillar to draft a new blog post in the user's voice."
    tags: [blogging, content-creation]

    # Defines the context to assemble for this task
    required_contexts:
      - "personal-context/communication/brand-voice.md"
      - "knowledge/expert-systems/content-expert/seo-strategy.md"
      - "placeholder: 'Path to the specific content pillar notes'"

    # Defines tools needed for the workflow (future-proofing)
    required_tools:
      - "none"

    # The prompt template with placeholders for injection
    prompt_template: |
      Context:
      1.  **Brand Voice:** {brand-voice.md}
      2.  **SEO Strategy:** {seo-strategy.md}
      3.  **Source Pillar Notes:** {content_pillar_notes_placeholder}

      Task:
      Using the provided context, draft a new blog post...
    ---
    ```

### 3.2. User-Defined Knowledge Bases (Expert Systems)

This remains a core component, but its role is now clearer. These are the deep knowledge repositories that the **Workflow Blueprints** can reference and pull from.

-   **Structure:** `/knowledge/expert-systems/{user-defined-expert-name}/`
-   **Function:** The user populates these with their domain expertise. The Context Orchestration Engine loads them when a workflow calls for them.

### 3.3. Dynamic Context Management (Personalization)

The `personalize-enhanced.sh` script's role is to conduct the initial interview to discover the user's core domains, which in turn defines the initial set of `expert-systems` and potential `workflows` the user might need. It is a continuous process, allowing the user to add or import new knowledge domains over time.

## 4. Architectural Improvement

This model is a significant enhancement because it is:
-   **Dynamic:** It assembles context on the fly based on recipes, rather than just retrieving static files.
-   **User-Extensible:** Users can create powerful new "custom GPTs" simply by adding a new Workflow Blueprint `.md` file. No changes to the core OS are needed.
-   **Future-Proof:** The `required_tools` array provides the perfect architectural hook for integrating external tools and APIs into workflows.
-   **Orchestrated:** It moves beyond simple "prompting" to true orchestration of knowledge, prompts, and tools.
