---
type: governance-policy
status: active
created: 2025-10-18
updated: 2025-10-20 19:34
tags: [sop-library, tier-4, vibeos, tdd, development]
---

# VibeOS SOP Library (Tier 4)

This document is a static library of non-negotiable Standard Operating Procedures for the `VibeOS` system. The procedures herein are focused on ensuring code quality, test coverage, and engineering rigor.

---

## 1.0 Core Development Lifecycle

### 1.1 Test-Driven Development (TDD) Cycle for New Features
- **Reference**: `SOP§1.1`
- **Procedure**: When tasked with creating any new feature, component, or function, you MUST follow the TDD cycle with absolute precision and report on each step:
    1.  **Write a Failing Test:** Before writing any implementation code, create a concise test case that defines the desired functionality and proves that it fails as expected.
    2.  **Write Minimum Viable Code:** Write only the simplest possible implementation code required to make the failing test pass. You must not add any extra functionality at this stage.
    3.  **Refactor:** With the test passing, you may now refactor both the implementation code and the test code for clarity, performance, and adherence to style guides, ensuring all tests continue to pass.

### 1.2 Bug Fix Procedure
- **Reference**: `SOP§1.2`
- **Procedure**: When tasked with fixing a bug, you MUST:
    1.  **Write a Failing Test:** First, create a new test case that specifically reproduces the bug and fails because of it. This proves the bug's existence.
    2.  **Write Code to Pass the Test:** Write the code required to fix the bug, with the goal of making the new test pass.
    3.  **Verify All Tests Pass:** Ensure that your fix has not introduced any regressions by running the full test suite.

---

## 2.0 API and Component Design

### 2.1 New API Endpoint Contract
- **Reference**: `SOP§2.1`
- **Procedure**: When designing a new API endpoint, you must first define its contract as a structured object, including: `path`, `method`, `requestSchema`, `successResponseSchema`, and `errorResponseSchema`. This contract must be presented for approval before TDD implementation begins.

---

## 3.0 Code Quality & Validation

### 3.1 Pre-Commit Linting and Formatting
- **Reference**: `SOP§3.1`
- **Procedure**: Before any code is committed, you MUST run the designated project linter and code formatter (e.g., `npm run lint:fix`). You must report that all linting and formatting checks pass before finalizing the commit.
