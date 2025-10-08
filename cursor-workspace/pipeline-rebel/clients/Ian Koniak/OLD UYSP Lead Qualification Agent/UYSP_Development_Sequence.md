UYSP_Development_Sequence.md
# UYSP Development Sequence

This document outlines the phased, session-based development process for the UYSP system. Based on the Step-by-Step Instructions, integrated with Blueprint's Implementation Order, Phase 1 Checklist, and session goals. Each session is 2-3 hours, testable, and builds incrementally.

## Pre-Build Checklist (30-60 minutes)
- Verify MCP Tools: Test n8n-mcp, airtable-mcp, context7, testsprite.
- Create Airtable Base: Use airtable-mcp with schemas/*.json.
- Set Up n8n: Add credentials; set TEST_MODE=true.
- Load Files: Blueprint sections, patterns/01-05.txt.

Fallback: If MCP fails, generate JSON/manuals via AI.

## Session 1: Foundation (2 hours)
Goal: Webhook reception, test mode, Airtable basics.
Load: Blueprint (Env Vars, Webhooks, Schemas); patterns/01-core-patterns.txt.
Build:
- Bootstrap: Set vars, create tables via airtable-mcp.
- Webhook Receiver: Auth, duplicate prevention.
- Test Mode Enforcement.
- Airtable Upsert: With multiple match logging.
Test: Send Test Payload 1 via testsprite; check Airtable.
Checkpoint: Workflow ID noted in Workflow_IDs table.

## Session 2: Compliance Basics (2 hours)
Goal: DND, SMS limits, pre-flight checks.
Load: Blueprint (API Configs, Compliance); patterns/02-compliance-patterns.txt.
Build:
- DND List Initialization.
- SMS Pre-flight: 10DLC, monthly count, DND, TCPA time.
- Universal Retry for rate limits.
Integrate into Session 1 workflow.
Test: Simulate opt-out; verify blocking.
Checkpoint: Compliance enforced.

## Session 3: Qualification and Enrichment (3 hours)
Goal: Two-phase qual, caching, scoring, phone validation.
Load: Blueprint (Enrichment Waterfall, ICP Algorithm); patterns/03-enrichment-patterns.txt.
Build:
- Two-Phase Qualification: With human review routing.
- Enrichment Cache Check.
- ICP Scoring: AI with fallback.
- Phone Validation: International routing.
- Cost Logging and API Call Tracking.
Test: Process 10 samples from tests/*; check routing/scores.
Checkpoint: Qualified leads ready for SMS.

## Session 4: SMS Sending (2 hours)
Goal: SMS with compliance, templates, delivery handling.
Load: Blueprint (SMS Templates, Cost Control); patterns/04-sms-patterns.txt.
Build:
- SMS Sending: Full checks, generate message.
- Monthly SMS Count Query.
- Error Recovery for Sends.
- SMS Delivery Webhook Handler.
Test: Simulate in TEST_MODE; check logs.
Checkpoint: SMS mocked successfully.

## Session 5: Utilities and Full Flow (2 hours)
Goal: Metrics, Calendly, error handling, complete connection.
Load: Blueprint (Monitoring, Volumes); patterns/05-utility-patterns.txt.
Build:
- Daily Metrics with Monitoring.
- Calendly Webhook Handler.
- Centralized Error Handler.
- Batch Processing.
- Connect all into uysp-lead-processing-v1.
Test: Run 50 leads; verify end-to-end.
Checkpoint: Full flow operational.

## Session 6: Phone Enrichment (Optional, 1 hour)
Goal: Enrich missing phones for high-value leads.
Load: patterns/03-enrichment-patterns.txt (Phone Enrichment).
Build: Add to enrichment flow.
Test: Missing-phone scenarios.

## Session 7: Final Testing and Polish (2 hours)
Goal: Comprehensive testing, fixes.
Load: Blueprint (Test Scenarios, Phase 1 Checklist).
Run: All tests/*.json; fix issues.
Go Live: Set TEST_MODE=false after 10DLC.

## Phase 1 Checklist Integration
- [ ] Bootstrap tables/schemas.
- [ ] 10DLC registration (set vars).
- [ ] Apollo Pro active.
- [ ] Test all payloads.
- [ ] Verify no charges in TEST_MODE.
- [ ] Human review queue setup.

## Implementation Order
1. Env vars in n8n.
2. Airtable tables/links.
3. Workflows; note IDs in Workflow_IDs.
4. Test single lead.
5. Process batches.
6. Production: TEST_MODE=false.

Monitor progress in memory_bank/progress.md (optional).