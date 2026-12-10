@echo off
chcp 65001 >nul
title TELECHARGEMENT DEPOT GTA HUB

set /p REPO=<"%~dp0REPO.txt"
cd /d "%~dp0"

git remote get-url origin >nul 2>&1
if errorlevel 1 (
    git remote add origin "%REPO%"
) else (
    git remote set-url origin "%REPO%"
)

echo ==========================================
echo       CHOIX DU DEPOT DISTANT
echo ==========================================
echo.
echo GITHUB (origin)
echo.

set "REMOTE=origin"

echo.
echo Recuperation du depot distant...
git fetch %REMOTE%

echo Extraction des fichiers dans le dossier actuel...
git checkout %REMOTE%/main -- .

echo.
echo TELECHARGEMENT TERMINE !
echo Fichiers extraits ici :
echo %CD%
pause