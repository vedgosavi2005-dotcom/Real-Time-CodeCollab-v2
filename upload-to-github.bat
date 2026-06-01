@echo off
cd /d "%~dp0"
echo Uploading Real-Time Code Collaboration to GitHub...
echo.

git remote set-url origin https://github.com/vedgosavi2005-dotcom/Real-Time-CodeCollab.git
git add -A
git status
echo.
git commit -m "Initial commit: Real-Time Code Collaboration platform" 2>nul
if errorlevel 1 echo (No new changes to commit, or commit skipped.)
echo.
git branch -M main
git push -u origin main
if errorlevel 1 (
  echo.
  echo Push failed. Sign in with: gh auth login
  echo Or use Git Credential Manager when prompted for username/password.
  pause
  exit /b 1
)
echo.
echo Done! Repo: https://github.com/vedgosavi2005-dotcom/Real-Time-CodeCollab
pause
