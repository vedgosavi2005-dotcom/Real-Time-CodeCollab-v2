@echo off
cd /d "%~dp0"

echo ====================================
echo Uploading Project to GitHub...
echo ====================================
echo.

git add -A

git status
echo.

git commit -m "Project Update"

git branch -M main

git push -u origin main

echo.
echo ====================================
echo Upload Complete!
echo Repository:
echo https://github.com/vedgosavi2005-dotcom/Real-Time-CodeCollab-v2
echo ====================================

pause
