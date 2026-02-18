@echo off
REM HR Dashboard - Git Setup Script for Windows
REM This script initializes Git, commits all files, and prepares for push

setlocal enabledelayedexpansion

echo.
echo ========================================
echo   HR Dashboard - Git Setup (Windows)
echo ========================================
echo.

REM Check if git is installed
where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Git is not installed. Please install Git first.
    echo Download from: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo [INFO] Step 1: Checking current directory...
if not exist "package.json" (
    echo [ERROR] package.json not found. Please run this script from the project root.
    pause
    exit /b 1
)
echo [OK] In correct directory
echo.

REM Check if already a git repository
if exist ".git" (
    echo [WARNING] Git repository already exists.
    set /p "reinit=Do you want to reinitialize? (y/N): "
    if /i "!reinit!"=="y" (
        rmdir /s /q .git
        echo [OK] Removed existing .git directory
    ) else (
        echo [INFO] Keeping existing repository.
    )
)

REM Initialize git if needed
if not exist ".git" (
    echo [INFO] Step 2: Initializing Git repository...
    git init
    echo [OK] Git repository initialized
    echo.
)

REM Configure git user (if not already configured)
echo [INFO] Step 3: Configuring Git user...
for /f "delims=" %%i in ('git config user.name') do set git_username=%%i
if "!git_username!"=="" (
    set /p "git_username=Enter your Git username: "
    git config user.name "!git_username!"
)
for /f "delims=" %%i in ('git config user.email') do set git_email=%%i
if "!git_email!"=="" (
    set /p "git_email=Enter your Git email: "
    git config user.email "!git_email!"
)
for /f "delims=" %%i in ('git config user.name') do set display_name=%%i
for /f "delims=" %%i in ('git config user.email') do set display_email=%%i
echo [OK] Git user configured
echo   Name: !display_name!
echo   Email: !display_email!
echo.

REM Add all files
echo [INFO] Step 4: Adding all files to Git...
git add .
echo [OK] All files added
echo.

REM Show status
echo [INFO] Step 5: Git status:
git status --short
echo.

REM Create initial commit
echo [INFO] Step 6: Creating initial commit...
git commit -m "Initial commit: HR Dashboard with complete CI/CD setup" -m "" -m "- Backend: NestJS + Prisma + PostgreSQL" -m "- Frontend: React + TypeScript + Material-UI" -m "- Docker: Multi-service orchestration" -m "- CI/CD: GitHub Actions with testing and security scans" -m "- Database: Complete schema with 9 models" -m "- Documentation: README, SETUP guide included"
echo [OK] Initial commit created
echo.

REM Get repository URL
echo [INFO] Step 7: Adding remote repository...
echo.
echo Please provide your GitHub repository URL.
echo Example formats:
echo   - https://github.com/username/repo-name.git
echo   - git@github.com:username/repo-name.git
echo.
set /p "repo_url=Enter your repository URL (or press Enter to skip): "

if not "!repo_url!"=="" (
    REM Check if origin already exists
    git remote | findstr /c:"origin" >nul 2>nul
    if !ERRORLEVEL! EQU 0 (
        echo [WARNING] Remote 'origin' already exists. Updating...
        git remote set-url origin "!repo_url!"
    ) else (
        git remote add origin "!repo_url!"
    )
    echo [OK] Remote repository added
    echo   Origin: !repo_url!
    echo.
    
    REM Get current branch
    for /f "delims=" %%i in ('git branch --show-current') do set current_branch=%%i
    echo Current branch: !current_branch!
    set /p "push_confirm=Push to branch '!current_branch!'? (Y/n): "
    if /i not "!push_confirm!"=="n" (
        echo.
        echo [INFO] Step 8: Pushing to remote repository...
        echo.
        echo Running: git push -u origin !current_branch!
        echo.
        
        git push -u origin !current_branch!
        if !ERRORLEVEL! EQU 0 (
            echo.
            echo [OK] Code pushed successfully!
            echo.
            echo ========================================
            echo   Setup complete!
            echo ========================================
            echo.
            echo Next steps:
            echo   1. Visit your repository on GitHub
            echo   2. GitHub Actions will automatically run the CI/CD pipeline
            echo   3. Check the 'Actions' tab to see the pipeline progress
            echo.
            echo To set up GitHub secrets for deployment:
            echo   - Go to Settings ^> Secrets and variables ^> Actions
            echo   - Add required secrets (DOCKER_USERNAME, DOCKER_PASSWORD, etc.^)
        ) else (
            echo.
            echo [WARNING] Push failed. You may need to:
            echo   1. Check your Git credentials
            echo   2. Ensure the repository exists on GitHub
            echo   3. Verify you have push access
            echo.
            echo To push manually, run:
            echo   git push -u origin !current_branch!
        )
    ) else (
        echo.
        echo [INFO] Skipped push. To push manually, run:
        echo   git push -u origin !current_branch!
    )
) else (
    echo [INFO] Skipped remote repository setup.
    echo.
    echo To add remote later, run:
    echo   git remote add origin ^<your-repo-url^>
    echo   git push -u origin main
)

echo.
echo ========================================
echo [OK] Git setup complete!
echo ========================================
echo.
echo Repository summary:
git log --oneline -1
echo.
for /f %%i in ('git ls-files ^| find /c /v ""') do set file_count=%%i
echo Files tracked: !file_count!
echo.

pause