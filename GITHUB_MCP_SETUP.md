# GitHub MCP Server Setup Guide

This guide will help you set up the GitHub MCP (Model Context Protocol) server to enable Roo-Cline to directly interact with GitHub.

## What is GitHub MCP?

GitHub MCP is a Model Context Protocol server that allows AI assistants like Roo-Cline to:
- ✅ Create and manage repositories
- ✅ Push and pull code
- ✅ Create branches and pull requests
- ✅ Manage issues and discussions
- ✅ Trigger GitHub Actions
- ✅ And much more!

---

## Prerequisites

1. **Node.js 18+** installed
2. **GitHub Account** with a Personal Access Token (PAT)
3. **Roo-Cline** extension installed in VS Code

---

## Step 1: Create GitHub Personal Access Token (PAT)

1. Go to GitHub: https://github.com/settings/tokens
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. Give it a descriptive name: `Roo-Cline MCP Server`
4. Set expiration: Choose your preference (recommend 90 days or no expiration)
5. Select the following scopes:
   ```
   ✅ repo (Full control of private repositories)
      ✅ repo:status
      ✅ repo_deployment
      ✅ public_repo
      ✅ repo:invite
      ✅ security_events
   ✅ workflow (Update GitHub Action workflows)
   ✅ write:packages (Upload packages to GitHub Package Registry)
   ✅ read:packages (Download packages from GitHub Package Registry)
   ✅ delete:packages (Delete packages from GitHub Package Registry)
   ✅ admin:org (Full control of orgs and teams, read and write org projects)
   ✅ admin:public_key (Full control of user public keys)
   ✅ admin:repo_hook (Full control of repository hooks)
   ✅ gist (Create gists)
   ✅ notifications (Access notifications)
   ✅ user (Update ALL user data)
   ✅ delete_repo (Delete repositories)
   ✅ write:discussion (Read and write team discussions)
   ✅ read:discussion (Read team discussions)
   ✅ admin:enterprise (Full control of enterprises)
   ```

6. Click **"Generate token"**
7. **IMPORTANT**: Copy the token immediately (you won't see it again!)
   - It will look like: `ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`

---

## Step 2: Install GitHub MCP Server

### Option A: Using npx (Recommended - No Installation Required)

The GitHub MCP server can be run directly using npx without installation.

### Option B: Global Installation

```bash
npm install -g @modelcontextprotocol/server-github
```

---

## Step 3: Configure Roo-Cline MCP Settings

1. **Open VS Code Settings**
   - Press `Ctrl+,` (Windows/Linux) or `Cmd+,` (Mac)
   - Or go to: File → Preferences → Settings

2. **Search for "Roo-Cline MCP"**
   - Type: `roo-cline.mcp` in the search box

3. **Edit MCP Servers Configuration**
   - Click on "Edit in settings.json" link
   - Or open: `.vscode/settings.json` in your workspace

4. **Add GitHub MCP Server Configuration**

Add this to your `settings.json`:

```json
{
  "roo-cline.mcpServers": {
    "github": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-github"
      ],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "ghp_YOUR_TOKEN_HERE"
      }
    }
  }
}
```

**Replace `ghp_YOUR_TOKEN_HERE` with your actual GitHub token!**

---

## Step 4: Alternative Configuration Methods

### Method 1: User Settings (Global for all projects)

Edit your **User Settings** (`settings.json`):
- Windows: `%APPDATA%\Code\User\settings.json`
- macOS: `~/Library/Application Support/Code/User/settings.json`
- Linux: `~/.config/Code/User/settings.json`

### Method 2: Workspace Settings (Project-specific)

Create `.vscode/settings.json` in your project root:

```json
{
  "roo-cline.mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "ghp_YOUR_TOKEN_HERE"
      }
    }
  }
}
```

### Method 3: Using Environment Variables (More Secure)

1. Set environment variable:

**Windows (PowerShell):**
```powershell
[System.Environment]::SetEnvironmentVariable('GITHUB_PERSONAL_ACCESS_TOKEN', 'ghp_YOUR_TOKEN_HERE', 'User')
```

**Windows (Command Prompt):**
```cmd
setx GITHUB_PERSONAL_ACCESS_TOKEN "ghp_YOUR_TOKEN_HERE"
```

**Linux/macOS:**
```bash
# Add to ~/.bashrc or ~/.zshrc
export GITHUB_PERSONAL_ACCESS_TOKEN="ghp_YOUR_TOKEN_HERE"

# Apply changes
source ~/.bashrc  # or source ~/.zshrc
```

2. Update settings.json:
```json
{
  "roo-cline.mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"]
      // Token will be read from environment variable
    }
  }
}
```

---

## Step 5: Verify Installation

1. **Restart VS Code** completely
2. **Open Roo-Cline** chat
3. **Check MCP Status**:
   - Look for a green indicator showing "MCP: Connected"
   - Or check the Roo-Cline output panel

4. **Test the Connection**:
   - Ask Roo-Cline: "Can you list my GitHub repositories?"
   - If configured correctly, it should be able to access your repos

---

## Step 6: Test GitHub MCP Integration

Once configured, you can ask Roo-Cline to:

```
"Create a new GitHub repository called 'test-repo'"
"List all my repositories"
"Create a branch called 'feature/new-feature'"
"Create a pull request"
"Push the current code to GitHub"
```

---

## Complete Configuration Example

Here's a complete `.vscode/settings.json` example:

```json
{
  "roo-cline.mcpServers": {
    "github": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-github"
      ],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
      }
    },
    "filesystem": {
      "command": "npx",
      "args": [
        "-y",
        "@modelcontextprotocol/server-filesystem",
        "d:/testing"
      ]
    }
  }
}
```

---

## Troubleshooting

### Issue: "MCP Server not responding"

**Solution:**
```bash
# Clear npx cache
npx clear-npx-cache

# Reinstall
npm install -g @modelcontextprotocol/server-github

# Restart VS Code
```

### Issue: "Authentication failed"

**Solutions:**
1. Verify your token is correct
2. Check token hasn't expired
3. Ensure token has required scopes
4. Try generating a new token

### Issue: "Command not found: npx"

**Solution:**
```bash
# Install Node.js from https://nodejs.org/
# Verify installation
node --version
npm --version
npx --version
```

### Issue: "Permission denied"

**Windows:**
```powershell
# Run VS Code as Administrator
```

**Linux/macOS:**
```bash
# Fix npm permissions
sudo chown -R $(whoami) ~/.npm
```

### Issue: Token showing in settings.json

**Solution:** Use environment variables instead (Method 3 above)

---

## Security Best Practices

1. ✅ **Never commit** your GitHub token to version control
2. ✅ **Add to .gitignore**:
   ```
   .vscode/settings.json
   .env
   ```
3. ✅ **Use environment variables** for tokens
4. ✅ **Rotate tokens** regularly (every 90 days)
5. ✅ **Use fine-grained tokens** when possible
6. ✅ **Revoke unused tokens** immediately

---

## What You Can Do After Setup

Once GitHub MCP is configured, you can ask Roo-Cline to:

### Repository Management
- Create new repositories
- Delete repositories
- List all repositories
- Get repository details
- Update repository settings

### Code Management
- Push code to GitHub
- Pull latest changes
- Create branches
- Merge branches
- Delete branches

### Collaboration
- Create pull requests
- Review pull requests
- Create issues
- Comment on issues
- Manage labels

### CI/CD
- Trigger GitHub Actions
- View workflow runs
- Download artifacts
- Check workflow status

---

## Next Steps

After setting up GitHub MCP:

1. ✅ Test the connection
2. ✅ Ask Roo-Cline to create the HR Dashboard repository
3. ✅ Push all code automatically
4. ✅ Set up branch protection
5. ✅ Configure GitHub secrets
6. ✅ Watch CI/CD pipeline run automatically!

---

## Getting Help

- **MCP Documentation**: https://modelcontextprotocol.io/
- **GitHub MCP Server**: https://github.com/modelcontextprotocol/servers
- **Roo-Cline Discord**: Check the official Roo-Cline community
- **GitHub Support**: https://support.github.com/

---

## Alternative: Manual Setup (If MCP Doesn't Work)

If you encounter issues with MCP setup, you can still use:
1. The automated scripts: [`setup-git.bat`](setup-git.bat) (Windows) or [`setup-git.sh`](setup-git.sh) (Linux/Mac)
2. Manual Git commands from [`GIT_WORKFLOW.md`](GIT_WORKFLOW.md)

Both methods will work perfectly fine!