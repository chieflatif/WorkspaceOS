```json frontmatter
{
  "schema": "cursor-workspace/context-engineering/critical-always/document-frontmatter.schema.json",
  "title": "n8n Credentials Guide for Airtable CRM",
  "type": "doc",
  "project": "airtable-crm",
  "owner": "Latif Horst",
  "created": "2025-01-12",
  "updated": "2025-01-12",
  "status": "approved",
  "tags": ["airtable", "crm", "n8n", "credentials"],
  "related": ["cursor-workspace/development/coding-projects/airtable-crm/README.md"],
  "externalLinks": [],
  "summary": "Comprehensive guide for n8n credentials setup for Airtable CRM including principles, credential matrix, and security best practices.",
  "canonical": true
}
```

# n8n Credentials Guide (Airtable CRM)

## Principles
- Use n8n predefined credential types; let n8n manage headers and auth.
- Store secrets in n8n credentials, not hardcoded in nodes.
- Scope credentials to project workspace `H4VRaaZhd8VKQANf`.

## Credentials Matrix
- Airtable API Token
  - Type: Airtable API
  - Fields: Personal Access Token
  - Usage: All Airtable nodes (Contacts, Deals, Payments)

- Google Gmail (Primary)
  - Type: Google (Gmail)
  - Auth: OAuth2 (one-time consent)
  - Usage: Gmail search, send, tracking

- Google Calendar (Primary)
  - Type: Google (Calendar)
  - Auth: OAuth2 (one-time consent)
  - Usage: List events, read details

- Instantly
  - Type: HTTP Header Auth (nodeCredentialType: httpHeaderAuth)
  - Header: `Authorization: Bearer <INSTANTLY_API_KEY>` (set via credential)
  - Usage: HTTP Request nodes for campaign enrollment and webhooks verification

- Heyreach
  - Type: HTTP Header Auth (nodeCredentialType: httpHeaderAuth)
  - Header: `Authorization: Bearer <HEYREACH_API_KEY>` (set via credential)
  - Usage: HTTP Request nodes for campaign enrollment and webhooks verification

- OpenAI (optional for transcripts)
  - Type: OpenAI API
  - Field: API Key
  - Usage: LLM summarization node

## Configuration Notes
- Do not set `sendHeaders: true` manually; rely on credential binding.
- Verify each workflow references the correct credential by name.
- Webhook secrets: store as n8n environment variables or credentials; avoid plaintext in nodes.
- Rate limiting: enable retry/backoff on HTTP Request nodes.



