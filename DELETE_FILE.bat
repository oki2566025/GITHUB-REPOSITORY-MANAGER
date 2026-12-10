@echo off
chcp 65001 >nul
title GIT REMOTE FILE MANAGER

set /p REPO=<"%~dp0REPO.txt"
cd /d "%~dp0"

git remote get-url origin >nul 2>&1
if errorlevel 1 git remote add origin "%REPO%"
git remote set-url origin "%REPO%"

:MENU
cls
echo ==========================================
echo       SUPPRESSION DU DEPOT DISTANT
echo ==========================================
echo.
echo DEPOT GITHUB (origin)
echo.

git remote set-url origin "%REPO%"

git remote get-url origin >nul 2>&1
if errorlevel 1 git remote add origin "%REPO%"
git remote set-url origin "%REPO%"

set "REMOTE=origin"

git fetch %REMOTE%

set /a COUNT=0

for /f "delims=" %%F in ('git ls-tree -r --name-only %REMOTE%/main') do (
    set /a COUNT+=1
    call echo %%COUNT%%. %%F
    call set "FILE_%%COUNT%%=%%F"
)

echo.
echo ALL. SUPPRIMER TOUS LES FICHIERS DISTANTS
echo 0. QUITTER
echo.
echo Exemple : 1,3,5,8
echo.

set /p CHOICE=Numero(s) du fichier ou ALL :

if "%CHOICE%"=="0" exit /b
if /i "%CHOICE%"=="ALL" goto DELETE_ALL

set "SELECTION=%CHOICE:,= %"

for %%N in (%SELECTION%) do call :REMOVE_FILE %%N

goto COMMIT

:REMOVE_FILE
call set "SELECTED=%%FILE_%1%%"
if defined SELECTED git update-index --force-remove -- "%SELECTED%"
exit /b

:DELETE_ALL
echo.
echo Suppression de tous les fichiers de l'index Git...Veuillez patienter
git ls-tree -r --name-only %REMOTE%/main > "%TEMP%\git_remote_files.txt"

for /f "usebackq delims=" %%F in ("%TEMP%\git_remote_files.txt") do (
    git update-index --force-remove -- "%%F"
)

:COMMIT
git commit -m "Remove remote files"

git push %REMOTE% HEAD:main

echo.
echo SUPPRESSION DU DEPOT DISTANT TERMINEE !
echo TES FICHIERS LOCAUX SONT CONSERVES.
pause
goto MENU