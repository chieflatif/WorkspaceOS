---
type: research
status: complete
created: 2025-10-26 21:00
updated: 2025-10-26 21:00
tags: [pickaxe, research-findings, user-memory, knowledge-base, webhooks]
relations:
  - ./platform-strategic-analysis.md
  - ./capabilities-deep-dive.md
  - ../../../projects/active/custom-gpts-architecture/README.md
summary: "Pickaxe platform research findings - answers to critical questions about user memory, knowledge base scope, webhooks, and n8n integration"
---

# Pickaxe Platform Research Findings

## Q1: User-Specific Data Storage

**Finding:** YES - User Memory feature (Pro accounts only)
- User Memory allows Studios to remember things about individual users
- Memories are shared across all Pickaxes within the same Studio
- Builders can set custom instructions for what to remember
- This is a BETA feature available for Pro accounts
- Source: https://community.pickaxeproject.com/t/user-memory-new-feature-beta/2348

**Architecture:**
- Native in Pickaxe via User Memory feature
- Each user who logs into a Studio can have persistent data
- Data is isolated per user and shared across Pickaxes in that Studio
- For embedded Pickaxes: User sessions do NOT persist (iframe limitation)
- Source: https://community.pickaxeproject.com/t/for-embedded-chatbots-how-can-i-save-user-information-across-sessions/3475

## Q3: Knowledge Base Scope

**Finding:** Knowledge Bases are STUDIO-LEVEL, not user-specific
- Each Studio has its own Knowledge Base
- On a Pickaxe-by-Pickaxe basis, you can specify which files to pull from
- NOT user-specific or organization-specific by default
- Knowledge Base limits:
  - Free: 3 files per Studio
  - Gold: 50 files per Studio
  - Pro: Unlimited files per Studio
- Source: Pickaxe User Manual

**How Knowledge Base Works:**
- RAG (Retrieval Augmented Generation) system
- Files are chunked into uniform pieces and vectorized
- When user sends message, system scans chunks and pulls most relevant ones
- Pickaxe doesn't read entire document each time, only relevant chunks
- Supported files: PDFs, Word docs, spreadsheets, PowerPoints, txt files, webpages, YouTube videos
- Only TEXT is extracted (images in PDFs are not read)

## Q10: Session Persistence

**Finding:** Conversation context persists, but with limitations
- User Memory (Pro feature) allows persistent context across sessions
- For embedded Pickaxes: NO session persistence (iframe limitation)
- Studio users: Sessions can persist with User Memory enabled
- Source: Community discussions

## Q11: File Upload & Processing

**Finding:** YES - End-users can upload files
- Toggle "allow users to upload files" in Prompt tab
- Supported: text files (Word docs, PDFs, txt files, spreadsheets)
- Images: Only OpenAI models (GPT-4o) support image recognition
- File uploads only last for SINGLE SESSION - do not persist across sessions
- If file is small enough to fit in Max Input Length: entire document used directly
- If too big: converted to vector embeddings and accessed via RAG
- Source: Pickaxe User Manual

**Image Generation:**
- Toggle "use default image generation" to enable
- Uses Flux AI image model by default
- Can connect other models like DALL-E in Actions tab
- Generates images when appropriate based on context

## Actions & Webhooks (Partial findings - need more research)

**Q4-Q6: Webhook Integration**
- Actions system allows connecting to external APIs and webhooks
- Make.com and n8n integration mentioned in community
- Community reports of n8n webhook issues: https://community.pickaxeproject.com/t/n8n-webhook-actions-not-working/3369
- Need to research: timeout limits, retry logic, error handling, user ID passing

**Q5: Bidirectional Data Flow**
- Actions can receive responses from external systems
- Need to verify: Can n8n return structured JSON that agent can parse?

**Q6: Multiple Sequential Actions**
- Need to research: Can Actions be chained?
- User Memory feature mentions "chaining" capabilities

## Studio & Monetization (Partial findings)

**Q7: Per-User Usage Tracking**
- Studios track users (not available for embedded Pickaxes - only IP tracking)
- Need to research: Detailed per-user usage metrics for billing

**Q8: Custom Branding**
- Custom domain: Mentioned as available
- Need to research: CSS customization, white-labeling, removing Pickaxe branding

## Data Storage & Compliance

**Q18: Data Retention**
- User data stored 90 days to 2 years after accounts remain idle
- Source: https://community.pickaxe.co/t/how-long-do-you-store-the-collected-user-data-how-long-do-we-store-the-collected-user-data-in-our-studios/6584

**Q20: GDPR Compliance**
- GDPR compliance questions raised in community
- User data processed through OpenAI
- Source: https://community.pickaxeproject.com/t/question-on-gdpr-compliance-and-user-information/7080

## Key Limitations Identified

1. **Embedded Pickaxes:** No user session persistence (iframe limitation)
2. **Knowledge Base:** Studio-level, not user-specific or org-specific
3. **User Memory:** Pro accounts only, still in BETA
4. **File Uploads:** Single session only, don't persist
5. **User Tracking:** Only available in Studios, not embedded Pickaxes

## Next Research Areas

- Q2: User ID in webhook actions
- Q4: Webhook reliability, timeouts, retry logic
- Q5: JSON response parsing from webhooks
- Q6: Action chaining capabilities
- Q7: Detailed usage tracking and billing
- Q8: Full white-labeling capabilities
- Q9: Hierarchical team/organization accounts
- Q12: Streaming vs batch responses for long Actions
- Q13: Concurrent user limits
- Q14: API rate limits
- Q15: Agent-to-agent communication
- Q16: Scheduled Actions
- Q17: Mobile voice features
- Q19: Pickaxe API for programmatic agent creation
- Q21-Q23: Community features, A/B testing, analytics




## Q2: User ID in Webhook Actions - CRITICAL FINDING

**Finding:** NO - Pickaxe does NOT automatically pass user_id or session_id in webhook Actions

**Key Quote from admin_mike (Pickaxe admin):**
> "If you're trying to build a custom Action, a Pickaxe does not have access to its own conversation ID or the user ID. It only has access to the contents of the conversation. It can use that content as inputs to Actions but it cannot access data outside the conversation."

**Source:** https://community.pickaxe.co/t/how-do-i-access-os-environ-like-form-id-and-chat-id-when-building-an-action/3554

**Implications:**
- Actions CANNOT automatically identify which user triggered them
- No native user_id or session_id passed to webhooks (n8n, Make.com, etc.)
- Form ID is available (PICKAXE_FORM_ID) but Chat ID is NOT reliably available
- **This is a MAJOR limitation for multi-tenant architectures requiring per-user data isolation**

**Workarounds:**
- User would need to manually provide identifying information in conversation
- Could potentially use User Memory to store user identifier and have AI include it in Action calls
- External database would need alternative identification method

## Pickaxe API (Q19)

**Finding:** YES - Pickaxe API exists (Pro accounts only)

**Capabilities:**
- Create API deployments for individual Pickaxes
- Trigger Pickaxes from external systems via HTTP POST
- Integrate Pickaxes into automation platforms (Make.com, Zapier, etc.)
- Requires authorization header with API key
- Send messages as JSON payload, receive responses

**Studio API (Pro accounts only):**
- Programmatically manage documents in Studios
- Automate user management (invite/remove users)
- Control User Memories via API
- Create and adjust memories for users programmatically
- Sync with external CRM or user management systems

**Source:** https://www.mypickaxe.com/post/unlocking-new-possibilities-exploring-pickaxes-latest-capabilities

**Note:** Native Make.com integration in development, currently uses HTTP method

## Model Context Protocols (MCPs)

**Finding:** MCPs available for connecting Pickaxes to external tools
- Built-in MCPs available in Actions tab
- Can add custom MCP servers
- OpenAI web search MCP: allows Pickaxe to browse web and visit pages
- External MCPs via services like Smithy (e.g., Notion MCP)
- MCPs can add, get, and change information across connected environments

**Example Use Cases:**
- Access and update Notion databases
- Web research and data extraction
- Integration with various platforms via MCP servers




## Q7: Per-User Usage Tracking

**Finding:** YES - Studios can track usage per user for billing

**Credit System:**
- 1 credit = 1 prompt run (1 use)
- Free: 50 credits/month
- Gold: 1000 credits/month
- Pro: 4500 credits/month
- Can purchase additional credits (250, 500, or 2500 monthly plans)

**Usage Tracking:**
- Studios track individual user accounts (not available for embedded Pickaxes)
- Embedded Pickaxes only track by IP address
- Can set usage limits for Guest Users and Paid Users in Studio Access tab
- Can create usage tiers and prices within Studios
- Owner pays for all usage (credits debited from owner's account)

**Per-User Limits:**
- Can set "prompt runs per user" limits on embedded Pickaxes
- Can set different usage limits for different embed instances
- Studios have robust system for setting usage tiers and prices

**Own API Key Option:**
- Gold/Pro users can use their own OpenAI/Claude API keys
- When using own API key: NO credits used, billed directly by provider
- Provides near-unlimited usage at lower cost
- Pickaxe imposes NO rate limits when using own API key (only provider limits apply)

**Source:** https://pickaxe.co/post/how-do-credits-on-pickaxe-work

## Q8: Custom Branding Capabilities

**Finding:** YES - Extensive white-labeling available (Gold plan or higher)

**Embeds:**
- Toggle off "Powered by Pickaxe" branding (Gold+ required)
- Custom chat icon (upload your own image, Gold+ required)
- Default: Pickaxe logo, can change to generic spark icon or custom image

**Studios:**
- Remove "Powered by Pickaxe" labeling via white-label toggle in Design tab
- Custom domain hosting (Gold+ required)
- Must purchase domain from domain provider separately
- Custom CSS: Not explicitly mentioned in documentation
- Google OAuth: Can toggle off to remove Pickaxe mention on Google login page

**Limitations:**
- If users sign in with Google OAuth, Pickaxe name appears on Google page (cannot remove)
- Can disable Google OAuth entirely to avoid this

**Source:** https://community.pickaxe.co/t/how-to-white-label-everything/1009

## Q9: Team/Organization Accounts

**Finding:** LIMITED - Currently in development

**Current State:**
- NO native hierarchical team accounts with role-based permissions
- Feature request exists for Owner/Admin/Manager roles (in development)
- Currently: Can share password or invite collaborators to Studios
- Collaborators can create tools, manage users, basically full admin access
- Multi-user accounts coming "before end of year" (as of Nov 2024)

**Workaround:**
- Can invite collaborators into Studios as admins
- Collaborators have full access to create/manage tools and users
- No granular permission controls currently

**Future Plans:**
- Team account support with role-based permissions in development
- Proposed roles: Owner, Admin, Manager with different permission levels
- Will include audit trails, role transferability, customizable permissions

**Source:** https://community.pickaxe.co/t/team-account-support-with-role-based-permissions/2602

## Q13: Concurrent Users

**Finding:** Multiple users can use same Pickaxe simultaneously

**From community discussion:**
- "You can have 100 different users talk to the same Pickaxe at the same time"
- No specific concurrent user limits mentioned in documentation
- Scaling constraints not publicly documented

**Limitations:**
- No hard limits mentioned
- Performance at scale not documented
- Would depend on underlying infrastructure and API rate limits

**Source:** https://community.pickaxeproject.com/t/is-it-possible-to-use-a-particular-pickaxe-on-multiple-systems-at-the-same-time/4022

## Q14: API Rate Limits

**Finding:** NO Pickaxe-imposed rate limits when using own API keys

**When using own API key:**
- Only limits are from model provider (OpenAI, Claude, etc.)
- New API keys from OpenAI have initial rate limits
- Rate limits increase as you use API key more
- Can increase limits by adding payment method to OpenAI account

**When using Pickaxe credits:**
- Limited by credit balance
- No rate limits, just credit depletion

**Source:** Community discussions on rate limits

## Q16: Scheduled Actions

**Finding:** NO native scheduled actions without user interaction

**Current State:**
- Pickaxes require user input to trigger
- Cannot run scheduled Actions without user interaction
- GPT-4o has scheduled tasks feature, but not yet in Pickaxe
- Community discussion from Jan 2025: "keen to see when Pickaxe might be able to add this"

**Workarounds:**
- Can use external automation (Zapier Schedule + Pickaxe API)
- Zapier integration exists for triggering Pickaxes on schedule
- Would require external service to trigger Pickaxe API

**Source:** https://community.pickaxe.co/t/schedules-tasks-in-gpt-4o-when-might-it-arrive-in-pickaxe-world/3602

## Q17: Mobile Experience & Voice Features

**Finding:** YES - Voice input available, but with limitations

**Voice Input Features:**
- Voice input toggle available for Pickaxes
- Uses Google Chrome's speech recognition API
- Activated via microphone icon in chat
- Available on both desktop and mobile

**Mobile Limitations:**
- Voice input on mobile has issues (as of Oct 2025)
- Desktop version works properly
- Mobile voice input "returns some random text even in English"
- Language support: Currently only English, local language support requested

**Source:** 
- https://community.pickaxe.co/t/introducing-voice-input-for-pickaxe/6907
- https://community.pickaxe.co/t/voice-input-via-mobile-phone-random-text-even-in-english/7271

## Q18: Data Export & Portability

**Finding:** NO - Cannot currently export Pickaxes or data

**Current Limitations:**
- Cannot export Pickaxe prompts to XML or Excel
- No bulk export functionality for system prompts
- No export for Knowledge Bases
- No export for conversation logs mentioned
- Feature requested but not yet implemented (as of Sep 2024)

**Platform Lock-in Risk:**
- HIGH - No way to backup or export Pickaxe configurations
- Would need to manually copy prompts and recreate elsewhere
- Knowledge Base files would need to be re-uploaded
- Conversation history: Owners can view in logs, but export not mentioned

**Source:** https://community.pickaxe.co/t/export-all-pickaxes/1507

## Q15: Agent-to-Agent Communication

**Finding:** YES - Via Prompt Chaining Action

**Capabilities:**
- Can connect multiple Pickaxes within a Studio
- "Pickaxe prompt chaining action" exists
- One Pickaxe can trigger another
- Enables multi-step workflows

**User Memory Chaining:**
- User Memory feature mentions "chaining" capabilities
- Memories can be shared across Pickaxes in Studio
- Enables more complex orchestration

**Source:** Community discussions on connecting agents

## Q21-Q23: Community, A/B Testing, Analytics

**Q21: Community/Templates**
- Templates available: Pickaxe has template library
- Sharing within Studio: Users can access Pickaxes in their Studio
- Not clear if users can create/share templates with each other

**Q22: A/B Testing**
- Not mentioned in documentation
- No native A/B testing features found
- Could potentially create multiple embed instances with different configs

**Q23: Analytics Depth**
- Can track user activity
- "AI-first CRM" mentioned for tracking users
- Can view chat history in logs (owner only)
- Can see all users in "Manage Users" section
- Detailed analytics beyond usage counts not documented
- No mention of conversation analysis, drop-off points, satisfaction metrics

## CRITICAL LIMITATIONS SUMMARY

1. **NO automatic user_id in webhook Actions** - Major blocker for multi-tenant architectures
2. **NO data export** - High platform lock-in risk
3. **NO scheduled actions** - Cannot run proactive tasks without user input
4. **NO hierarchical team accounts** - Currently in development
5. **Knowledge Bases are Studio-level** - Not user-specific or org-specific
6. **File uploads don't persist** - Single session only
7. **Embedded Pickaxes: No user session persistence** - iframe limitation
8. **Mobile voice input has issues** - Desktop works, mobile problematic
9. **User Memory is Pro-only** - And still in BETA
10. **NO native export/backup** - Must manually copy everything

