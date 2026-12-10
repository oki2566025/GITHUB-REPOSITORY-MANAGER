@echo off
chcp 65001 >nul
title FORCE GIT UPLOAD
git init
git remote add origin "%REPO%"

set "REPO=https://git.gtahub.st/oki25660/GTAHUB-REPOSITORY-MANAGER.git"

cd /d "%~dp0"

git remote add origin "%REPO%"
git add -A
git commit -m "upd"
git branch -M main
git push -u origin main --force
