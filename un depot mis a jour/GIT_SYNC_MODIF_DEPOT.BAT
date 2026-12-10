@echo off
chcp 65001 >nul
title GIT REMOTE TO LOCAL SYNC

set /p REPO=<"%~dp0REPO.txt"
cd /d "%~dp0"

git remote get-url origin >nul 2>&1
if errorlevel 1 git remote add origin "%REPO%"
git remote set-url origin "%REPO%"

echo ==========================================
echo       SYNCHRONISATION DU PROJET
echo ==========================================
echo.
echo GITHUB (origin)
echo.

set "REMOTE=origin"

echo.
echo Recuperation des modifications distantes...

git fetch %REMOTE%

if errorlevel 1 (
    echo ERREUR DE RECUPERATION.
    pause
    exit /b
)

echo.
echo Application des mises a jour du depot...

git pull %REMOTE% main

if errorlevel 1 (
    echo ERREUR DE SYNCHRONISATION.
    pause
    exit /b
)

echo.
echo ==========================================
echo       SYNCHRONISATION TERMINEE
echo ==========================================
pause