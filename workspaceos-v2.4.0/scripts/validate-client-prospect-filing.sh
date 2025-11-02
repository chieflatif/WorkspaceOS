#!/bin/bash

# validate-client-prospect-filing.sh
# Purpose: Prevent misfiled prospects/clients/projects
# Usage: ./scripts/validate-client-prospect-filing.sh [type] [name]
# Types: coaching-client | prospect | active-project

set -e

TYPE="$1"
NAME="$2"

if [ -z "$TYPE" ] || [ -z "$NAME" ]; then
    echo "❌ Usage: ./scripts/validate-client-prospect-filing.sh [type] [name]"
    echo ""
    echo "Types:"
    echo "  coaching-client    → Files in /knowledge/specialized/coaching-clients/"
    echo "  prospect           → Files in /projects/active/sales-pipeline/"
    echo "  active-project     → Files in /projects/active/[name]/"
    echo ""
    echo "Example:"
    echo "  ./scripts/validate-client-prospect-filing.sh coaching-client andre-gouyet"
    exit 1
fi

# Define correct paths
COACHING_PATH="knowledge/specialized/coaching-clients"
PROSPECT_PATH="projects/active/sales-pipeline"
PROJECT_PATH="projects/active"

case "$TYPE" in
    coaching-client)
        TARGET="$COACHING_PATH/$NAME"
        echo "✅ CORRECT LOCATION: /knowledge/specialized/coaching-clients/$NAME/"
        echo ""
        echo "Structure:"
        echo "  ├── CLIENT-RECORD.md"
        echo "  ├── DELIVERABLES/"
        echo "  ├── SESSION-REPORTS/"
        echo "  ├── WORKING-DOCUMENTS/"
        echo "  └── CALL-TRANSCRIPTS/"
        echo ""
        exit 0
        ;;
    
    prospect)
        TARGET="$PROSPECT_PATH/$NAME"
        echo "✅ CORRECT LOCATION: /projects/active/sales-pipeline/$NAME/"
        echo ""
        echo "Structure:"
        echo "  ├── PROSPECT-ANALYSIS.md"
        echo "  ├── CALL-TRANSCRIPTS/"
        echo "  ├── DELIVERABLES/"
        echo "  ├── INTERNAL-STRATEGY/"
        echo "  └── PROGRESS-TRACKING/"
        echo ""
        exit 0
        ;;
    
    active-project)
        TARGET="$PROJECT_PATH/$NAME"
        echo "✅ CORRECT LOCATION: /projects/active/$NAME/"
        echo ""
        echo "Structure:"
        echo "  ├── README.md"
        echo "  ├── DELIVERABLES/"
        echo "  ├── SESSION-REPORTS/"
        echo "  ├── CONTRACTS/"
        echo "  └── INVOICING/"
        echo ""
        exit 0
        ;;
    
    *)
        echo "❌ Unknown type: $TYPE"
        echo ""
        echo "Valid types: coaching-client | prospect | active-project"
        exit 1
        ;;
esac



