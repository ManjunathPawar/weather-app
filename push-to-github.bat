@echo off
REM Batch script to push Weather Forecast app to GitHub
REM Run: push-to-github.bat

echo ========================================
echo   Pushing Weather App to GitHub
echo ========================================
echo.

REM Change to script directory
cd /d "%~dp0"

REM Step 1: Initialize git
echo [1/6] Checking git...
if not exist .git (
    echo       Initializing repository...
    git init >nul 2>&1
)
echo       Git ready

REM Step 2: Configure remote
echo [2/6] Configuring remote...
git remote remove origin >nul 2>&1
git remote add origin https://github.com/ManjunathPawar/weather-app.git >nul 2>&1
if errorlevel 1 (
    git remote set-url origin https://github.com/ManjunathPawar/weather-app.git
)
echo       Remote configured

REM Step 3: Stage files
echo [3/6] Staging files...
git add . >nul 2>&1
echo       Files staged

REM Step 4: Commit
echo [4/6] Committing...
git commit -m "Initial commit: Weather Forecast app - React, Weatherstack API, glassmorphic UI" >nul 2>&1
if errorlevel 1 (
    echo       Nothing new to commit (or already committed)
) else (
    echo       Committed
)

REM Step 5: Set branch
echo [5/6] Setting main branch...
git branch -M main >nul 2>&1
echo       Branch set to main

REM Step 6: Push
echo [6/6] Pushing to GitHub...
echo       (You may be prompted for credentials)
echo.
git push -u origin main

if errorlevel 1 (
    echo.
    echo ========================================
    echo   Push failed
    echo ========================================
    echo.
    echo Common solutions:
    echo 1. Authentication: Use Personal Access Token
    echo    Get token: https://github.com/settings/tokens
    echo 2. Try manually: git push -u origin main
) else (
    echo.
    echo ========================================
    echo   SUCCESS! App pushed to GitHub!
    echo ========================================
    echo.
    echo Repository: https://github.com/ManjunathPawar/weather-app
)

echo.
pause
