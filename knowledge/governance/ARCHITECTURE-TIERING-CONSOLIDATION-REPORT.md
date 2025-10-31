---
type: governance-policy
status: active
created: 2025-10-19 17:45
updated: 2025-10-20 19:34
tags: [architecture, consolidation, authoritative, tiering-model, single-source-of-truth]
relations: 
---

# Architecture Tiering Consolidation Report

## 1. Purpose

The purpose of this document is to permanently resolve all historical conflicts and confusion regarding the numbering of the four-tier architecture for VibeOS and WorkspaceOS. This report certifies a single, logical tiering model as **authoritative** and explicitly deprecates all previous conflicting models.

## 2. The Source of Conflict

An investigation revealed that several key architectural documents had conflicting tier numbering, leading to operational confusion.

*   `ARCHITECTURE-COMPLETE-v2.2.2-AUTHORITATIVE.md` (prior to correction) used an illogical `1 -> 3 -> 2 -> 4` numbering for the cascade.
*   `projects/active/workspaceos-2-upgrade/THREE-TIER-IMPLEMENTATION-COMPLETE.md` used an incorrect `1 -> 2 -> 3` model that omitted a tier.

These inconsistencies created a critical failure in the system's self-documentation.

## 3. The Authoritative Tiering Model

As of October 19, 2025, the following tiering structure is the **single source of truth**. It follows a logical cascade from the most general to the most specific components.

*   ### **Tier 1: User Rules**
    *   **Scope:** Global Foundation
    *   **Role:** Defines the core, foundational identity and mandate of the agent.
    *   **Injection:** Injected by the backend on every query.

*   ### **Tier 2: Memories**
    *   **Scope:** Global Triggers
    *   **Role:** Act as aggressive, action-oriented triggers that are semantically matched to user intent.
    *   **Injection:** Injected by the backend on every query alongside User Rules.

*   ### **Tier 3: Project Rules (`.mdc` files)**
    *   **Scope:** System-Specific Switchboard
    *   **Role:** Connects a triggered intent to a specific procedure by providing a pointer to the SOP Library.
    *   **Injection:** Parsed by the agent when directed by a Memory.

*   ### **Tier 4: SOP Library**
    *   **Scope:** System-Specific Procedures
    *   **Role:** Contains the detailed, step-by-step "how-to" instructions for completing a task.
    *   **Injection:** Retrieved by the agent when pointed to by a Project Rule.

## 4. Resolution and Canonical Documentation

To enforce this standard, the following actions have been taken:

1.  **Corrected:** The numbering in `ARCHITECTURE-COMPLETE-v2.2.2-AUTHORITATIVE.md` has been fixed to reflect the `1-2-3-4` model.
2.  **Updated:** `knowledge/governance/BEHAVIORAL-CASCADE-PYRAMID.md` has been updated to use this correct numbering and now serves as the **primary conceptual model** for the architecture.
3.  **Deprecated:** All conflicting documents, including `THREE-TIER-IMPLEMENTATION-COMPLETE.md`, have been marked as **obsolete**.

**All future analysis, development, and documentation must refer to the model defined in `BEHAVIORAL-CASCADE-PYRAMID.md`. There is no other valid model.**


