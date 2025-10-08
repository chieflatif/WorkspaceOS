# Airtable CRM Context Overview

## Mission Objective
Audit the existing Airtable base and implement a unified B2B + B2C CRM that supports Pipeline Rebel (B2B) and Rebel HQ (B2C) with shared sales processes and distinct entity relationships.

## Scope and Philosophy
- Temporary but production-usable system with simplicity, elegance, and robustness.
- 3-table implementation prioritized for speed and Kajabi migration readiness.
- Canonical filing: all Airtable CRM docs and code live under `development/coding-projects/airtable-crm/`.
- All context-engineering docs for this product must start with the `airtable-` filename prefix.

## Core Business Logic
- B2C contacts link directly to deals; B2B contacts link to companies (future-ready).
- Both B2B and B2C share the same sales stages; revenue tracking applies identically.
- One contact belongs to one company; a company can have many contacts; primary contact field on companies.
- Closed Won deals create revenue records (monthly or one-time) when applicable.

## Data Quality Standards
- Email is the primary key for contacts, normalized to lowercase; check duplicates before create.
- Company names in title case; remove extra spaces and special characters; merge duplicates.
- Phone numbers use consistent formatting (US example: `+1 XXX-XXX-XXXX`).

## Success Criteria (High Level)
- Schema compliance (tables, relationships, formulas, views).
- Data migration safety (no data loss, correct classification, correct links).
- Operational readiness (lead capture, enrichment, integrations, deal and revenue flow).
- Usability (fast views, clear navigation, minimal manual work).
