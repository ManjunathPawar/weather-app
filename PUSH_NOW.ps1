# Simple one-command push script
# Right-click this file -> Run with PowerShell

$ErrorActionPreference = "Continue"
Set-Location $PSScriptRoot

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  Pushing Weather App to GitHub" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Step 1: Initialize git
Write-Host "[1/6] Checking git..." -ForegroundColor Yellow
if (-not (Test-Path .git)) {
    Write-Host "      Initializing repository..." -ForegroundColor Gray
    git init | Out-Null
}
Write-Host "      ✓ Git ready" -ForegroundColor Green

# Step 2: Configure remote
Write-Host "[2/6] Configuring remote..." -ForegroundColor Yellow
git remote remove origin 2>$null
git remote add origin https://github.com/ManjunathPawar/weather-app.git 2>$null
if ($LASTEXITCODE -ne 0) {
    git remote set-url origin https://github.com/ManjunathPawar/weather-app.git
}
Write-Host "      ✓ Remote configured" -ForegroundColor Green

# Step 3: Stage files
Write-Host "[3/6] Staging files..." -ForegroundColor Yellow
git add . 2>&1 | Out-Null
Write-Host "      ✓ Files staged" -ForegroundColor Green

# Step 4: Commit
Write-Host "[4/6] Committing..." -ForegroundColor Yellow
$commitMsg = "Initial commit: Weather Forecast app - React, Weatherstack API, glassmorphic UI"
git commit -m $commitMsg 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "      ✓ Committed" -ForegroundColor Green
} else {
    Write-Host "      ⚠ Nothing new to commit (or already committed)" -ForegroundColor Yellow
}

# Step 5: Set branch
Write-Host "[5/6] Setting main branch..." -ForegroundColor Yellow
git branch -M main 2>&1 | Out-Null
Write-Host "      ✓ Branch set to main" -ForegroundColor Green

# Step 6: Push
Write-Host "[6/6] Pushing to GitHub..." -ForegroundColor Yellow
Write-Host "      (You may be prompted for credentials)" -ForegroundColor Gray
Write-Host ""
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n========================================" -ForegroundColor Green
    Write-Host "  ✓ SUCCESS! App pushed to GitHub!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "`nRepository: https://github.com/ManjunathPawar/weather-app" -ForegroundColor Cyan
} else {
    Write-Host "`n========================================" -ForegroundColor Red
    Write-Host "  ✗ Push failed" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "`nCommon solutions:" -ForegroundColor Yellow
    Write-Host "1. Authentication: Use Personal Access Token" -ForegroundColor Yellow
    Write-Host "   Get token: https://github.com/settings/tokens" -ForegroundColor Cyan
    Write-Host "2. Try manually: git push -u origin main" -ForegroundColor Yellow
}

Write-Host "`nPress any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
