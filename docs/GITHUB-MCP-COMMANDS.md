---
type: guide
category: reference
status: active
created: 2025-10-16
updated: 2025-10-16
tags: [github-mcp, commands, reference, quick-reference]
purpose: Quick command reference for GitHub MCP setup and usage
---

# GitHub MCP Command Reference

Quick copy-paste commands for setting up and using GitHub MCP.

---

## Installation Commands

### 1. Create GitHub Token (Manual - GitHub Web)
```
1. Open: https://github.com/settings/tokens
2. Click: "Generate new token"
3. Select: "Token (classic)"
4. Enable: repo, read:user, read:org
5. Copy token immediately
```

### 2. Install Node.js (if needed)
**macOS with Homebrew:**
```bash
brew install node
```

**Or download from:** https://nodejs.org

**Verify:**
```bash
node --version   # Should be v16+
npm --version    # Should be v7+
```

### 3. Install GitHub MCP
```bash
npm install -g cursor-github-mcp
```

**Verify installation:**
```bash
cursor-github-mcp --version
which cursor-github-mcp
```

### 4. Set Environment Variable

**macOS/Linux (.zshrc):**
```bash
# Open your shell profile
nano ~/.zshrc

# Add this line (replace with your actual token):
export GITHUB_TOKEN="github_pat_your_token_here"

# Save (Ctrl+O, Enter, Ctrl+X)
# Reload the profile
source ~/.zshrc
```

**macOS/Linux (.bash_profile):**
```bash
nano ~/.bash_profile
export GITHUB_TOKEN="github_pat_your_token_here"
source ~/.bash_profile
```

**Windows (PowerShell):**
```powershell
$env:GITHUB_TOKEN="github_pat_your_token_here"
```

**Windows (Command Prompt):**
```cmd
set GITHUB_TOKEN=github_pat_your_token_here
```

### 5. Verify Token is Set
```bash
echo $GITHUB_TOKEN
# Should output your token (or first 20 chars)
```

---

## Cursor Configuration (Manual Steps)

### In Cursor Settings:

1. **Open Settings:**
   - macOS: `Cmd + ,`
   - Windows/Linux: `Ctrl + ,`

2. **Navigate to MCP Servers:**
   - Search: `MCP Servers` or `Features > MCP Servers`

3. **Add New Server:**
   ```
   Name: GitHub
   Command: cursor-github-mcp
   Arguments: (leave empty)
   ```

4. **Save and Restart Cursor**

---

## Verification & Testing Commands

### Check Installation Status
```bash
# From your workspace directory
./scripts/check-github-mcp.sh
```

This shows:
- ✓ Node.js installed
- ✓ npm installed
- ✓ GitHub MCP installed
- ✓ GITHUB_TOKEN configured
- ✓ Shell profile updated

### Test in Cursor
In Cursor's AI chat, try:
```
List my GitHub repositories
```

Or:
```
Show me the WorkspaceOS-1 repository information
```

Or:
```
What's in the README of my main project?
```

---

## Troubleshooting Commands

### Check if npm packages are installed globally
```bash
npm list -g | grep cursor-github-mcp
npm list -g cursor-github-mcp
```

### Check npm installation path
```bash
npm config get prefix
which npm
```

### Verify shell profile is being used
```bash
# Check which shell you're using
echo $SHELL

# Check if profile is being loaded
cat ~/.zshrc | grep GITHUB_TOKEN
cat ~/.bash_profile | grep GITHUB_TOKEN
```

### Check if environment variable is accessible
```bash
# In Cursor's terminal, verify token is available
echo $GITHUB_TOKEN

# If empty, reload shell:
source ~/.zshrc  # or ~/.bash_profile
```

### Reinstall if having issues
```bash
# Remove old installation
npm uninstall -g cursor-github-mcp

# Clear npm cache
npm cache clean --force

# Reinstall fresh
npm install -g cursor-github-mcp

# Verify
which cursor-github-mcp
```

### Fix npm permission errors
```bash
# Configure npm to use a different directory
mkdir ~/.npm-global
npm config set prefix '~/.npm-global'
export PATH=~/.npm-global/bin:$PATH

# Add to ~/.zshrc for permanent fix
echo 'export PATH=~/.npm-global/bin:$PATH' >> ~/.zshrc

# Reinstall
npm install -g cursor-github-mcp
```

---

## Update & Maintenance Commands

### Update GitHub MCP to Latest
```bash
npm update -g cursor-github-mcp
```

### Check for outdated packages
```bash
npm outdated -g
```

### Uninstall if needed
```bash
npm uninstall -g cursor-github-mcp
```

### Reinstall fresh
```bash
npm uninstall -g cursor-github-mcp
npm cache clean --force
npm install -g cursor-github-mcp
```

---

## Token Management Commands

### Regenerate/Rotate Token (GitHub Web)
```
1. Go to: https://github.com/settings/tokens
2. Find your old token
3. Click "Delete"
4. Click "Generate new token"
5. Copy new token
6. Update GITHUB_TOKEN environment variable
7. Restart Cursor
```

### View Token Details (GitHub CLI - if you have it)
```bash
# If using GitHub CLI
gh auth token

# Check token scopes (via GitHub Web)
# Go to: https://github.com/settings/tokens
# Look at the "Scopes" column
```

### Test Token Validity
```bash
# Using curl
curl -H "Authorization: token $GITHUB_TOKEN" \
     https://api.github.com/user

# Should return your GitHub user info
# If 401: Token is invalid or expired
```

---

## Workspace Commands

### Run Health Check (Anytime)
```bash
# From your WorkspaceOS directory
./scripts/check-github-mcp.sh
```

### View Documentation
```bash
# Full setup guide
cat docs/GITHUB-MCP-SETUP.md

# Quick start
cat assets/GITHUB-MCP-QUICK-START.md

# This command reference
cat docs/GITHUB-MCP-COMMANDS.md
```

### Workspace Maintenance
```bash
# Run full health check
./scripts/automated-maintenance.sh

# Check for broken links
./scripts/check-broken-links.sh

# Create backup
./scripts/auto-backup.sh
```

---

## Quick Start (Copy & Paste)

### One-time setup:
```bash
# 1. Install npm globally
npm install -g cursor-github-mcp

# 2. Add to ~/.zshrc (or ~/.bash_profile)
# Then paste in your token:
echo 'export GITHUB_TOKEN="github_pat_YOUR_TOKEN_HERE"' >> ~/.zshrc

# 3. Reload
source ~/.zshrc

# 4. Verify
echo $GITHUB_TOKEN

# 5. Then in Cursor:
# - Cmd + , (Settings)
# - Search: "MCP Servers"
# - Add new: Name="GitHub", Command="cursor-github-mcp"
# - Restart Cursor
```

---

## Debugging Flowchart

```
GitHub MCP not working?

1. Run: ./scripts/check-github-mcp.sh
   ↓
   → Shows what's missing

2. Most common:
   a) Not installed: npm install -g cursor-github-mcp
   b) Token not set: export GITHUB_TOKEN="..."
   c) Cursor not restarted: Cmd+Q and reopen

3. Still not working?
   - Check error messages in Cursor
   - Run: echo $GITHUB_TOKEN (should show token)
   - Restart terminal and Cursor
   - Regenerate GitHub token

4. Last resort:
   npm uninstall -g cursor-github-mcp
   npm cache clean --force
   npm install -g cursor-github-mcp
   [Restart Cursor]
```

---

## Common Issues & Fixes

| Problem | Command |
|---------|---------|
| MCP command not found | `npm install -g cursor-github-mcp` |
| Token not detected | `export GITHUB_TOKEN="..."` + restart Cursor |
| npm permission denied | `npm config set prefix '~/.npm-global'` |
| Need to check status | `./scripts/check-github-mcp.sh` |
| Token expired | Regenerate at https://github.com/settings/tokens |
| Want to update | `npm update -g cursor-github-mcp` |

---

## Useful Links

- **GitHub Token Settings:** https://github.com/settings/tokens
- **Node.js Download:** https://nodejs.org
- **GitHub API Docs:** https://docs.github.com/en/rest
- **GitHub MCP GitHub:** https://github.com/cursor-ai/cursor-github-mcp
- **Cursor Documentation:** https://cursor.com/docs

---

## Keyboard Shortcuts in Cursor

| Action | Shortcut |
|--------|----------|
| Open Settings | `Cmd + ,` |
| Open Command Palette | `Cmd + K` |
| Open Terminal | `` Cmd + ` `` |
| Search Files | `Cmd + P` |

---

**Last Updated:** 2025-10-16  
**Status:** Active
