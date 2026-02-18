#!/bin/bash

# HR Dashboard - Git Setup Script
# This script initializes Git, commits all files, and prepares for push

set -e  # Exit on error

echo "🚀 HR Dashboard - Git Setup"
echo "================================"
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install Git first."
    exit 1
fi

echo -e "${BLUE}Step 1: Checking current directory...${NC}"
if [ ! -f "package.json" ]; then
    echo "❌ Error: package.json not found. Please run this script from the project root."
    exit 1
fi
echo -e "${GREEN}✓ In correct directory${NC}"
echo ""

# Check if already a git repository
if [ -d ".git" ]; then
    echo -e "${YELLOW}⚠️  Git repository already exists.${NC}"
    read -p "Do you want to reinitialize? (y/N): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm -rf .git
        echo -e "${GREEN}✓ Removed existing .git directory${NC}"
    else
        echo "Keeping existing repository."
    fi
fi

# Initialize git if needed
if [ ! -d ".git" ]; then
    echo -e "${BLUE}Step 2: Initializing Git repository...${NC}"
    git init
    echo -e "${GREEN}✓ Git repository initialized${NC}"
    echo ""
fi

# Configure git user (if not already configured)
echo -e "${BLUE}Step 3: Configuring Git user...${NC}"
if [ -z "$(git config user.name)" ]; then
    read -p "Enter your Git username: " git_username
    git config user.name "$git_username"
fi
if [ -z "$(git config user.email)" ]; then
    read -p "Enter your Git email: " git_email
    git config user.email "$git_email"
fi
echo -e "${GREEN}✓ Git user configured${NC}"
echo "  Name: $(git config user.name)"
echo "  Email: $(git config user.email)"
echo ""

# Add all files
echo -e "${BLUE}Step 4: Adding all files to Git...${NC}"
git add .
echo -e "${GREEN}✓ All files added${NC}"
echo ""

# Show status
echo -e "${BLUE}Step 5: Git status:${NC}"
git status --short
echo ""

# Create initial commit
echo -e "${BLUE}Step 6: Creating initial commit...${NC}"
git commit -m "Initial commit: HR Dashboard with complete CI/CD setup

- Backend: NestJS + Prisma + PostgreSQL
- Frontend: React + TypeScript + Material-UI
- Docker: Multi-service orchestration
- CI/CD: GitHub Actions with testing and security scans
- Database: Complete schema with 9 models
- Documentation: README, SETUP guide included"

echo -e "${GREEN}✓ Initial commit created${NC}"
echo ""

# Get repository URL
echo -e "${BLUE}Step 7: Adding remote repository...${NC}"
echo ""
echo "Please provide your GitHub repository URL."
echo "Example formats:"
echo "  - https://github.com/username/repo-name.git"
echo "  - git@github.com:username/repo-name.git"
echo ""
read -p "Enter your repository URL (or press Enter to skip): " repo_url

if [ -n "$repo_url" ]; then
    # Check if origin already exists
    if git remote | grep -q "^origin$"; then
        echo -e "${YELLOW}⚠️  Remote 'origin' already exists. Updating...${NC}"
        git remote set-url origin "$repo_url"
    else
        git remote add origin "$repo_url"
    fi
    echo -e "${GREEN}✓ Remote repository added${NC}"
    echo "  Origin: $repo_url"
    echo ""
    
    # Ask about branch name
    current_branch=$(git branch --show-current)
    echo "Current branch: $current_branch"
    read -p "Push to branch '$current_branch'? (Y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Nn]$ ]]; then
        echo ""
        echo -e "${BLUE}Step 8: Pushing to remote repository...${NC}"
        echo ""
        echo "Running: git push -u origin $current_branch"
        echo ""
        
        if git push -u origin "$current_branch"; then
            echo ""
            echo -e "${GREEN}✓ Code pushed successfully!${NC}"
            echo ""
            echo "🎉 Setup complete!"
            echo ""
            echo "Next steps:"
            echo "  1. Visit your repository on GitHub"
            echo "  2. GitHub Actions will automatically run the CI/CD pipeline"
            echo "  3. Check the 'Actions' tab to see the pipeline progress"
            echo ""
            echo "To set up GitHub secrets for deployment:"
            echo "  - Go to Settings > Secrets and variables > Actions"
            echo "  - Add required secrets (DOCKER_USERNAME, DOCKER_PASSWORD, etc.)"
        else
            echo ""
            echo -e "${YELLOW}⚠️  Push failed. You may need to:${NC}"
            echo "  1. Check your Git credentials"
            echo "  2. Ensure the repository exists on GitHub"
            echo "  3. Verify you have push access"
            echo ""
            echo "To push manually, run:"
            echo "  git push -u origin $current_branch"
        fi
    else
        echo ""
        echo -e "${YELLOW}Skipped push. To push manually, run:${NC}"
        echo "  git push -u origin $current_branch"
    fi
else
    echo -e "${YELLOW}Skipped remote repository setup.${NC}"
    echo ""
    echo "To add remote later, run:"
    echo "  git remote add origin <your-repo-url>"
    echo "  git push -u origin main"
fi

echo ""
echo "================================"
echo -e "${GREEN}✓ Git setup complete!${NC}"
echo ""
echo "Repository summary:"
git log --oneline -1
echo ""
echo "Files tracked: $(git ls-files | wc -l)"
echo ""