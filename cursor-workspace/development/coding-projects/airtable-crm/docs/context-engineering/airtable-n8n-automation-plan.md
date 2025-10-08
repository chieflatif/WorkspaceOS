```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "n8n-First Automation Plan for Airtable CRM",
  "type": "doc",
  "project": "airtable-crm",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["airtable", "crm", "n8n", "automation"],
  "related": ["cursor-workspace/development/coding-projects/airtable-crm/README.md"],
  "externalLinks": [],
  "summary": "Comprehensive automation plan using n8n as primary orchestrator for Airtable CRM including workflows, architecture, and implementation priorities.",
  "canonical": true
}
```

# n8n-First Automation Plan (Airtable CRM)

## Assumptions
- Primary orchestrator: n8n (project workspace: H4VRaaZhd8VKQANf)
- Google integrations available (Gmail + Calendar)
- Instantly + Heyreach API keys available
- Credentials stored using n8n native credential types; let n8n manage headers

## Architecture
- Triggers: time-based (hourly/daily), webhooks for Instantly/Heyreach callbacks
- Data hub: Airtable (Contacts, Deals, Payments)
- Pattern: Query Airtable → decide → call external API → persist back to Airtable

## Workflows (LOE, Complexity, Dependencies)
1) Gmail Contact Intake + Activity Log
- Trigger: hourly
- Steps: Gmail search new external threads → upsert Contacts → log email activity
- LOE: 1.5–2.5h, Medium; Deps: Gmail, Airtable
- Tests: New thread creates/updates Contact and Activity

2) Daily Pipeline Digest + Follow-ups
- Trigger: daily 08:00
- Steps: compute overdue/today follow-ups (Deals) → email digest via Gmail
- LOE: 1.5–2.5h, Medium; Deps: Airtable, Gmail
- Tests: Digest contains counts and prioritized actions; dates computed correctly

3) Google Calendar Meeting Sync
- Trigger: hourly
- Steps: fetch events (30d horizon) → map attendees to Contacts → update status + create Activity; create/update Deal; set Next Follow Up
- LOE: 1.5–2h, Medium; Deps: Calendar, Airtable
- Tests: Event with prospect creates Activity; Deal updated/created

4) Instantly Enrollment
- Trigger: hourly
- Steps: query qualified Contacts (ICP≥70, not enrolled) → add to campaign via Instantly API → update Airtable
- LOE: 1.5–3h, Medium; Deps: Instantly, Airtable
- Tests: Qualified Contact gets campaign id + timestamp in Airtable

5) Heyreach Enrollment
- Trigger: hourly
- Steps: query B2B Contacts with LinkedIn URL (ICP≥70, not enrolled) → add to campaign via Heyreach API → update Airtable
- LOE: 1.5–3h, Medium; Deps: Heyreach, Airtable
- Tests: B2B Contact gets campaign id + started date

6) Instantly Webhook Handler
- Trigger: webhook
- Steps: receive activity → find Contact by email → create Activity → update engagement fields
- LOE: 1–1.5h, Low–Med; Deps: Instantly webhook secret
- Tests: Open/Click/Reply events reflected in Airtable

7) Heyreach Webhook Handler
- Trigger: webhook
- Steps: receive activity → find Contact by LinkedIn URL → create Activity → set LinkedIn Connected when accepted
- LOE: 1–1.5h, Low–Med; Deps: Heyreach webhook secret
- Tests: Connection acceptance updates Contact flag/date

8) Optional: Meeting Transcript → AI Summary
- Trigger: daily
- Steps: locate transcripts (email/drive) → summarize → update Activity/Contact/Deal
- LOE: 2–4h, Med–High; Deps: transcript availability, LLM key
- Tests: Summary fields populated when transcript exists

## Data Model Updates
- Contacts: add (if missing) Email Sequence Started (date), LinkedIn Campaign Started (date), Last Contact (date)
- Deals: add Next Follow Up (date) if using deal-driven cadence

## Risks & Controls
- Workspace targeting: create/modify workflows only in project workspace H4VRaaZhd8VKQANf
- Credentials: use predefined credential types; avoid manual headers
- Rate limits & retries: backoff on API calls; log failures to Airtable "Error Log"
- Matching accuracy: email/LinkedIn mapping edge cases; maintain review queue view

## Phasing (80/20)
1) Gmail Intake + Daily Digest + Follow-ups, Calendar Sync (fastest value)
2) Instantly + Heyreach enrollment + webhooks
3) Optional transcripts + summaries

## Acceptance Summary
- Each workflow has verifiable creates/updates in Airtable; digests arrive daily; enrollments reflected within 1 hour; webhook events mirror vendor logs.



