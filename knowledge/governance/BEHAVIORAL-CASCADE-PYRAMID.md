---
type: governance-policy
status: active
created: 2025-10-19 17:00
updated: 2025-10-20 19:34
tags: [architecture, behavioral-engineering, pyramid-cascade, intent-trigger, tdd-enforcement, core-model, authoritative]
relations: 
---

# The Behavioral Cascade Pyramid Architecture

**Version:** 1.2
**Status:** ACTIVE & AUTHORITATIVE

## 1. Executive Summary

This document provides the single, authoritative architectural model for VibeOS and WorkspaceOS. The "Behavioral Cascade Pyramid" describes how the system uses a four-tier structure to translate user intent into precise, procedural execution. This model resolves all previous documentation conflicts.

The core mechanism is the **Intent-Triggered Cascade**. During a query, two **global** components are injected by the backend: **User Rules (Tier 1)** and semantically relevant **Memories (Tier 2)**. These act as powerful, aggressive triggers that force the agent to consult system-specific **Project Rules (Tier 3)**, which in turn provide explicit pointers to detailed procedures in the system-specific **SOP Library (Tier 4)**.

## 2. The Four-Tier Pyramid Model (Corrected & Final)

The architecture is a pyramid where globally injected rules and triggers guide the agent into system-specific procedural documents.

```
      ▲
     / \
    / ▲ \   <-- TIER 1: User Rules (Global, Injected Foundation)
   / / \ \        - Defines core agent identity & mandate.
  / / ▲ \ \
 / / / \ \ \  <-- TIER 2: Memories (Global, Injected Trigger)
/ / / ▲ \ \ \      - Tiny, aggressive, action-oriented phrases.
- - - - - - - -     - Semantically matched to user intent.
  / / / \ \ \
 / / /   \ \ \  <-- TIER 3: Project Rules (.mdc Files - The "Switchboard")
/ / /     \ \ \      - System-specific (VibeOS vs. WorkspaceOS).
- - - - - - - - -      - Contains SOP§ pointers to connect 'what' to 'how'.
  / /       \ \
 / /         \ \ <-- TIER 4: SOP Library (The "Procedural How")
/ /           \ \      - System-specific (e.g., VIBEOS-SUPPORT-RULES.md).
- - - - - - - - - -      - The detailed, step-by-step instructions.
```

## 3. The Cascade Mechanism in Detail

1.  **User Prompt & Backend Injection:** The user provides a prompt. The backend infers intent and injects two global components:
    *   **Tier 1 (User Rules):** The agent's foundational identity.
    *   **Tier 2 (Memories):** 3-5 semantically relevant memories that act as triggers.

2.  **Tier 2 - Memory Activation (The Trigger):** A well-crafted memory contains an aggressive, action-oriented phrase like: *"For new features, you MUST follow the TDD protocol defined in the project rules."* This is not a suggestion; it is a directive.

3.  **Tier 3 - Project Rule Consultation (The Switchboard):** The activated memory forces the agent to find and parse the relevant system-specific **Project Rule (`.mdc` file)**. For a VibeOS feature, it would consult `vibeos-workflow.mdc`, which contains the pointer: *"All new features must follow **SOP§1.1**."*

4.  **Tier 4 - SOP Execution (The Procedure):** The agent, having been directed to `SOP§1.1`, now reads the detailed, step-by-step instructions from the system-specific **SOP Library** (e.g., `VIBEOS-SUPPORT-RULES.md`). It executes this procedure precisely.

## 4. Why This Model Works: Global Triggers, Specific Actions

This architecture effectively separates global triggers from specific actions, allowing two different systems (VibeOS and WorkspaceOS) to share the same core behavioral drivers while producing entirely different outputs.

*   **High Leverage:** A small set of global Memories (Tier 3) can trigger a wide variety of specific, complex workflows.
*   **Precision & Consistency:** By funneling the agent to a specific SOP, we ensure procedural consistency and eliminate behavioral drift. The agent doesn't have to "remember" the 10 steps of TDD; it is aggressively pointed to the document that lists them.
*   **System Differentiation:** VibeOS and WorkspaceOS share the same Tier 1 and Tier 3 components but have different Tier 2 and Tier 4 components, resulting in specialized behavior from a common foundation.

This model is the authoritative framework for understanding and engineering agent behavior.
