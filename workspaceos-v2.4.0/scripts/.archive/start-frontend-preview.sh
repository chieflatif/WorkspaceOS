#!/bin/bash
# start-frontend-preview.sh - Start real-time frontend preview
# Version: 1.0.0
# For: WorkspaceOS - light frontend development (lead magnets, web projects)

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${BLUE}Starting frontend preview...${NC}"
echo ""

# Check if Node.js project
if [ ! -f "package.json" ]; then
    echo -e "${YELLOW}Not a Node.js project${NC}"
    echo "This command works for Next.js/React projects"
    echo ""
    echo "For static HTML:"
    echo "  • Open HTML file directly in browser"
    echo "  • Or use: python3 -m http.server 8000"
    exit 1
fi

# Check if Next.js
if grep -q '"next"' package.json; then
    FRAMEWORK="Next.js"
    START_CMD="npm run dev"
elif grep -q '"react"' package.json; then
    FRAMEWORK="React"
    START_CMD="npm start"
else
    echo -e "${YELLOW}Not a Next.js or React project${NC}"
    echo "Preview works best with Next.js or React"
    exit 1
fi

echo "Detected: $FRAMEWORK project"
echo ""

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "Installing dependencies..."
    npm install
    echo ""
fi

# Start dev server
echo "Starting $FRAMEWORK dev server..."
echo "Command: $START_CMD"
echo ""
echo -e "${GREEN}Preview will open at:${NC} http://localhost:3000"
echo ""
echo "What happens next:"
echo "  1. Server starts (takes ~10 seconds)"
echo "  2. Browser opens automatically"
echo "  3. Save code → see changes in ~1 second"
echo ""
echo "To stop preview: Ctrl+C in this terminal"
echo ""

# Start server
$START_CMD




