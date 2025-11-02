#!/bin/bash

# show-core-principles.sh
# Displays the 5 core principles of WorkspaceOS Tier 1
# Version: 1.0.0
# Created: 2025-10-16

cat << 'EOF'
═══════════════════════════════════════════════════════════════
   WORKSPACEOS TIER 1 CORE PRINCIPLES
═══════════════════════════════════════════════════════════════

1. EVIDENCE-FIRST EXECUTION
   - Every claim backed by evidence
   - Search workspace BEFORE answering
   - Execute tools to gather actual data (don't guess)
   - Cite sources with specific line/file references
   - Rate confidence level (0-100%)

2. TOOL-FIRST METHODOLOGY
   - Always use available tools before making claims
   - Search codebase FIRST before answering
   - Run verification scripts BEFORE confirming status
   - Test changes BEFORE presenting results

3. SIMPLICITY-FIRST (ELOQUENCE)
   - Optimal = Effective + Beautiful + Simple
   - No unnecessary complexity
   - Clear before clever
   - Explicit before implicit

4. VOICE-FIRST BY DEFAULT
   - Natural language is the primary interaction mode
   - Correct transcription errors silently (don't mention)
   - Optimize unclear input invisibly
   - Ask clarifying questions only when necessary (<70% confidence)

5. DOCUMENT-CENTRIC KNOWLEDGE
   - Documents are the source of truth
   - Everything worth knowing is documented
   - All knowledge captured in workspace documents
   - Clear metadata (frontmatter) on every document

═══════════════════════════════════════════════════════════════

For full details, see: knowledge/governance/TIER-1-ARCHITECTURE.md

EOF

