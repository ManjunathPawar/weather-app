# Fix Common Issues and Push Script
# This script fixes common git issues and pushes to GitHub

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  FIX & PUSH TO GITHUB" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$ErrorActionPreference = "Continue"
Set-Location $PSScriptRoot

# Step 1: Verify Git is installed
Write-Host "[STEP 1] Checking Git installation..." -ForegroundColor Yellow
try {
    $null = git --version 2>&1
    Write-Host "    ✓ Git is installed" -ForegroundColor Green
} catch {
    Write-Host "    ✗ ERROR: Git is not installed!" -ForegroundColor Red
    Write-Host "    Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "    Then run this script again." -ForegroundColor Yellow
    pause
    exit 1
}

# Step 2: Initialize repository if needed
Write-Host "`n[STEP 2] Checking repository..." -ForegroundColor Yellow
if (-not (Test-Path .git)) {
    Write-Host "    Initializing git repository..." -ForegroundColor Gray
    git init
    if ($LASTEXITCODE -ne 0) {
        Write-Host "    ✗ ERROR: Failed to initialize repository" -ForegroundColor Red
        pause
        exit 1
    }
    Write-Host "    ✓ Repository initialized" -ForegroundColor Green
} else {
    Write-Host "    ✓ Repository already initialized" -ForegroundColor Green
}

# Step 3: Configure remote
Write-Host "`n[STEP 3] Configuring remote..." -ForegroundColor Yellow
$remoteUrl = "https://github.com/ManjunathPawar/weather-app.git"

# Remove existing origin if present
git remote remove origin 2>$null

# Add remote
git remote add origin $remoteUrl 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) {
    # Try setting URL instead
    git remote set-url origin $remoteUrl 2>&1 | Out-Null
}
Write-Host "    ✓ Remote configured: $remoteUrl" -ForegroundColor Green

# Step 4: Stage all files
Write-Host "`n[STEP 4] Staging files..." -ForegroundColor Yellow
git add . 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) {
    Write-Host "    ⚠ Warning: Some files may not have been staged" -ForegroundColor Yellow
} else {
    Write-Host "    ✓ Files staged" -ForegroundColor Green
}

# Step 5: Check if there are changes to commit
Write-Host "`n[STEP 5] Checking for changes..." -ForegroundColor Yellow
$status = git status --porcelain 2>&1
if ($status -and -not ($status -match "fatal")) {
    Write-Host "    Changes detected, committing..." -ForegroundColor Gray
    
    # Configure git user if not set (prevents commit errors)
    $userName = git config user.name 2>&1
    $userEmail = git config user.email 2>&1
    
    if (-not $userName -or $userName -match "fatal") {
        Write-Host "    Configuring git user (required for commit)..." -ForegroundColor Gray
        git config user.name "ManjunathPawar" 2>&1 | Out-Null
        git config user.email "your-email@example.com" 2>&1 | Out-Null
        Write-Host "    ⚠ Note: Update email with: git config user.email 'your-email@example.com'" -ForegroundColor Yellow
    }
    
    git commit -m "Initial commit: Weather Forecast app - React, Weatherstack API, glassmorphic UI" 2>&1 | Out-Null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "    ✓ Committed successfully" -ForegroundColor Green
    } else {
        Write-Host "    ⚠ Commit may have failed (check output above)" -ForegroundColor Yellow
    }
} else {
    Write-Host "    ✓ No new changes to commit (already up to date)" -ForegroundColor Green
}

# Step 6: Set main branch
Write-Host "`n[STEP 6] Setting main branch..." -ForegroundColor Yellow
git branch -M main 2>&1 | Out-Null
Write-Host "    ✓ Branch set to main" -ForegroundColor Green

# Step 7: Push to GitHub
Write-Host "`n[STEP 7] Pushing to GitHub..." -ForegroundColor Yellow
Write-Host "    This may prompt for credentials..." -ForegroundColor Cyan
Write-Host "    Username: Your GitHub username" -ForegroundColor Cyan
Write-Host "    Password: Use Personal Access Token (NOT your GitHub password)" -ForegroundColor Cyan
Write-Host "    Get token: https://github.com/settings/tokens`n" -ForegroundColor Cyan

git push -u origin main 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n========================================" -ForegroundColor Green
    Write-Host "  ✓ SUCCESS! App pushed to GitHub!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "`nRepository: https://github.com/ManjunathPawar/weather-app" -ForegroundColor Cyan
} else {
    Write-Host "`n========================================" -ForegroundColor Red
    Write-Host "  ✗ PUSH FAILED" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    
    Write-Host "`nCommon Issues & Solutions:" -ForegroundColor Yellow
    
    Write-Host "`n1. AUTHENTICATION ERROR:" -ForegroundColor Cyan
    Write-Host "   → Use Personal Access Token instead of password" -ForegroundColor White
    Write-Host "   → Create token: https://github.com/settings/tokens" -ForegroundColor White
    Write-Host "   → Select 'repo' scope" -ForegroundColor White
    Write-Host "   → Copy token and use as password when prompted" -ForegroundColor White
    
    Write-Host "`n2. REPOSITORY ACCESS ERROR:" -ForegroundColor Cyan
    Write-Host "   → Ensure repository exists: https://github.com/ManjunathPawar/weather-app" -ForegroundColor White
    Write-Host "   → Ensure you have write access to the repository" -ForegroundColor White
    
    Write-Host "`n3. NETWORK ERROR:" -ForegroundColor Cyan
    Write-Host "   → Check your internet connection" -ForegroundColor White
    Write-Host "   → Try again: git push -u origin main" -ForegroundColor White
    
    Write-Host "`n4. BRANCH CONFLICT:" -ForegroundColor Cyan
    Write-Host "   → If repository has content, try: git pull origin main --allow-unrelated-histories" -ForegroundColor White
    Write-Host "   → Then: git push -u origin main" -ForegroundColor White
}

Write-Host "`nPress any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
