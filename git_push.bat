@echo off
echo ===== Git Auto Push Script =====

:: Fetch latest changes
echo [1] Fetching...
git fetch

:: Add all changes
echo [2] Adding all files...
git add .

:: Commit with message
set /p msg="Nhap commit message: "
if "%msg%"=="" set msg=File moi add vao

echo [3] Committing...
git commit -m "%msg%"

:: Push to current branch
echo [4] Pushing...
git push

echo ===== DONE =====
pause