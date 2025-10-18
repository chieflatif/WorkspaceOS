#!/bin/bash

# GitHub MCP Installation Checker
# This script verifies GitHub MCP is properly installed and configured

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_DIR="$( dirname "$SCRIPT_DIR" )"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Header
echo -e "${BLUE}==================================================${NC}"
echo -e "${BLUE}GitHub MCP Installation Checker${NC}"
echo -e "${BLUE}==================================================${NC}\n"

# Check counter
PASSED=0
FAILED=0
WARNINGS=0

# Function to print result
print_result() {
    local name=$1
    local status=$2
    local message=$3
    
    if [ "$status" = "pass" ]; then
        echo -e "${GREEN}✓${NC} $name"
        ((PASSED++))
    elif [ "$status" = "fail" ]; then
        echo -e "${RED}✗${NC} $name"
        [ -n "$message" ] && echo -e "  ${RED}→${NC} $message"
        ((FAILED++))
    elif [ "$status" = "warn" ]; then
        echo -e "${YELLOW}⚠${NC} $name"
        [ -n "$message" ] && echo -e "  ${YELLOW}→${NC} $message"
        ((WARNINGS++))
    fi
}

# Check Node.js
echo -e "${BLUE}1. Node.js Installation${NC}"
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    print_result "Node.js installed" "pass" "$NODE_VERSION"
else
    print_result "Node.js installed" "fail" "Node.js not found. Install from https://nodejs.org"
fi

# Check npm
echo -e "\n${BLUE}2. npm Installation${NC}"
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm --version)
    print_result "npm installed" "pass" "$NPM_VERSION"
else
    print_result "npm installed" "fail" "npm not found"
fi

# Check GitHub MCP installation
echo -e "\n${BLUE}3. GitHub MCP Server Installation${NC}"
if npm list -g cursor-github-mcp &> /dev/null; then
    MCP_VERSION=$(npm list -g cursor-github-mcp 2>/dev/null | grep cursor-github-mcp | head -1 | awk '{print $2}')
    print_result "GitHub MCP globally installed" "pass" "Version: $MCP_VERSION"
    
    # Check if command is available
    if command -v cursor-github-mcp &> /dev/null; then
        print_result "cursor-github-mcp command available" "pass"
    else
        print_result "cursor-github-mcp command available" "warn" "Installed but not in PATH"
    fi
else
    print_result "GitHub MCP globally installed" "fail" "Run: npm install -g cursor-github-mcp"
fi

# Check GitHub Token
echo -e "\n${BLUE}4. GitHub Token Configuration${NC}"
if [ -z "$GITHUB_TOKEN" ]; then
    print_result "GITHUB_TOKEN environment variable" "fail" "Not set. Add to ~/.zshrc or ~/.bash_profile"
else
    # Show only first 20 chars for security
    TOKEN_PREVIEW="${GITHUB_TOKEN:0:20}..."
    print_result "GITHUB_TOKEN environment variable" "pass" "Set (${TOKEN_PREVIEW})"
fi

# Check shell profile
echo -e "\n${BLUE}5. Shell Configuration${NC}"
if [ -f ~/.zshrc ]; then
    if grep -q "GITHUB_TOKEN" ~/.zshrc; then
        print_result "GITHUB_TOKEN in ~/.zshrc" "pass"
    else
        print_result "GITHUB_TOKEN in ~/.zshrc" "warn" "Not found in ~/.zshrc"
    fi
fi

if [ -f ~/.bash_profile ]; then
    if grep -q "GITHUB_TOKEN" ~/.bash_profile; then
        print_result "GITHUB_TOKEN in ~/.bash_profile" "pass"
    else
        print_result "GITHUB_TOKEN in ~/.bash_profile" "warn" "Not found in ~/.bash_profile"
    fi
fi

# Print summary
echo -e "\n${BLUE}==================================================${NC}"
echo -e "${BLUE}Summary${NC}"
echo -e "${BLUE}==================================================${NC}"
echo -e "${GREEN}✓ Passed:${NC}  $PASSED"
echo -e "${YELLOW}⚠ Warnings:${NC} $WARNINGS"
echo -e "${RED}✗ Failed:${NC}  $FAILED"
echo ""

# Print next steps
if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}Great! GitHub MCP appears to be properly configured.${NC}"
    echo ""
    echo "Next steps:"
    echo "1. Restart Cursor (Cmd+Q and reopen)"
    echo "2. Go to Cursor Settings (Cmd+,)"
    echo "3. Search for 'MCP Servers'"
    echo "4. Add new MCP server:"
    echo "   - Name: GitHub"
    echo "   - Command: cursor-github-mcp"
    echo "5. Restart Cursor again"
    echo ""
    echo "Test in Cursor's AI chat:"
    echo '  "List my GitHub repositories"'
else
    echo -e "${RED}Please fix the failed items above before proceeding.${NC}"
    echo ""
    echo "Documentation: docs/GITHUB-MCP-SETUP.md"
fi

echo ""
