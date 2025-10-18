---
type: guide
category: integrations
status: active
created: 2025-10-16
updated: 2025-10-16
tags: [mcp, github, cursor, integration, setup, automation]
purpose: Complete guide for installing and configuring GitHub MCP in Cursor
audience: developers, cursor-users
---

# GitHub MCP Setup for Cursor

**Version:** 1.0.0  
**Last Updated:** 2025-10-16

This guide walks you through integrating GitHub's Model Context Protocol (MCP) with Cursor, enabling direct interaction with your GitHub repositories from your editor.

---

## What is GitHub MCP?

GitHub MCP is a Model Context Protocol server that allows Claude (and other AI assistants) to interact with your GitHub repositories directly. Once installed, you can:

- Search and browse repositories
- Read and understand code
- Get repository information
- Analyze project structure
- Integrate GitHub workflows with AI assistance

---

## Prerequisites

Before you start, ensure you have:

- **Cursor** (latest version) - [Download Cursor](https://cursor.com)
- **Node.js** (v16+) - [Download Node.js](https://nodejs.org)
- **GitHub Account** - With repositories you want to access
- **Terminal Access** - For running installation commands

**Verify your setup:**
```bash
# Check Node.js
node --version
# Expected: v16.0.0 or higher

# Check npm
npm --version
# Expected: v7.0.0 or higher
```

---

## Step 1: Create a GitHub Personal Access Token (PAT)

The GitHub MCP server needs authentication to access your repositories securely.

### Create a New Token

1. **Go to GitHub Settings:**
   - Navigate to [GitHub Personal Access Tokens](https://github.com/settings/tokens)
   - Or: `GitHub Profile > Settings > Developer settings > Personal access tokens > Tokens (classic)`

2. **Click "Generate new token"**

3. **Choose Token Type:**
   - Select "Token (classic)" for broader compatibility
   - Or "Fine-grained personal access token" for more control

4. **Set Permissions:**
   For classic tokens, enable these scopes:
   - ✅ `repo` (Full control of private repositories)
   - ✅ `read:user` (Read user profile data)
   - ✅ `read:org` (Read organization data)
   - ✅ `gist` (Create gists)

   For fine-grained tokens, enable:
   - ✅ Read access to: Code, Metadata, Issues, Pull requests

5. **Set Expiration:**
   - Choose an expiration (30/60/90 days recommended)
   - Or select "No expiration" if you prefer

6. **Copy the Token:**
   - ⚠️ **Important:** Copy the token immediately - you won't see it again!
   - Store it securely (we'll use it in the next step)

---

## Step 2: Install GitHub MCP Server

### Option A: Global Installation (Recommended)

Install the GitHub MCP server globally using npm:

```bash
npm install -g cursor-github-mcp
```

**Verify installation:**
```bash
which cursor-github-mcp
# Should output: /usr/local/bin/cursor-github-mcp (or similar)
```

### Option B: Project-Local Installation

If you prefer to install locally in your project:

```bash
npm install cursor-github-mcp --save-dev
```

Then use `npx cursor-github-mcp` when configuring Cursor.

---

## Step 3: Set Up Environment Variables

The GitHub MCP server needs your PAT as an environment variable.

### macOS / Linux

**Option 1: Temporary (Current session only)**
```bash
export GITHUB_TOKEN="your_personal_access_token_here"
```

**Option 2: Permanent (Add to shell profile)**

Add to your shell profile (`~/.zshrc`, `~/.bash_profile`, etc.):

```bash
export GITHUB_TOKEN="your_personal_access_token_here"
```

Then reload:
```bash
source ~/.zshrc
# or
source ~/.bash_profile
```

**Verify the token is set:**
```bash
echo $GITHUB_TOKEN
# Should output: your_personal_access_token_here
```

### Windows (Command Prompt)

```cmd
set GITHUB_TOKEN=your_personal_access_token_here
```

### Windows (PowerShell)

```powershell
$env:GITHUB_TOKEN="your_personal_access_token_here"
```

---

## Step 4: Configure MCP Server in Cursor

### 1. Open Cursor Settings

- **macOS:** `Cursor > Settings` or `Cmd + ,`
- **Windows/Linux:** `File > Preferences > Settings` or `Ctrl + ,`

### 2. Navigate to MCP Servers

- Look for **"Features"** or search: `mcp servers`
- Find the **"MCP Servers"** section
- Click **"Add New MCP Server"** or **"+"**

### 3. Configure the Server

Fill in the following details:

| Field | Value |
|-------|-------|
| **Name** | `GitHub` (or `GitHub MCP`) |
| **Command** | `cursor-github-mcp` |
| **Arguments** | (Leave empty) |
| **Environment** | Ensure `GITHUB_TOKEN` is set |

**Example configuration:**
```json
{
  "name": "GitHub",
  "command": "cursor-github-mcp"
}
```

### 4. Save and Verify

- Click **"Save"** or **"Add"**
- You should see the server listed under "MCP Servers"
- Status should show as ✅ **Connected** or **Active**

---

## Step 5: Restart Cursor

After configuration, restart Cursor to activate the MCP server:

**macOS:**
- Press `Cmd + Q` to quit
- Reopen Cursor

**Windows/Linux:**
- Close Cursor completely
- Reopen Cursor

---

## Step 6: Verify the Integration

Once Cursor has restarted, test the integration:

### In Cursor's AI Chat

Try these commands:

1. **List repositories:**
   ```
   List my GitHub repositories.
   ```

2. **Search for specific repo:**
   ```
   Find my repository named "WorkspaceOS-1"
   ```

3. **Get repo info:**
   ```
   Show me information about the [repo-name] repository
   ```

4. **Browse code:**
   ```
   What's in the README of my [repo-name]?
   ```

**Expected response:**
- Cursor should interact with GitHub directly
- You'll see repository names, branches, and file listings
- No errors about authentication

---

## Troubleshooting

### Issue: "MCP Server Not Responding"

**Solution:**
1. Verify `GITHUB_TOKEN` is set:
   ```bash
   echo $GITHUB_TOKEN
   ```
2. Restart Cursor completely
3. Check if `cursor-github-mcp` is installed:
   ```bash
   npm list -g cursor-github-mcp
   ```

### Issue: "Authentication Failed" or "403 Error"

**Solution:**
1. **Check token validity:**
   - Go back to GitHub Settings > Personal Access Tokens
   - Verify the token hasn't expired
   - Check that it has the correct scopes

2. **Regenerate token if needed:**
   - Delete the old token
   - Create a new one
   - Update `GITHUB_TOKEN` environment variable
   - Restart Cursor

### Issue: "Command Not Found: cursor-github-mcp"

**Solution:**
1. **Reinstall globally:**
   ```bash
   npm install -g cursor-github-mcp
   ```

2. **Or use npx (if not global):**
   - In Cursor MCP settings, use: `npx cursor-github-mcp`

3. **Verify npm path:**
   ```bash
   which npm
   npm list -g cursor-github-mcp
   ```

### Issue: "Permission Denied" or "EACCES" Error

**Solution:**
```bash
# Fix npm permissions
mkdir ~/.npm-global
npm config set prefix '~/.npm-global'
export PATH=~/.npm-global/bin:$PATH

# Then reinstall
npm install -g cursor-github-mcp
```

### Issue: Environment Variable Not Detected

**Solution:**
1. **Ensure shell profile is sourced:**
   ```bash
   source ~/.zshrc
   source ~/.bash_profile
   ```

2. **Restart Cursor** (it needs to inherit environment variables)

3. **Verify in Cursor's terminal:**
   - Open Cursor's terminal
   - Run: `echo $GITHUB_TOKEN`
   - Should show your token

---

## Advanced Configuration

### Using Fine-Grained Personal Access Token

For enhanced security, use fine-grained tokens:

1. **Create fine-grained token:**
   - GitHub Settings > Developer settings > Personal access tokens > Fine-grained tokens
   - Select specific repositories
   - Set minimal required permissions

2. **Set as environment variable:**
   ```bash
   export GITHUB_TOKEN="github_pat_..."
   ```

3. **Configure in Cursor** (same as above)

### Custom MCP Server Arguments

If needed, pass additional arguments:

```json
{
  "name": "GitHub",
  "command": "cursor-github-mcp",
  "arguments": ["--verbose"]
}
```

### Multiple GitHub Accounts

To use multiple accounts:

1. **Create separate tokens** for each account
2. **Create multiple MCP servers** in Cursor:
   - `GitHub-Personal` with personal token
   - `GitHub-Work` with work token
3. **Switch between them** as needed

---

## Best Practices

### Security

- ✅ **Never commit tokens** to version control
- ✅ **Rotate tokens regularly** (every 90 days)
- ✅ **Use fine-grained tokens** for specific repositories
- ✅ **Monitor token usage** in GitHub settings
- ✅ **Revoke unused tokens** immediately

### Performance

- ✅ **Set reasonable timeouts** in Cursor settings
- ✅ **Limit scope** of MCP operations
- ✅ **Cache frequently accessed data** where possible
- ✅ **Close unused connections** to avoid rate limiting

### Maintenance

- ✅ **Keep Node.js updated** for security patches
- ✅ **Update cursor-github-mcp** regularly:
  ```bash
  npm update -g cursor-github-mcp
  ```
- ✅ **Check GitHub status page** if experiencing issues
- ✅ **Monitor rate limits** in GitHub API documentation

---

## GitHub API Rate Limits

Be aware of GitHub's API rate limits:

- **Unauthenticated:** 60 requests/hour
- **Authenticated:** 5,000 requests/hour

The GitHub MCP server respects these limits. If you hit limits:
- Wait for the reset period
- Use a higher-tier GitHub plan if frequently hitting limits

---

## Integration Examples

### Example 1: Analyze a Repository

```
Cursor: "Analyze the structure of my WorkspaceOS-1 repository and summarize it"

Result: Cursor will browse the repo, read key files, and provide analysis
```

### Example 2: Code Review Assistance

```
Cursor: "Show me the recent changes in my GitHub repository and highlight any issues"

Result: Cursor accesses recent commits and provides insights
```

### Example 3: Workflow Integration

```
Cursor: "What are the open issues in my WorkspaceOS-1 repository?"

Result: Lists open issues with details and context
```

---

## What You Can Do Now

With GitHub MCP installed, you can:

✅ **Query Repositories**
- List all your repositories
- Search for specific repos
- Get repository metadata

✅ **Browse Code**
- Read files from repositories
- Browse directory structure
- View file content

✅ **Get Repository Info**
- View branches
- Check recent commits
- See open issues and PRs
- View repository settings

✅ **AI-Assisted Development**
- Get code analysis
- Ask questions about your code
- Generate documentation
- Identify best practices

---

## Next Steps

1. **Use the Integration:**
   - Start asking Cursor about your repositories
   - Explore what you can do with GitHub MCP

2. **Explore More MCPs:**
   - Consider setting up other MCP servers
   - Check out: Airtable, Notion, Gmail MCPs

3. **Automate Workflows:**
   - Combine GitHub MCP with other tools
   - Build AI-assisted development workflows

4. **Learn GitHub API:**
   - Read [GitHub API Documentation](https://docs.github.com/en/rest)
   - Understand rate limits and capabilities
   - Optimize your usage

---

## Resources

- **Cursor Documentation:** [cursor.com/docs](https://cursor.com/docs)
- **GitHub MCP Server:** [GitHub Repository](https://github.com/cursor-ai/cursor-github-mcp)
- **GitHub API Docs:** [GitHub REST API](https://docs.github.com/en/rest)
- **Personal Access Tokens:** [GitHub PAT Guide](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/creating-a-personal-access-token)

---

## Support

**Troubleshooting Checklist:**
- [ ] Node.js installed (v16+)
- [ ] GitHub MCP installed (`npm list -g cursor-github-mcp`)
- [ ] GitHub token created and valid
- [ ] `GITHUB_TOKEN` environment variable set
- [ ] Cursor restarted after configuration
- [ ] MCP server shows as "Active/Connected" in settings

**Still having issues?**
1. Check error messages in Cursor's output console
2. Review the Troubleshooting section above
3. Verify all prerequisites are installed
4. Try uninstalling and reinstalling the MCP server

---

**Last Updated:** 2025-10-16  
**Status:** Active  
**Maintained By:** WorkspaceOS
