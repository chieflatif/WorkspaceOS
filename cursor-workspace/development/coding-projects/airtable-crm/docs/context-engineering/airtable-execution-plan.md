# Airtable CRM Execution Plan

## Phase 1: Audit Existing Base (30 minutes)
- Inventory: tables, fields, automations, record counts.
- Gap analysis vs target schema: missing tables/fields, type mismatches, relationships, normalization.
- Data migration planning: conflicts, cleanup, field mapping, manual review flags.

## Phase 2: Schema Implementation (2–3 hours)
- Create core tables: CONTACTS, DEALS, PAYMENTS (simplified 3-table plan).
- Field implementation rules: exact names, formulas, selects, relationships, lookups/rollups.
- Data migration: preserve contacts, create/link companies for B2B as needed later, migrate deals, maintain integrity.

## Phase 3: Views and Automations (1–2 hours)
- Essential views for each table (Active Prospects, New Leads, Active Pipeline, Won Deals, etc.).
- Basic automations: stage notifications, follow-up dates, revenue creation on Won, status updates.

## Guardrails
- Keep scope to simplified 3-table system for initial implementation.
- Prioritize clean data and migration readiness for Kajabi.
- Use predefined credentials patterns in downstream automations; avoid manual header auth.
