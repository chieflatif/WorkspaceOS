---
type: documentation
status: active
created: 2025-10-16
updated: 2025-10-20 19:34
tags: [github-mcp, quick-start, installation]
relations: [./README.md]
---

# 🚀 GitHub MCP Installation - START HERE

**Welcome!** You're just 10 minutes away from having GitHub integrated into Cursor.

---

## Choose Your Path

### ⚡ **I want to install it FAST** (10 minutes)
→ Open: `assets/GITHUB-MCP-QUICK-START.md`

Quick 5-step checklist to get it done fast.

### 📚 **I want the FULL GUIDE** (20 minutes)
→ Open: `docs/GITHUB-MCP-SETUP.md`

Complete reference with detailed explanations and troubleshooting.

### 📋 **I want COMMANDS to copy-paste**
→ Open: `docs/GITHUB-MCP-COMMANDS.md`

All the commands you need in one place. Just copy and paste.

### 📊 **I want to know my STATUS**
→ Open: `assets/GITHUB-MCP-INSTALLATION-SUMMARY.md`

See what you have, what you need, and what to do next.

### 🗂️ **I want the FULL INDEX**
→ Open: `GITHUB-MCP-INDEX.md`

Complete navigation of all GitHub MCP materials.

---

## Quick Check

Run this to see your current setup:

```bash
./scripts/check-github-mcp.sh
```

This shows you what's done and what still needs to be done.

---

## The 6-Step Summary

1. **Create GitHub Token** (2 min)
   - Go to: https://github.com/settings/tokens
   - Create token, copy it

2. **Install GitHub MCP** (2 min)
   - Run: `npm install -g cursor-github-mcp`

3. **Set Environment Variable** (1 min)
   - Add to `~/.zshrc`: `export GITHUB_TOKEN="your_token"`
   - Run: `source ~/.zshrc`

4. **Configure Cursor** (2 min)
   - Settings → MCP Servers → Add
   - Name: `GitHub`, Command: `cursor-github-mcp`

5. **Restart Cursor** (1 min)
   - Cmd+Q to quit, then reopen

6. **Test It** (1 min)
   - In Cursor chat: "List my GitHub repositories"

---

## 📁 All Materials Created

| File | Purpose |
|------|---------|
| `GITHUB-MCP-INDEX.md` | Complete index of all materials |
| `START-GITHUB-MCP-HERE.md` | This file |
| `assets/GITHUB-MCP-QUICK-START.md` | Fast 5-step checklist |
| `docs/GITHUB-MCP-SETUP.md` | Complete setup guide |
| `docs/GITHUB-MCP-COMMANDS.md` | Command reference |
| `assets/GITHUB-MCP-INSTALLATION-SUMMARY.md` | Your status |
| `scripts/check-github-mcp.sh` | Verify your setup |

---

## 🎯 Next Step

Pick one of the paths at the top and get started!

Most people choose: **⚡ Fast Install** - it's quick and effective.

---

**Ready? Let's go! 🚀**
