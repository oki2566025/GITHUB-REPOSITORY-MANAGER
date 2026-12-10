@echo off
chcp 65001 >nul
title FORCE GIT UPLOAD

git init

set /p REPO=<"%~dp0REPO.txt"
cd /d "%~dp0"

git remote get-url origin >nul 2>&1
if errorlevel 1 git remote add origin "%REPO%"
git remote set-url origin "%REPO%"

:MENU
cls
echo ==========================================
echo          CHOIX DU DEPOT DISTANT
echo ==========================================
echo.
echo GITHUB (origin)
echo.

set "REMOTE=origin"

git add -A
git commit -m "upd"
git branch -M main
git push -u %REMOTE% main --force

echo.
echo UPLOAD TERMINE !
echo DEPOT UTILISE : %REMOTE%
pause
goto MENU