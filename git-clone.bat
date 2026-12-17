@echo off
title GitHub Clone
echo.
set /p url=Colle le lien GitHub :
git clone %url%
echo.
pause
