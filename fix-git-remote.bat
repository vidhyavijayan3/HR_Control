@echo off
REM Fix Git Remote Error Script

echo.
echo ========================================
echo   Fixing Git Remote Error
echo ========================================
echo.

echo [INFO] Current remote configuration:
git remote -v
echo.

echo [INFO] Updating remote URL to: https://github.com/vidhyavijayan3/test.git
git remote set-url origin https://github.com/vidhyavijayan3/test.git

if %ERRORLEVEL% EQU 0 (
    echo [OK] Remote updated successfully!
    echo.
    echo [INFO] Updated remote configuration:
    git remote -v
    echo.
    echo ========================================
    echo   Next Steps:
    echo ========================================
    echo.
    echo 1. Verify your files are staged:
    echo    git status
    echo.
    echo 2. If not committed, commit your changes:
    echo    git add .
    echo    git commit -m "Initial commit: HR Dashboard"
    echo.
    echo 3. Push to GitHub:
    echo    git push -u origin main
    echo.
    echo    (Or use 'master' if that's your branch name)
    echo.
) else (
    echo [ERROR] Failed to update remote.
    echo.
    echo Try manually:
    echo   git remote remove origin
    echo   git remote add origin https://github.com/vidhyavijayan3/test.git
)

echo.
pause