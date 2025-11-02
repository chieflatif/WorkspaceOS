#!/bin/bash
# route-file.sh - Interactive file location router using file-organization.mdc decision tree
# Usage: ./scripts/route-file.sh "description of file"

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Check arguments
if [ $# -lt 1 ]; then
    echo -e "${YELLOW}Usage: ./scripts/route-file.sh 'description of file'${NC}"
    echo "Example: ./scripts/route-file.sh 'research findings on AI agents'"
    exit 1
fi

DESCRIPTION="$1"

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${BLUE}FILE LOCATION ROUTER${NC}"
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo "File description: $DESCRIPTION"
echo ""

# Q1: Client-facing deliverable?
echo ""
echo -e "${BLUE}Q2: Is this client-facing deliverable output?${NC}"
echo "    (blog posts, emails, proposals, presentations)"
read -p "   (Y/n): " q2

if [[ "$q2" =~ ^[Yy]$ ]]; then
    echo ""
    echo "What type of deliverable?"
    echo "  1) Blog post"
    echo "  2) Email"
    echo "  3) Proposal"
    echo "  4) Presentation"
    echo "  5) Case study"
    echo "  6) Other"
    read -p "Choose (1-6): " deliverable_type
    
    case $deliverable_type in
        1) LOCATION="/assets/blog-posts/" ;;
        2) LOCATION="/assets/emails/" ;;
        3) LOCATION="/assets/proposals/" ;;
        4) LOCATION="/assets/presentations/" ;;
        5) LOCATION="/assets/case-studies/" ;;
        6) LOCATION="/assets/" ;;
        *) LOCATION="/assets/" ;;
    esac
    
    REASON="Client-facing deliverable"
    
    echo ""
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}📁 Recommended location: $LOCATION${NC}"
    echo -e "${GREEN}📝 Reason: $REASON${NC}"
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    exit 0
fi

# Q2: Operational workflow?
echo ""
echo -e "${BLUE}Q2: Is this an operational workflow (how system processes things)?${NC}"
echo "    (Examples: transcript classification, coaching call asset generation)"
read -p "   (Y/n): " q2_workflow

if [[ "$q2_workflow" =~ ^[Yy]$ ]]; then
    LOCATION="/workflows/"
    REASON="Operational workflow for context orchestration"
    
    echo ""
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}📁 Recommended location: $LOCATION${NC}"
    echo -e "${GREEN}📝 Reason: $REASON${NC}"
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    exit 0
fi

# Q3: Template or standard format?
echo ""
echo -e "${BLUE}Q3: Is this a template or standard format?${NC}"
echo "    (Examples: exec summary template, LinkedIn carousel template)"
read -p "   (Y/n): " q3_template

if [[ "$q3_template" =~ ^[Yy]$ ]]; then
    LOCATION="/templates/"
    REASON="Reusable template or standard format"
    
    echo ""
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}📁 Recommended location: $LOCATION${NC}"
    echo -e "${GREEN}📝 Reason: $REASON${NC}"
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    exit 0
fi

# Q4: Client or prospect work?
echo ""
echo -e "${BLUE}Q4: Is this client or prospect work?${NC}"
read -p "   (Y/n): " q4_client

if [[ "$q4_client" =~ ^[Yy]$ ]]; then
    echo ""
    echo "What type?"
    echo "  1) Coaching client (active)"
    echo "  2) B2B client (active)"
    echo "  3) Coaching prospect"
    echo "  4) B2B prospect"
    read -p "Choose (1-4): " client_type
    
    case $client_type in
        1) LOCATION="/clients/coaching/[client-name]/" ;;
        2) LOCATION="/clients/b2b/[client-name]/" ;;
        3) LOCATION="/clients/coaching/prospects/[name]/" ;;
        4) LOCATION="/clients/b2b/prospects/[name]/" ;;
        *) LOCATION="/clients/" ;;
    esac
    
    REASON="Client or prospect work"
    
    echo ""
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}📁 Recommended location: $LOCATION${NC}"
    echo -e "${GREEN}📝 Reason: $REASON${NC}"
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    exit 0
fi

# Q5: Part of a body of work?
echo ""
echo -e "${BLUE}Q5: Is this part of a body of work (research, project work)?${NC}"
read -p "   (Y/n): " q3

if [[ "$q3" =~ ^[Yy]$ ]]; then
    echo ""
    read -p "Which project? " project_name
    read -p "Which topic/work area? " topic_name
    
    LOCATION="/projects/active/$project_name/$topic_name/"
    REASON="Part of body of work: $project_name/$topic_name"
    
    echo ""
    echo -e "${YELLOW}💡 Recommended subfolder structure:${NC}"
    echo "   - DELIVERABLES/"
    echo "   - SUPPORTING-MATERIALS/"
    echo "   - SESSION-REPORTS/"
    echo "   - PROMPTS-ARCHIVE/"
    echo "   - OBSOLETE-VERSIONS/"
    echo "   - README.md"
    echo ""
    
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}📁 Recommended location: $LOCATION${NC}"
    echo -e "${GREEN}📝 Reason: $REASON${NC}"
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    exit 0
fi

# Q6: Reusable reference material?
echo ""
echo -e "${BLUE}Q6: Is this reusable reference material, best practices, or governance?${NC}"
read -p "   (Y/n): " q6

if [[ "$q6" =~ ^[Yy]$ ]]; then
    echo ""
    echo "What type?"
    echo "  1) Best practices"
    echo "  2) Governance/policies"
    echo "  3) Expert systems"
    echo "  4) Research findings"
    echo "  5) Other knowledge"
    read -p "Choose (1-5): " knowledge_type
    
    case $knowledge_type in
        1) LOCATION="/knowledge/best-practices/" ;;
        2) LOCATION="/knowledge/governance/" ;;
        3) LOCATION="/knowledge/expert-systems/" ;;
        4) LOCATION="/knowledge/research/" ;;
        5) LOCATION="/knowledge/" ;;
        *) LOCATION="/knowledge/" ;;
    esac
    
    REASON="Reusable reference material"
    
    echo ""
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}📁 Recommended location: $LOCATION${NC}"
    echo -e "${GREEN}📝 Reason: $REASON${NC}"
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    exit 0
fi

# Q7: System documentation or session report?
echo ""
echo -e "${BLUE}Q7: Is this system documentation or session report?${NC}"
read -p "   (Y/n): " q7

if [[ "$q7" =~ ^[Yy]$ ]]; then
    echo ""
    echo "What type?"
    echo "  1) Session report (conversation summary)"
    echo "  2) System guide/documentation"
    echo "  3) Procedure/how-to"
    read -p "Choose (1-3): " doc_type
    
    case $doc_type in
        1) LOCATION="/docs/session-reports/" ;;
        2) LOCATION="/docs/" ;;
        3) LOCATION="/docs/procedures/" ;;
        *) LOCATION="/docs/" ;;
    esac
    
    REASON="System documentation"
    
    echo ""
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}📁 Recommended location: $LOCATION${NC}"
    echo -e "${GREEN}📝 Reason: $REASON${NC}"
    echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    exit 0
fi

# Fallback
echo ""
echo -e "${YELLOW}Unable to determine location automatically.${NC}"
echo -e "${YELLOW}Please specify the correct location manually.${NC}"

echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}📁 Recommended location: $LOCATION${NC}"
echo -e "${GREEN}📝 Reason: $REASON${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

exit 0

