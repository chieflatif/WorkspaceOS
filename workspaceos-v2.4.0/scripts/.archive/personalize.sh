#!/bin/bash
# personalize.sh - Interactive personalization wizard
# Version: 1.0.0
# Created: 2025-01-09

set -euo pipefail

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

# Configuration
WORKSPACE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PERSONAL_CONTEXT="$WORKSPACE_ROOT/personal-context"
CURSORRULES="$WORKSPACE_ROOT/../../.kiro/.cursorrules"

# Ensure personal-context folders exist
mkdir -p "$PERSONAL_CONTEXT"/{core-identity,communication,business,preferences}

echo ""
echo "========================================="
echo -e "${CYAN}Context Engineering OS${NC}"
echo -e "${CYAN}Personalization Wizard${NC}"
echo "========================================="
echo ""
echo "This wizard will help you personalize the system with your:"
echo "  • Professional background"
echo "  • Communication style"
echo "  • Business information"
echo "  • Working preferences"
echo ""
echo "Estimated time: 15-30 minutes"
echo ""
read -p "Press Enter to begin..."
echo ""

# Variables to collect
NAME=""
ROLE=""
BUSINESS=""
INDUSTRY=""
EXPERTISE=""
VOICE_TONE=""
VOICE_STYLE=""
HUMOR_LEVEL=""
METHODOLOGY=""
TARGET_AUDIENCE=""
WORKING_STYLE=""
DECISION_STYLE=""

# Helper function for input
ask() {
    local prompt="$1"
    local var_name="$2"
    local default="${3:-}"
    
    if [ -n "$default" ]; then
        read -p "$(echo -e ${BLUE}$prompt${NC}) [$default]: " response
        response="${response:-$default}"
    else
        read -p "$(echo -e ${BLUE}$prompt${NC}): " response
    fi
    
    eval "$var_name='$response'"
}

# Helper function for multiline input
ask_multiline() {
    local prompt="$1"
    local var_name="$2"
    
    echo -e "${BLUE}$prompt${NC}"
    echo "(Enter text, then type 'END' on a new line when done)"
    
    local content=""
    while IFS= read -r line; do
        if [ "$line" = "END" ]; then
            break
        fi
        content="$content$line"$'\n'
    done
    
    eval "$var_name='$content'"
}

# Section 1: Core Identity
echo "========================================="
echo -e "${MAGENTA}Section 1: Core Identity${NC}"
echo "========================================="
echo ""

ask "What's your full name?" NAME
ask "What's your professional role/title?" ROLE "Consultant"
ask "What's your business/company name?" BUSINESS
ask "What industry are you in?" INDUSTRY "B2B SaaS"
ask "What are your main areas of expertise? (comma-separated)" EXPERTISE "Sales, Marketing"

echo ""
echo -e "${GREEN}✓ Core identity captured${NC}"
echo ""

# Section 2: Communication Style
echo "========================================="
echo -e "${MAGENTA}Section 2: Communication Style${NC}"
echo "========================================="
echo ""

echo "How would you describe your communication tone?"
echo "  1) Professional and formal"
echo "  2) Professional but conversational"
echo "  3) Casual and friendly"
echo "  4) Bold and direct"
read -p "Choose (1-4): " tone_choice

case $tone_choice in
    1) VOICE_TONE="professional-formal" ;;
    2) VOICE_TONE="professional-conversational" ;;
    3) VOICE_TONE="casual-friendly" ;;
    4) VOICE_TONE="bold-direct" ;;
    *) VOICE_TONE="professional-conversational" ;;
esac

echo ""
echo "How would you describe your writing style?"
echo "  1) Concise and to-the-point"
echo "  2) Detailed and thorough"
echo "  3) Story-driven and narrative"
echo "  4) Data-driven and analytical"
read -p "Choose (1-4): " style_choice

case $style_choice in
    1) VOICE_STYLE="concise" ;;
    2) VOICE_STYLE="detailed" ;;
    3) VOICE_STYLE="narrative" ;;
    4) VOICE_STYLE="analytical" ;;
    *) VOICE_STYLE="concise" ;;
esac

echo ""
echo "How much humor do you use?"
echo "  1) None - strictly professional"
echo "  2) Occasional - when appropriate"
echo "  3) Frequent - part of my brand"
read -p "Choose (1-3): " humor_choice

case $humor_choice in
    1) HUMOR_LEVEL="none" ;;
    2) HUMOR_LEVEL="occasional" ;;
    3) HUMOR_LEVEL="frequent" ;;
    *) HUMOR_LEVEL="occasional" ;;
esac

echo ""
echo -e "${GREEN}✓ Communication style captured${NC}"
echo ""

# Section 3: Business Information
echo "========================================="
echo -e "${MAGENTA}Section 3: Business Information${NC}"
echo "========================================="
echo ""

ask "What's your business methodology or framework?" METHODOLOGY "Pipeline Rebel"
ask "Who is your target audience?" TARGET_AUDIENCE "B2B Sales Leaders"

echo ""
echo "What services/products do you offer? (brief description)"
ask_multiline "" OFFERINGS

echo ""
echo -e "${GREEN}✓ Business information captured${NC}"
echo ""

# Section 4: Working Preferences
echo "========================================="
echo -e "${MAGENTA}Section 4: Working Preferences${NC}"
echo "========================================="
echo ""

echo "What's your working style?"
echo "  1) Deep focus - long uninterrupted blocks"
echo "  2) Iterative - short bursts with breaks"
echo "  3) Collaborative - work with others"
echo "  4) Flexible - adapt to the situation"
read -p "Choose (1-4): " work_choice

case $work_choice in
    1) WORKING_STYLE="deep-focus" ;;
    2) WORKING_STYLE="iterative" ;;
    3) WORKING_STYLE="collaborative" ;;
    4) WORKING_STYLE="flexible" ;;
    *) WORKING_STYLE="flexible" ;;
esac

echo ""
echo "How do you make decisions?"
echo "  1) Data-driven - need all the facts"
echo "  2) Intuition-driven - trust my gut"
echo "  3) Consensus-driven - seek input"
echo "  4) Balanced - mix of data and intuition"
read -p "Choose (1-4): " decision_choice

case $decision_choice in
    1) DECISION_STYLE="data-driven" ;;
    2) DECISION_STYLE="intuition-driven" ;;
    3) DECISION_STYLE="consensus-driven" ;;
    4) DECISION_STYLE="balanced" ;;
    *) DECISION_STYLE="balanced" ;;
esac

echo ""
echo -e "${GREEN}✓ Working preferences captured${NC}"
echo ""

# Summary
echo "========================================="
echo -e "${CYAN}Summary${NC}"
echo "========================================="
echo ""
echo "Name: $NAME"
echo "Role: $ROLE"
echo "Business: $BUSINESS"
echo "Industry: $INDUSTRY"
echo "Expertise: $EXPERTISE"
echo "Voice Tone: $VOICE_TONE"
echo "Voice Style: $VOICE_STYLE"
echo "Humor Level: $HUMOR_LEVEL"
echo "Methodology: $METHODOLOGY"
echo "Target Audience: $TARGET_AUDIENCE"
echo "Working Style: $WORKING_STYLE"
echo "Decision Style: $DECISION_STYLE"
echo ""
read -p "Does this look correct? (y/n): " confirm

if [[ ! $confirm =~ ^[Yy]$ ]]; then
    echo ""
    echo "Personalization cancelled. Run the wizard again to start over."
    exit 0
fi

echo ""
echo "========================================="
echo -e "${CYAN}Generating Documents...${NC}"
echo "========================================="
echo ""

# Generate professional-journey.md
echo -e "${BLUE}[1/5] Creating professional-journey.md...${NC}"
cat > "$PERSONAL_CONTEXT/core-identity/professional-journey.md" << EOF
---
type: personal-context
category: core-identity
status: active
created: $(date +"%Y-%m-%d %H:%M")
updated: $(date +"%Y-%m-%d %H:%M")
tags: [professional-journey, background, expertise]
---

# Professional Journey

**Name:** $NAME
**Role:** $ROLE
**Industry:** $INDUSTRY

---

## Overview

I am $NAME, a $ROLE specializing in $EXPERTISE within the $INDUSTRY industry.

---

## Areas of Expertise

$(echo "$EXPERTISE" | tr ',' '\n' | sed 's/^/- /')

---

## Current Focus

Working with $TARGET_AUDIENCE to help them achieve their goals through $METHODOLOGY.

---

## Professional Background

[Add your professional background here - education, career milestones, achievements]

---

## What I'm Known For

[Add what you're known for - your unique value proposition, signature approaches]

---

## Future Vision

[Add your future vision - where you're heading, what you're building toward]

---

**Note:** This document was generated by the personalization wizard. Expand it with more details about your journey.
EOF

echo -e "${GREEN}✓ professional-journey.md created${NC}"

# Generate brand-voice.md
echo -e "${BLUE}[2/5] Creating brand-voice.md...${NC}"
cat > "$PERSONAL_CONTEXT/communication/brand-voice.md" << EOF
---
type: personal-context
category: communication
status: active
created: $(date +"%Y-%m-%d %H:%M")
updated: $(date +"%Y-%m-%d %H:%M")
tags: [brand-voice, communication, style]
---

# Brand Voice

**Tone:** $VOICE_TONE
**Style:** $VOICE_STYLE
**Humor:** $HUMOR_LEVEL

---

## Voice Characteristics

My communication style is **$VOICE_TONE** with a **$VOICE_STYLE** approach.

### Tone Guidelines

- Primary tone: $VOICE_TONE
- Writing style: $VOICE_STYLE
- Humor level: $HUMOR_LEVEL

### Do's
- Be authentic and genuine
- Use clear, direct language
- Focus on value and outcomes
- Maintain consistency

### Don'ts
- Don't use jargon unnecessarily
- Don't be overly formal or stiff
- Don't make claims without evidence
- Don't copy others' voices

---

## Language Patterns

[Add your common phrases, words you use often, signature expressions]

---

## Examples

[Add 3-5 examples of your writing that exemplify your voice]

---

**Note:** This document was generated by the personalization wizard. Add examples and refine your voice guidelines.
EOF

echo -e "${GREEN}✓ brand-voice.md created${NC}"

# Generate methodology.md
echo -e "${BLUE}[3/5] Creating methodology.md...${NC}"
cat > "$PERSONAL_CONTEXT/business/methodology.md" << EOF
---
type: personal-context
category: business
status: active
created: $(date +"%Y-%m-%d %H:%M")
updated: $(date +"%Y-%m-%d %H:%M")
tags: [methodology, framework, business]
---

# Business Methodology

**Framework:** $METHODOLOGY
**Target Audience:** $TARGET_AUDIENCE

---

## Overview

My approach is based on the **$METHODOLOGY** methodology, designed specifically for $TARGET_AUDIENCE.

---

## Core Principles

[Add your core principles - the fundamental beliefs that guide your work]

---

## Framework

[Add your framework - the systematic approach you use]

---

## Services/Offerings

$OFFERINGS

---

## Success Metrics

[Add how you measure success - KPIs, outcomes, results]

---

## Case Studies

[Add client success stories and case studies]

---

**Note:** This document was generated by the personalization wizard. Expand with your full methodology details.
EOF

echo -e "${GREEN}✓ methodology.md created${NC}"

# Generate working-style.md
echo -e "${BLUE}[4/5] Creating working-style.md...${NC}"
cat > "$PERSONAL_CONTEXT/preferences/working-style.md" << EOF
---
type: personal-context
category: preferences
status: active
created: $(date +"%Y-%m-%d %H:%M")
updated: $(date +"%Y-%m-%d %H:%M")
tags: [working-style, preferences, productivity]
---

# Working Style

**Working Style:** $WORKING_STYLE
**Decision Style:** $DECISION_STYLE

---

## Overview

I work best in a **$WORKING_STYLE** environment and make decisions using a **$DECISION_STYLE** approach.

---

## Working Preferences

- **Style:** $WORKING_STYLE
- **Decision-making:** $DECISION_STYLE

### Optimal Conditions

[Add when you work best - time of day, environment, conditions]

### Productivity Strategies

[Add your productivity strategies - how you stay focused and effective]

---

## Decision-Making Framework

My decision-making is **$DECISION_STYLE**.

[Add your decision-making process - how you evaluate options, make choices]

---

## Communication Preferences

[Add how you prefer to communicate - email, calls, meetings, async]

---

## Energy Management

[Add how you manage your energy - breaks, routines, recharge activities]

---

**Note:** This document was generated by the personalization wizard. Add more details about your working style.
EOF

echo -e "${GREEN}✓ working-style.md created${NC}"

# Update .cursorrules
echo -e "${BLUE}[5/5] Updating .cursorrules...${NC}"

# Add personalization section to .cursorrules
if [ -f "$CURSORRULES" ]; then
    # Backup original
    cp "$CURSORRULES" "$CURSORRULES.backup"
    
    # Add personalization block at the end
    cat >> "$CURSORRULES" << EOF

# ============================================
# PERSONALIZATION
# ============================================
# Generated by personalization wizard: $(date +%Y-%m-%d)

## User Information
- Name: $NAME
- Role: $ROLE
- Business: $BUSINESS
- Industry: $INDUSTRY

## Communication Style
- Tone: $VOICE_TONE
- Style: $VOICE_STYLE
- Humor: $HUMOR_LEVEL

## Business Context
- Methodology: $METHODOLOGY
- Target Audience: $TARGET_AUDIENCE

## Working Preferences
- Working Style: $WORKING_STYLE
- Decision Style: $DECISION_STYLE

## Personal Context Documents
Always reference these documents for personalized responses:
- professional-journey.md
- brand-voice.md
- methodology.md
- working-style.md

EOF

    echo -e "${GREEN}✓ .cursorrules updated${NC}"
else
    echo -e "${YELLOW}⚠ .cursorrules not found, skipping update${NC}"
fi

echo ""
echo "========================================="
echo -e "${GREEN}✓ Personalization Complete!${NC}"
echo "========================================="
echo ""
echo "Created documents:"
echo "  • personal-context/core-identity/professional-journey.md"
echo "  • personal-context/communication/brand-voice.md"
echo "  • personal-context/business/methodology.md"
echo "  • personal-context/preferences/working-style.md"
echo "  • Updated .cursorrules"
echo ""
echo "Next steps:"
echo "  1. Review and expand the generated documents"
echo "  2. Add examples and details"
echo "  3. Run validation: ./scripts/validate-frontmatter.sh personal-context/"
echo "  4. Backup changes: ./scripts/auto-backup.sh"
echo ""
echo "The system is now personalized with your information!"
echo ""

exit 0
