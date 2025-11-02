#!/bin/bash
# personalize-enhanced.sh - Enhanced Interactive personalization wizard
# Version: 2.0.0
# Created: 2025-01-09
# 
# Enhancements:
# - Skip functionality (any question, any section)
# - Progress tracking (percentage, completion status)
# - Progress report generation (PERSONALIZATION-PROGRESS.md)
# - Todo list generation (prioritized action items)
# - Re-run support (update mode, preserves existing data)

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
PROGRESS_FILE="$PERSONAL_CONTEXT/PERSONALIZATION-PROGRESS.md"

# Ensure personal-context folders exist
mkdir -p "$PERSONAL_CONTEXT"/{core-identity,communication,business,preferences}

# Progress tracking variables
SECTIONS_COMPLETE=0
SECTIONS_TOTAL=4
FIELDS_COMPLETE=0
FIELDS_TOTAL=12

# Section completion flags
SECTION_1_COMPLETE=false
SECTION_2_COMPLETE=false
SECTION_3_COMPLETE=false
SECTION_4_COMPLETE=false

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
OFFERINGS=""
WORKING_STYLE=""
DECISION_STYLE=""

# Update mode flag
UPDATE_MODE=false

# Function to load existing values
load_existing_values() {
    if [ -f "$PERSONAL_CONTEXT/core-identity/professional-journey.md" ]; then
        NAME=$(grep "^**Name:**" "$PERSONAL_CONTEXT/core-identity/professional-journey.md" | sed 's/\*\*Name:\*\* //' || echo "")
        ROLE=$(grep "^**Role:**" "$PERSONAL_CONTEXT/core-identity/professional-journey.md" | sed 's/\*\*Role:\*\* //' || echo "")
        INDUSTRY=$(grep "^**Industry:**" "$PERSONAL_CONTEXT/core-identity/professional-journey.md" | sed 's/\*\*Industry:\*\* //' || echo "")
    fi
    
    if [ -f "$PERSONAL_CONTEXT/communication/brand-voice.md" ]; then
        VOICE_TONE=$(grep "^**Tone:**" "$PERSONAL_CONTEXT/communication/brand-voice.md" | sed 's/\*\*Tone:\*\* //' || echo "")
        VOICE_STYLE=$(grep "^**Style:**" "$PERSONAL_CONTEXT/communication/brand-voice.md" | sed 's/\*\*Style:\*\* //' || echo "")
        HUMOR_LEVEL=$(grep "^**Humor:**" "$PERSONAL_CONTEXT/communication/brand-voice.md" | sed 's/\*\*Humor:\*\* //' || echo "")
    fi
    
    if [ -f "$PERSONAL_CONTEXT/business/methodology.md" ]; then
        METHODOLOGY=$(grep "^**Framework:**" "$PERSONAL_CONTEXT/business/methodology.md" | sed 's/\*\*Framework:\*\* //' || echo "")
        TARGET_AUDIENCE=$(grep "^**Target Audience:**" "$PERSONAL_CONTEXT/business/methodology.md" | sed 's/\*\*Target Audience:\*\* //' || echo "")
    fi
    
    if [ -f "$PERSONAL_CONTEXT/preferences/working-style.md" ]; then
        WORKING_STYLE=$(grep "^**Working Style:**" "$PERSONAL_CONTEXT/preferences/working-style.md" | sed 's/\*\*Working Style:\*\* //' || echo "")
        DECISION_STYLE=$(grep "^**Decision Style:**" "$PERSONAL_CONTEXT/preferences/working-style.md" | sed 's/\*\*Decision Style:\*\* //' || echo "")
    fi
}

# Enhanced ask function with skip support
ask() {
    local prompt="$1"
    local var_name="$2"
    local default="${3:-}"
    local current_value="${!var_name}"
    
    # Show current value if in update mode
    if [ "$UPDATE_MODE" = true ] && [ -n "$current_value" ]; then
        prompt="$prompt (current: $current_value, or 'skip' to keep)"
    else
        prompt="$prompt (or 'skip' to skip)"
    fi
    
    if [ -n "$default" ]; then
        read -p "$(echo -e ${BLUE}$prompt${NC}) [$default]: " response
        response="${response:-$default}"
    else
        read -p "$(echo -e ${BLUE}$prompt${NC}): " response
    fi
    
    # Handle skip
    if [[ "$response" =~ ^[Ss]kip$ ]]; then
        if [ "$UPDATE_MODE" = true ] && [ -n "$current_value" ]; then
            echo -e "${YELLOW}⊘ Keeping current value: $current_value${NC}"
            response="$current_value"
        else
            echo -e "${YELLOW}⊘ Skipped${NC}"
            response=""
        fi
    fi
    
    eval "$var_name='$response'"
    
    # Track completion
    if [ -n "$response" ]; then
        ((FIELDS_COMPLETE++))
    fi
}

# Function to ask if user wants to complete a section
ask_section() {
    local section_name="$1"
    local section_num="$2"
    
    echo ""
    read -p "Complete $section_name now? (y/n/skip) [y]: " section_choice
    section_choice="${section_choice:-y}"
    
    if [[ $section_choice =~ ^[Ss]kip$ ]] || [[ $section_choice =~ ^[Nn]$ ]]; then
        echo -e "${YELLOW}⊘ Section skipped - you can complete it later by running this script again${NC}"
        return 1
    fi
    return 0
}

# Calculate completion percentage
calculate_completion() {
    COMPLETION_PCT=$((FIELDS_COMPLETE * 100 / FIELDS_TOTAL))
}

echo ""
echo "========================================="
echo -e "${CYAN}Context Engineering OS${NC}"
echo -e "${CYAN}Personalization Wizard v2.0${NC}"
echo "========================================="
echo ""

# Check for existing personalization
if [ -f "$PROGRESS_FILE" ]; then
    echo -e "${YELLOW}Existing personalization found.${NC}"
    echo ""
    echo "What would you like to do?"
    echo "  1) Update existing personalization (keeps existing data)"
    echo "  2) Start fresh (overwrites everything)"
    echo "  3) Exit"
    read -p "Choose (1-3) [1]: " update_choice
    update_choice="${update_choice:-1}"
    
    case $update_choice in
        1) 
            echo ""
            echo "Loading existing personalization..."
            load_existing_values
            UPDATE_MODE=true
            echo -e "${GREEN}✓ Loaded existing values${NC}"
            echo ""
            ;;
        2)
            echo ""
            echo "Starting fresh personalization..."
            UPDATE_MODE=false
            ;;
        3)
            echo "Exiting..."
            exit 0
            ;;
        *)
            echo "Invalid choice. Exiting..."
            exit 1
            ;;
    esac
fi

echo "This wizard will help you personalize the system with your:"
echo "  • Professional background"
echo "  • Communication style"
echo "  • Business information"
echo "  • Working preferences"
echo ""
echo "You can skip any question or section and complete it later."
echo ""
echo "Estimated time: 15-30 minutes"
echo ""
read -p "Press Enter to begin..."
echo ""

# Section 1: Core Identity
echo "========================================="
echo -e "${MAGENTA}Section 1: Core Identity${NC}"
echo "========================================="

if ask_section "Section 1: Core Identity" 1; then
    echo ""
    ask "What's your full name?" NAME
    ask "What's your professional role/title?" ROLE "Consultant"
    ask "What's your business/company name?" BUSINESS
    ask "What industry are you in?" INDUSTRY "B2B SaaS"
    ask "What are your main areas of expertise? (comma-separated)" EXPERTISE "Sales, Marketing"
    
    SECTION_1_COMPLETE=true
    ((SECTIONS_COMPLETE++))
    echo ""
    echo -e "${GREEN}✓ Core identity captured${NC}"
fi

# Section 2: Communication Style
echo ""
echo "========================================="
echo -e "${MAGENTA}Section 2: Communication Style${NC}"
echo "========================================="

if ask_section "Section 2: Communication Style" 2; then
    echo ""
    echo "How would you describe your communication tone?"
    echo "  1) Professional and formal"
    echo "  2) Professional but conversational"
    echo "  3) Casual and friendly"
    echo "  4) Bold and direct"
    echo "  5) Skip this question"
    read -p "Choose (1-5): " tone_choice
    
    case $tone_choice in
        1) VOICE_TONE="professional-formal"; ((FIELDS_COMPLETE++)) ;;
        2) VOICE_TONE="professional-conversational"; ((FIELDS_COMPLETE++)) ;;
        3) VOICE_TONE="casual-friendly"; ((FIELDS_COMPLETE++)) ;;
        4) VOICE_TONE="bold-direct"; ((FIELDS_COMPLETE++)) ;;
        5) echo -e "${YELLOW}⊘ Skipped${NC}"; VOICE_TONE="" ;;
        *) VOICE_TONE="professional-conversational"; ((FIELDS_COMPLETE++)) ;;
    esac
    
    echo ""
    echo "How would you describe your writing style?"
    echo "  1) Concise and to-the-point"
    echo "  2) Detailed and thorough"
    echo "  3) Story-driven and narrative"
    echo "  4) Data-driven and analytical"
    echo "  5) Skip this question"
    read -p "Choose (1-5): " style_choice
    
    case $style_choice in
        1) VOICE_STYLE="concise"; ((FIELDS_COMPLETE++)) ;;
        2) VOICE_STYLE="detailed"; ((FIELDS_COMPLETE++)) ;;
        3) VOICE_STYLE="narrative"; ((FIELDS_COMPLETE++)) ;;
        4) VOICE_STYLE="analytical"; ((FIELDS_COMPLETE++)) ;;
        5) echo -e "${YELLOW}⊘ Skipped${NC}"; VOICE_STYLE="" ;;
        *) VOICE_STYLE="concise"; ((FIELDS_COMPLETE++)) ;;
    esac
    
    echo ""
    echo "How much humor do you use?"
    echo "  1) None - strictly professional"
    echo "  2) Occasional - when appropriate"
    echo "  3) Frequent - part of my brand"
    echo "  4) Skip this question"
    read -p "Choose (1-4): " humor_choice
    
    case $humor_choice in
        1) HUMOR_LEVEL="none"; ((FIELDS_COMPLETE++)) ;;
        2) HUMOR_LEVEL="occasional"; ((FIELDS_COMPLETE++)) ;;
        3) HUMOR_LEVEL="frequent"; ((FIELDS_COMPLETE++)) ;;
        4) echo -e "${YELLOW}⊘ Skipped${NC}"; HUMOR_LEVEL="" ;;
        *) HUMOR_LEVEL="occasional"; ((FIELDS_COMPLETE++)) ;;
    esac
    
    SECTION_2_COMPLETE=true
    ((SECTIONS_COMPLETE++))
    echo ""
    echo -e "${GREEN}✓ Communication style captured${NC}"
fi

# Section 3: Business Information
echo ""
echo "========================================="
echo -e "${MAGENTA}Section 3: Business Information${NC}"
echo "========================================="

if ask_section "Section 3: Business Information" 3; then
    echo ""
    ask "What's your business methodology or framework?" METHODOLOGY "Pipeline Rebel"
    ask "Who is your target audience?" TARGET_AUDIENCE "B2B Sales Leaders"
    
    echo ""
    echo "What services/products do you offer? (brief description)"
    echo "(Enter text, then type 'END' on a new line, or type 'skip' to skip)"
    
    OFFERINGS=""
    while IFS= read -r line; do
        if [ "$line" = "END" ]; then
            break
        fi
        if [[ "$line" =~ ^[Ss]kip$ ]]; then
            echo -e "${YELLOW}⊘ Skipped${NC}"
            OFFERINGS=""
            break
        fi
        OFFERINGS="$OFFERINGS$line\n"
    done
    
    if [ -n "$OFFERINGS" ]; then
        ((FIELDS_COMPLETE++))
    fi
    
    SECTION_3_COMPLETE=true
    ((SECTIONS_COMPLETE++))
    echo ""
    echo -e "${GREEN}✓ Business information captured${NC}"
fi

# Section 4: Working Preferences
echo ""
echo "========================================="
echo -e "${MAGENTA}Section 4: Working Preferences${NC}"
echo "========================================="

if ask_section "Section 4: Working Preferences" 4; then
    echo ""
    echo "What's your working style?"
    echo "  1) Deep focus - long uninterrupted blocks"
    echo "  2) Iterative - short bursts with breaks"
    echo "  3) Collaborative - work with others"
    echo "  4) Flexible - adapt to the situation"
    echo "  5) Skip this question"
    read -p "Choose (1-5): " work_choice
    
    case $work_choice in
        1) WORKING_STYLE="deep-focus"; ((FIELDS_COMPLETE++)) ;;
        2) WORKING_STYLE="iterative"; ((FIELDS_COMPLETE++)) ;;
        3) WORKING_STYLE="collaborative"; ((FIELDS_COMPLETE++)) ;;
        4) WORKING_STYLE="flexible"; ((FIELDS_COMPLETE++)) ;;
        5) echo -e "${YELLOW}⊘ Skipped${NC}"; WORKING_STYLE="" ;;
        *) WORKING_STYLE="flexible"; ((FIELDS_COMPLETE++)) ;;
    esac
    
    echo ""
    echo "How do you make decisions?"
    echo "  1) Data-driven - need all the facts"
    echo "  2) Intuition-driven - trust my gut"
    echo "  3) Consensus-driven - seek input"
    echo "  4) Balanced - mix of data and intuition"
    echo "  5) Skip this question"
    read -p "Choose (1-5): " decision_choice
    
    case $decision_choice in
        1) DECISION_STYLE="data-driven"; ((FIELDS_COMPLETE++)) ;;
        2) DECISION_STYLE="intuition-driven"; ((FIELDS_COMPLETE++)) ;;
        3) DECISION_STYLE="consensus-driven"; ((FIELDS_COMPLETE++)) ;;
        4) DECISION_STYLE="balanced"; ((FIELDS_COMPLETE++)) ;;
        5) echo -e "${YELLOW}⊘ Skipped${NC}"; DECISION_STYLE="" ;;
        *) DECISION_STYLE="balanced"; ((FIELDS_COMPLETE++)) ;;
    esac
    
    SECTION_4_COMPLETE=true
    ((SECTIONS_COMPLETE++))
    echo ""
    echo -e "${GREEN}✓ Working preferences captured${NC}"
fi

# Calculate completion
calculate_completion

# Summary
echo ""
echo "========================================="
echo -e "${CYAN}Summary${NC}"
echo "========================================="
echo ""
echo "Completion: $COMPLETION_PCT% ($FIELDS_COMPLETE/$FIELDS_TOTAL fields)"
echo ""
echo "Name: $( [ -n "$NAME" ] && echo "$NAME" || echo "${YELLOW}[Not provided]${NC}" )"
echo "Role: $( [ -n "$ROLE" ] && echo "$ROLE" || echo "${YELLOW}[Not provided]${NC}" )"
echo "Business: $( [ -n "$BUSINESS" ] && echo "$BUSINESS" || echo "${YELLOW}[Not provided]${NC}" )"
echo "Industry: $( [ -n "$INDUSTRY" ] && echo "$INDUSTRY" || echo "${YELLOW}[Not provided]${NC}" )"
echo "Expertise: $( [ -n "$EXPERTISE" ] && echo "$EXPERTISE" || echo "${YELLOW}[Not provided]${NC}" )"
echo "Voice Tone: $( [ -n "$VOICE_TONE" ] && echo "$VOICE_TONE" || echo "${YELLOW}[Not provided]${NC}" )"
echo "Voice Style: $( [ -n "$VOICE_STYLE" ] && echo "$VOICE_STYLE" || echo "${YELLOW}[Not provided]${NC}" )"
echo "Humor Level: $( [ -n "$HUMOR_LEVEL" ] && echo "$HUMOR_LEVEL" || echo "${YELLOW}[Not provided]${NC}" )"
echo "Methodology: $( [ -n "$METHODOLOGY" ] && echo "$METHODOLOGY" || echo "${YELLOW}[Not provided]${NC}" )"
echo "Target Audience: $( [ -n "$TARGET_AUDIENCE" ] && echo "$TARGET_AUDIENCE" || echo "${YELLOW}[Not provided]${NC}" )"
echo "Working Style: $( [ -n "$WORKING_STYLE" ] && echo "$WORKING_STYLE" || echo "${YELLOW}[Not provided]${NC}" )"
echo "Decision Style: $( [ -n "$DECISION_STYLE" ] && echo "$DECISION_STYLE" || echo "${YELLOW}[Not provided]${NC}" )"
echo ""
read -p "Save this personalization? (y/n) [y]: " confirm
confirm="${confirm:-y}"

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

# Generate documents (only if we have data)
# [Document generation code continues in next part due to length...]

# Generate professional-journey.md
if [ -n "$NAME" ] || [ -n "$ROLE" ] || [ -n "$INDUSTRY" ] || [ -n "$EXPERTISE" ]; then
    echo -e "${BLUE}[1/5] Creating professional-journey.md...${NC}"
    cat > "$PERSONAL_CONTEXT/core-identity/professional-journey.md" << EOF
---
type: personal-context
category: core-identity
status: $( [ "$SECTION_1_COMPLETE" = true ] && echo "active" || echo "draft" )
created: $(date +"%Y-%m-%d %H:%M")
updated: $(date +"%Y-%m-%d %H:%M")
tags: [professional-journey, background, expertise]
completion: $( [ "$SECTION_1_COMPLETE" = true ] && echo "100%" || echo "partial" )
---

# Professional Journey

**Name:** ${NAME:-[Add your name]}
**Role:** ${ROLE:-[Add your role]}
**Industry:** ${INDUSTRY:-[Add your industry]}

---

## Overview

$( [ -n "$NAME" ] && [ -n "$ROLE" ] && [ -n "$EXPERTISE" ] && [ -n "$INDUSTRY" ] && echo "I am $NAME, a $ROLE specializing in $EXPERTISE within the $INDUSTRY industry." || echo "[Add your professional overview]" )

---

## Areas of Expertise

$(if [ -n "$EXPERTISE" ]; then echo "$EXPERTISE" | tr ',' '\n' | sed 's/^/- /'; else echo "- [Add your areas of expertise]"; fi)

---

## Current Focus

$( [ -n "$TARGET_AUDIENCE" ] && [ -n "$METHODOLOGY" ] && echo "Working with $TARGET_AUDIENCE to help them achieve their goals through $METHODOLOGY." || echo "[Add your current focus]" )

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
else
    echo -e "${YELLOW}⊘ Skipping professional-journey.md (no data provided)${NC}"
fi

# Generate brand-voice.md
if [ -n "$VOICE_TONE" ] || [ -n "$VOICE_STYLE" ] || [ -n "$HUMOR_LEVEL" ]; then
    echo -e "${BLUE}[2/5] Creating brand-voice.md...${NC}"
    cat > "$PERSONAL_CONTEXT/communication/brand-voice.md" << EOF
---
type: personal-context
category: communication
status: $( [ "$SECTION_2_COMPLETE" = true ] && echo "active" || echo "draft" )
created: $(date +"%Y-%m-%d %H:%M")
updated: $(date +"%Y-%m-%d %H:%M")
tags: [brand-voice, communication, style]
completion: $( [ "$SECTION_2_COMPLETE" = true ] && echo "100%" || echo "partial" )
---

# Brand Voice

**Tone:** ${VOICE_TONE:-[Define your tone]}
**Style:** ${VOICE_STYLE:-[Define your style]}
**Humor:** ${HUMOR_LEVEL:-[Define humor level]}

---

## Voice Characteristics

$( [ -n "$VOICE_TONE" ] && [ -n "$VOICE_STYLE" ] && echo "My communication style is **$VOICE_TONE** with a **$VOICE_STYLE** approach." || echo "[Define your voice characteristics]" )

### Tone Guidelines

- Primary tone: ${VOICE_TONE:-[Define tone]}
- Writing style: ${VOICE_STYLE:-[Define style]}
- Humor level: ${HUMOR_LEVEL:-[Define humor level]}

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
else
    echo -e "${YELLOW}⊘ Skipping brand-voice.md (no data provided)${NC}"
fi

# Generate methodology.md
if [ -n "$METHODOLOGY" ] || [ -n "$TARGET_AUDIENCE" ] || [ -n "$OFFERINGS" ]; then
    echo -e "${BLUE}[3/5] Creating methodology.md...${NC}"
    cat > "$PERSONAL_CONTEXT/business/methodology.md" << EOF
---
type: personal-context
category: business
status: $( [ "$SECTION_3_COMPLETE" = true ] && echo "active" || echo "draft" )
created: $(date +"%Y-%m-%d %H:%M")
updated: $(date +"%Y-%m-%d %H:%M")
tags: [methodology, framework, business]
completion: $( [ "$SECTION_3_COMPLETE" = true ] && echo "100%" || echo "partial" )
---

# Business Methodology

**Framework:** ${METHODOLOGY:-[Define your framework]}
**Target Audience:** ${TARGET_AUDIENCE:-[Define your target audience]}

---

## Overview

$( [ -n "$METHODOLOGY" ] && [ -n "$TARGET_AUDIENCE" ] && echo "My approach is based on the **$METHODOLOGY** methodology, designed specifically for $TARGET_AUDIENCE." || echo "[Add your methodology overview]" )

---

## Core Principles

[Add your core principles - the fundamental beliefs that guide your work]

---

## Framework

[Add your framework - the systematic approach you use]

---

## Services/Offerings

$( [ -n "$OFFERINGS" ] && echo -e "$OFFERINGS" || echo "[Add your services/offerings]" )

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
else
    echo -e "${YELLOW}⊘ Skipping methodology.md (no data provided)${NC}"
fi

# Generate working-style.md
if [ -n "$WORKING_STYLE" ] || [ -n "$DECISION_STYLE" ]; then
    echo -e "${BLUE}[4/5] Creating working-style.md...${NC}"
    cat > "$PERSONAL_CONTEXT/preferences/working-style.md" << EOF
---
type: personal-context
category: preferences
status: $( [ "$SECTION_4_COMPLETE" = true ] && echo "active" || echo "draft" )
created: $(date +"%Y-%m-%d %H:%M")
updated: $(date +"%Y-%m-%d %H:%M")
tags: [working-style, preferences, productivity]
completion: $( [ "$SECTION_4_COMPLETE" = true ] && echo "100%" || echo "partial" )
---

# Working Style

**Working Style:** ${WORKING_STYLE:-[Define your working style]}
**Decision Style:** ${DECISION_STYLE:-[Define your decision style]}

---

## Overview

$( [ -n "$WORKING_STYLE" ] && [ -n "$DECISION_STYLE" ] && echo "I work best in a **$WORKING_STYLE** environment and make decisions using a **$DECISION_STYLE** approach." || echo "[Add your working style overview]" )

---

## Working Preferences

- **Style:** ${WORKING_STYLE:-[Define style]}
- **Decision-making:** ${DECISION_STYLE:-[Define decision-making]}

### Optimal Conditions

[Add when you work best - time of day, environment, conditions]

### Productivity Strategies

[Add your productivity strategies - how you stay focused and effective]

---

## Decision-Making Framework

$( [ -n "$DECISION_STYLE" ] && echo "My decision-making is **$DECISION_STYLE**." || echo "[Define your decision-making framework]" )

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
else
    echo -e "${YELLOW}⊘ Skipping working-style.md (no data provided)${NC}"
fi

# Update .cursorrules
echo -e "${BLUE}[5/5] Updating .cursorrules...${NC}"

if [ -f "$CURSORRULES" ]; then
    # Backup original
    cp "$CURSORRULES" "$CURSORRULES.backup"
    
    # Remove old personalization section if exists
    if grep -q "# PERSONALIZATION" "$CURSORRULES"; then
        sed -i.tmp '/# ============================================/,/^$/d' "$CURSORRULES"
        rm -f "$CURSORRULES.tmp"
    fi
    
    # Add personalization block at the end
    cat >> "$CURSORRULES" << EOF

# ============================================
# PERSONALIZATION
# ============================================
# Generated by personalization wizard: $(date +%Y-%m-%d)
# Completion: $COMPLETION_PCT%

## User Information
- Name: ${NAME:-[Not provided]}
- Role: ${ROLE:-[Not provided]}
- Business: ${BUSINESS:-[Not provided]}
- Industry: ${INDUSTRY:-[Not provided]}

## Communication Style
- Tone: ${VOICE_TONE:-[Not provided]}
- Style: ${VOICE_STYLE:-[Not provided]}
- Humor: ${HUMOR_LEVEL:-[Not provided]}

## Business Context
- Methodology: ${METHODOLOGY:-[Not provided]}
- Target Audience: ${TARGET_AUDIENCE:-[Not provided]}

## Working Preferences
- Working Style: ${WORKING_STYLE:-[Not provided]}
- Decision Style: ${DECISION_STYLE:-[Not provided]}

## Personal Context Documents
Always reference these documents for personalized responses:
- professional-journey.md (status: $( [ "$SECTION_1_COMPLETE" = true ] && echo "complete" || echo "partial" ))
- brand-voice.md (status: $( [ "$SECTION_2_COMPLETE" = true ] && echo "complete" || echo "partial" ))
- methodology.md (status: $( [ "$SECTION_3_COMPLETE" = true ] && echo "complete" || echo "partial" ))
- working-style.md (status: $( [ "$SECTION_4_COMPLETE" = true ] && echo "complete" || echo "partial" ))

EOF

    echo -e "${GREEN}✓ .cursorrules updated${NC}"
else
    echo -e "${YELLOW}⚠ .cursorrules not found, skipping update${NC}"
fi

# Generate progress report
echo ""
echo -e "${BLUE}Generating progress report...${NC}"

cat > "$PROGRESS_FILE" << EOF
# Personalization Progress Report

**Date:** $(date +%Y-%m-%d)
**Overall Completion:** $COMPLETION_PCT% ($FIELDS_COMPLETE/$FIELDS_TOTAL fields)
**Sections Complete:** $SECTIONS_COMPLETE/$SECTIONS_TOTAL

---

## Section Status

### Section 1: Core Identity - $( [ "$SECTION_1_COMPLETE" = true ] && echo "✓ COMPLETE" || echo "⊘ INCOMPLETE" )

**Fields:**
- Name: $( [ -n "$NAME" ] && echo "✓ $NAME" || echo "⊘ Not provided" )
- Role: $( [ -n "$ROLE" ] && echo "✓ $ROLE" || echo "⊘ Not provided" )
- Business: $( [ -n "$BUSINESS" ] && echo "✓ $BUSINESS" || echo "⊘ Not provided" )
- Industry: $( [ -n "$INDUSTRY" ] && echo "✓ $INDUSTRY" || echo "⊘ Not provided" )
- Expertise: $( [ -n "$EXPERTISE" ] && echo "✓ $EXPERTISE" || echo "⊘ Not provided" )

### Section 2: Communication Style - $( [ "$SECTION_2_COMPLETE" = true ] && echo "✓ COMPLETE" || echo "⊘ INCOMPLETE" )

**Fields:**
- Voice Tone: $( [ -n "$VOICE_TONE" ] && echo "✓ $VOICE_TONE" || echo "⊘ Not provided" )
- Voice Style: $( [ -n "$VOICE_STYLE" ] && echo "✓ $VOICE_STYLE" || echo "⊘ Not provided" )
- Humor Level: $( [ -n "$HUMOR_LEVEL" ] && echo "✓ $HUMOR_LEVEL" || echo "⊘ Not provided" )

### Section 3: Business Information - $( [ "$SECTION_3_COMPLETE" = true ] && echo "✓ COMPLETE" || echo "⊘ INCOMPLETE" )

**Fields:**
- Methodology: $( [ -n "$METHODOLOGY" ] && echo "✓ $METHODOLOGY" || echo "⊘ Not provided" )
- Target Audience: $( [ -n "$TARGET_AUDIENCE" ] && echo "✓ $TARGET_AUDIENCE" || echo "⊘ Not provided" )
- Offerings: $( [ -n "$OFFERINGS" ] && echo "✓ Provided" || echo "⊘ Not provided" )

### Section 4: Working Preferences - $( [ "$SECTION_4_COMPLETE" = true ] && echo "✓ COMPLETE" || echo "⊘ INCOMPLETE" )

**Fields:**
- Working Style: $( [ -n "$WORKING_STYLE" ] && echo "✓ $WORKING_STYLE" || echo "⊘ Not provided" )
- Decision Style: $( [ -n "$DECISION_STYLE" ] && echo "✓ $DECISION_STYLE" || echo "⊘ Not provided" )

---

## Documents Generated

- $( [ -f "$PERSONAL_CONTEXT/core-identity/professional-journey.md" ] && echo "✓" || echo "⊘" ) professional-journey.md
- $( [ -f "$PERSONAL_CONTEXT/communication/brand-voice.md" ] && echo "✓" || echo "⊘" ) brand-voice.md
- $( [ -f "$PERSONAL_CONTEXT/business/methodology.md" ] && echo "✓" || echo "⊘" ) methodology.md
- $( [ -f "$PERSONAL_CONTEXT/preferences/working-style.md" ] && echo "✓" || echo "⊘" ) working-style.md

---

## TODO: Complete Personalization

### HIGH PRIORITY (Required for full functionality)

EOF

# Add missing required fields to todo list
if [ -z "$NAME" ]; then
    echo "- [ ] Add your name to professional-journey.md" >> "$PROGRESS_FILE"
fi

if [ -z "$ROLE" ]; then
    echo "- [ ] Add your professional role to professional-journey.md" >> "$PROGRESS_FILE"
fi

if [ -z "$VOICE_TONE" ]; then
    echo "- [ ] Define your communication tone in brand-voice.md" >> "$PROGRESS_FILE"
fi

if [ -z "$VOICE_STYLE" ]; then
    echo "- [ ] Define your writing style in brand-voice.md" >> "$PROGRESS_FILE"
fi

if [ -z "$METHODOLOGY" ]; then
    echo "- [ ] Document your business methodology in methodology.md" >> "$PROGRESS_FILE"
fi

if [ -z "$TARGET_AUDIENCE" ]; then
    echo "- [ ] Define your target audience in methodology.md" >> "$PROGRESS_FILE"
fi

cat >> "$PROGRESS_FILE" << EOF

### MEDIUM PRIORITY (Enhances AI responses)

- [ ] Add language patterns to brand-voice.md
- [ ] Add writing examples to brand-voice.md
- [ ] Expand professional background in professional-journey.md
- [ ] Add core principles to methodology.md
- [ ] Document decision-making framework in working-style.md
- [ ] Add services/offerings details to methodology.md

### LOW PRIORITY (Nice to have)

- [ ] Add future vision to professional-journey.md
- [ ] Add case studies to methodology.md
- [ ] Add energy management strategies to working-style.md
- [ ] Add communication preferences to working-style.md
- [ ] Add optimal working conditions to working-style.md

---

## How to Continue

Run \`./scripts/personalize-enhanced.sh\` again to update any skipped sections.

Or manually edit the documents in \`personal-context/\`.

---

**Last Updated:** $(date +%Y-%m-%d %H:%M:%S)
EOF

echo -e "${GREEN}✓ Progress report generated${NC}"

# Final summary
echo ""
echo "========================================="
echo -e "${GREEN}✓ Personalization Complete!${NC}"
echo "========================================="
echo ""
echo "Completion: $COMPLETION_PCT% ($FIELDS_COMPLETE/$FIELDS_TOTAL fields)"
echo "Sections: $SECTIONS_COMPLETE/$SECTIONS_TOTAL complete"
echo ""
echo "Created/Updated documents:"
[ -f "$PERSONAL_CONTEXT/core-identity/professional-journey.md" ] && echo "  ✓ personal-context/core-identity/professional-journey.md"
[ -f "$PERSONAL_CONTEXT/communication/brand-voice.md" ] && echo "  ✓ personal-context/communication/brand-voice.md"
[ -f "$PERSONAL_CONTEXT/business/methodology.md" ] && echo "  ✓ personal-context/business/methodology.md"
[ -f "$PERSONAL_CONTEXT/preferences/working-style.md" ] && echo "  ✓ personal-context/preferences/working-style.md"
echo "  ✓ personal-context/PERSONALIZATION-PROGRESS.md"
[ -f "$CURSORRULES" ] && echo "  ✓ .cursorrules updated"
echo ""

if [ $COMPLETION_PCT -lt 100 ]; then
    echo -e "${YELLOW}Note: Personalization is $COMPLETION_PCT% complete.${NC}"
    echo ""
    echo "To complete:"
    echo "  1. Review PERSONALIZATION-PROGRESS.md for todo list"
    echo "  2. Run this script again to update skipped sections"
    echo "  3. Or manually edit documents in personal-context/"
    echo ""
fi

echo "Next steps:"
echo "  1. Review and expand the generated documents"
echo "  2. Check PERSONALIZATION-PROGRESS.md for todo list"
echo "  3. Run validation: ./scripts/validate-frontmatter.sh personal-context/"
echo "  4. Backup changes: ./scripts/auto-backup.sh"
echo ""
echo "The system is now personalized with your information!"
echo ""

exit 0
