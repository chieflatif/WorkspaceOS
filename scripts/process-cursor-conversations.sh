#!/bin/bash
# process-cursor-conversations.sh - Conversation Audit Trail System
# Purpose: Create/append conversation summary for THIS session
# Usage: Run at end of session via session-close.sh
# Updated: 2025-10-31 - Appends to existing conversation files

set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

WORKSPACE_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CONVERSATIONS_DIR="$WORKSPACE_ROOT/docs/cursor-conversations"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M")
DATE_ONLY=$(date +"%Y-%m-%d")

mkdir -p "$CONVERSATIONS_DIR"

echo ""
echo -e "${BLUE}📝 Conversation Audit Trail${NC}"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Creating audit trail for this conversation..."
echo ""

# Prompt for conversation topic/name
read -p "Conversation topic (for filename): " TOPIC
if [ -z "$TOPIC" ]; then
    TOPIC="session-$DATE_ONLY"
fi

# Convert to kebab-case
TOPIC_KEBAB=$(echo "$TOPIC" | tr '[:upper:]' '[:lower:]' | tr ' ' '-' | tr -cd '[:alnum:]-')
CONVERSATION_FILE="$CONVERSATIONS_DIR/conversation-$TOPIC_KEBAB.md"

# Check if conversation file already exists
if [ -f "$CONVERSATION_FILE" ]; then
    echo -e "${YELLOW}📄 Found existing conversation file${NC}"
    echo "   $CONVERSATION_FILE"
    echo ""
    echo -e "${GREEN}Will APPEND this session to existing file${NC}"
    echo ""
    
    # Append session separator and new entry
    cat >> "$CONVERSATION_FILE" << EOF

---

## Session: $TIMESTAMP

### Summary

(Provide 3-5 sentence summary of this session)

### Actions Taken

- 
- 
- 

### Documents Created

- 
- 

### Documents Modified

- 
- 

### Key Decisions

- 
- 

### Next Steps

- 
- 

EOF

    echo -e "${GREEN}✅ Appended session entry to existing conversation${NC}"
    echo ""
    echo "Edit the file to complete the audit:"
    echo "   $CONVERSATION_FILE"
    
else
    echo -e "${BLUE}📄 Creating new conversation file${NC}"
    echo "   $CONVERSATION_FILE"
    echo ""
    
    # Create new conversation file with frontmatter
    cat > "$CONVERSATION_FILE" << EOF
---
type: conversation-audit
status: active
created: $TIMESTAMP
updated: $TIMESTAMP
tags: [conversation, audit, $TOPIC_KEBAB]
relations:
  - ./README.md
summary: "Audit trail for conversation: $TOPIC"
---

# Conversation: $TOPIC

**Started:** $TIMESTAMP
**Topic:** $TOPIC

---

## Session: $TIMESTAMP

### Summary

(Provide 3-5 sentence summary of this session)

### Actions Taken

- 
- 
- 

### Documents Created

- 
- 

### Documents Modified

- 
- 

### Key Decisions

- 
- 

### Next Steps

- 
- 

---

## Conversation History

This file maintains complete audit trail for this conversation topic.
Each session is appended below with date/time separator.

EOF

    echo -e "${GREEN}✅ Created new conversation audit file${NC}"
    echo ""
    echo "Edit the file to complete the audit:"
    echo "   $CONVERSATION_FILE"
fi

echo ""
echo "📋 What to document:"
echo "   • 3-5 sentence summary of what happened"
echo "   • All actions taken (files created, scripts run, etc.)"
echo "   • Documents created/modified (full list)"
echo "   • Key decisions made"
echo "   • Next steps or follow-up items"
echo ""
echo -e "${GREEN}Conversation audit trail ready for completion${NC}"
echo ""

exit 0
