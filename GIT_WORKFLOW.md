# Git Workflow Guide

This guide explains how to push your HR Dashboard code to GitHub and trigger the CI/CD pipeline.

## Quick Start

### For Windows Users

Simply double-click or run:
```cmd
setup-git.bat
```

### For Linux/Mac Users

Make the script executable and run:
```bash
chmod +x setup-git.sh
./setup-git.sh
```

The script will:
1. ✅ Initialize Git repository
2. ✅ Configure Git user
3. ✅ Add all files
4. ✅ Create initial commit
5. ✅ Add remote repository
6. ✅ Push to GitHub
7. ✅ Automatically trigger CI/CD pipeline

---

## Manual Setup (Alternative)

If you prefer to do it manually:

### Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Create a new repository (e.g., `hr-dashboard`)
3. **Do NOT** initialize with README, .gitignore, or license
4. Copy the repository URL

### Step 2: Initialize Local Git

```bash
# Navigate to project directory
cd d:/testing

# Initialize Git
git init

# Configure Git user (if not already done)
git config user.name "Your Name"
git config user.email "your.email@example.com"
```

### Step 3: Add and Commit Files

```bash
# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: HR Dashboard with complete CI/CD setup

- Backend: NestJS + Prisma + PostgreSQL
- Frontend: React + TypeScript + Material-UI
- Docker: Multi-service orchestration
- CI/CD: GitHub Actions with testing and security scans
- Database: Complete schema with 9 models
- Documentation: README, SETUP guide included"
```

### Step 4: Add Remote and Push

```bash
# Add your GitHub repository as remote
git remote add origin https://github.com/YOUR_USERNAME/hr-dashboard.git

# Push to GitHub
git push -u origin main

# If you're using 'master' branch instead:
# git branch -M main
# git push -u origin main
```

---

## What Happens After Push?

Once you push to GitHub, the CI/CD pipeline automatically starts:

### 1. GitHub Actions Trigger

The workflows in `.github/workflows/` will automatically run:

- **CI/CD Pipeline** (`.github/workflows/ci.yml`)
  - Runs backend tests with PostgreSQL & Redis
  - Runs frontend tests with coverage
  - Builds both applications
  - Builds and pushes Docker images (on main branch)
  - Deploys to production (if configured)

- **Security Scan** (`.github/workflows/security-scan.yml`)
  - Checks for dependency vulnerabilities
  - Scans code for security issues
  - Scans Docker images

### 2. View Pipeline Status

1. Go to your GitHub repository
2. Click on the **"Actions"** tab
3. You'll see the running workflows
4. Click on any workflow to see detailed logs

### 3. Pipeline Stages

```
┌─────────────────────┐
│   Push to GitHub    │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  Backend Tests      │ ← PostgreSQL + Redis services
│  - Lint             │
│  - Unit Tests       │
│  - Coverage         │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  Frontend Tests     │
│  - Lint             │
│  - Type Check       │
│  - Unit Tests       │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  Build Apps         │
│  - Backend Build    │
│  - Frontend Build   │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  Docker Build       │ ← Only on main branch
│  - Build Images     │
│  - Push to Registry │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  Deploy             │ ← Only on main branch
│  - Production       │
└─────────────────────┘
```

---

## Setting Up GitHub Secrets

For the CI/CD pipeline to work fully, you need to set up secrets:

### Required Secrets

1. Go to your repository on GitHub
2. Click **Settings** → **Secrets and variables** → **Actions**
3. Click **"New repository secret"**
4. Add these secrets:

| Secret Name | Description | Example |
|-------------|-------------|---------|
| `DOCKER_USERNAME` | Docker Hub username | `your-dockerhub-username` |
| `DOCKER_PASSWORD` | Docker Hub password/token | `dckr_pat_xxxxx` |
| `VITE_API_URL` | Production API URL | `https://api.yourdomain.com` |

### Optional Secrets (for deployment)

Add these if you're deploying to cloud providers:

**For AWS:**
- `AWS_ACCESS_KEY_ID`
- `AWS_SECRET_ACCESS_KEY`
- `AWS_REGION`

**For Azure:**
- `AZURE_CREDENTIALS`

**For GCP:**
- `GCP_SA_KEY`

---

## Branch Protection (Recommended)

Protect your main branch to require CI/CD checks:

1. Go to **Settings** → **Branches**
2. Click **"Add rule"** for `main` branch
3. Enable:
   - ☑️ Require status checks to pass before merging
   - ☑️ Require branches to be up to date before merging
   - Select: `backend-test`, `frontend-test`, `backend-build`, `frontend-build`
   - ☑️ Require pull request reviews before merging

---

## Troubleshooting

### Push Rejected

```bash
# If you get "failed to push some refs"
git pull origin main --rebase
git push -u origin main
```

### Authentication Failed

**Using HTTPS:**
```bash
# Use Personal Access Token (PAT) instead of password
# Generate PAT: GitHub Settings → Developer settings → Personal access tokens → Tokens (classic)
# Use PAT as password when prompted
```

**Using SSH (Recommended):**
```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your.email@example.com"

# Add to SSH agent
ssh-add ~/.ssh/id_ed25519

# Add public key to GitHub
# Copy: cat ~/.ssh/id_ed25519.pub
# Add: GitHub Settings → SSH and GPG keys → New SSH key

# Change remote to SSH
git remote set-url origin git@github.com:YOUR_USERNAME/hr-dashboard.git
```

### CI/CD Pipeline Fails

1. **Check Logs**: Go to Actions tab and click on failed job
2. **Common Issues**:
   - Missing secrets → Add required secrets
   - Test failures → Fix code and push again
   - Build errors → Check dependencies

---

## Daily Development Workflow

### Making Changes

```bash
# Create feature branch
git checkout -b feature/your-feature-name

# Make changes to files
# ...

# Stage and commit
git add .
git commit -m "feat: add new feature"

# Push to GitHub
git push origin feature/your-feature-name
```

### Create Pull Request

1. Go to GitHub repository
2. Click **"Pull requests"** → **"New pull request"**
3. Select your feature branch
4. Click **"Create pull request"**
5. CI/CD will automatically run on your PR
6. Merge after tests pass and review is approved

### Update Main Branch

```bash
# Switch to main
git checkout main

# Pull latest changes
git pull origin main

# Delete feature branch (optional)
git branch -d feature/your-feature-name
```

---

## Useful Git Commands

```bash
# View status
git status

# View commit history
git log --oneline

# View remote repositories
git remote -v

# View all branches
git branch -a

# Undo last commit (keep changes)
git reset --soft HEAD~1

# Discard all local changes
git reset --hard HEAD

# View differences
git diff

# Create and switch to new branch
git checkout -b branch-name

# Switch branches
git checkout branch-name

# Delete branch
git branch -d branch-name

# Push all branches
git push --all origin

# Pull with rebase
git pull --rebase origin main
```

---

## Next Steps

After successfully pushing to GitHub:

1. ✅ Verify CI/CD pipeline runs successfully
2. ✅ Check code coverage reports
3. ✅ Review security scan results
4. ✅ Set up deployment environment
5. ✅ Configure production secrets
6. ✅ Enable branch protection
7. ✅ Start developing features!

---

## Getting Help

- **Git Issues**: https://git-scm.com/doc
- **GitHub Actions**: https://docs.github.com/en/actions
- **Project Setup**: See [SETUP.md](SETUP.md)
- **Support**: Create an issue in the repository