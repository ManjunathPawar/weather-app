# PowerShell script to push Weather Forecast app to GitHub
# Run: .\push-to-github.ps1

$ErrorActionPreference = "Stop"

Write-Host "=== Weather Forecast - GitHub Push Script ===" -ForegroundColor Cyan
Write-Host ""

# Change to script directory
Set-Location $PSScriptRoot
Write-Host "Current directory: $(Get-Location)" -ForegroundColor Green

# Check if git is installed
try {
    $gitVersion = git --version
    Write-Host "Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Git is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Download from: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

# Initialize git if needed
if (-not (Test-Path .git)) {
    Write-Host "`nInitializing git repository..." -ForegroundColor Yellow
    git init
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Failed to initialize git" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "`nGit repository already initialized" -ForegroundColor Green
}

# Configure remote
Write-Host "`nConfiguring remote repository..." -ForegroundColor Yellow
$remoteUrl = "https://github.com/ManjunathPawar/weather-app.git"

# Remove existing remote if present
git remote remove origin 2>$null

# Add remote
git remote add origin $remoteUrl
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to add remote" -ForegroundColor Red
    exit 1
}
Write-Host "Remote added: $remoteUrl" -ForegroundColor Green

# Stage files
Write-Host "`nStaging files..." -ForegroundColor Yellow
git add .
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: Failed to stage files" -ForegroundColor Red
    exit 1
}

# Check if there are changes to commit
$status = git status --porcelain
if ([string]::IsNullOrWhiteSpace($status)) {
    Write-Host "No changes to commit. Repository is up to date." -ForegroundColor Yellow
} else {
    Write-Host "Files staged successfully" -ForegroundColor Green
    
    # Commit
    Write-Host "`nCommitting changes..." -ForegroundColor Yellow
    git commit -m "Initial commit: Weather Forecast app - React, Weatherstack API, glassmorphic UI"
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Failed to commit" -ForegroundColor Red
        exit 1
    }
    Write-Host "Commit successful" -ForegroundColor Green
}

# Set main branch
Write-Host "`nSetting main branch..." -ForegroundColor Yellow
git branch -M main 2>$null

# Push to GitHub
Write-Host "`nPushing to GitHub..." -ForegroundColor Yellow
Write-Host "You may be prompted for GitHub credentials." -ForegroundColor Cyan
Write-Host "If asked for password, use a Personal Access Token:" -ForegroundColor Cyan
Write-Host "https://github.com/settings/tokens" -ForegroundColor Cyan
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n=== SUCCESS! ===" -ForegroundColor Green
    Write-Host "Your app has been pushed to GitHub!" -ForegroundColor Green
    Write-Host "Repository: $remoteUrl" -ForegroundColor Cyan
} else {
    Write-Host "`n=== PUSH FAILED ===" -ForegroundColor Red
    Write-Host "Common issues:" -ForegroundColor Yellow
    Write-Host "1. Authentication failed - use Personal Access Token instead of password" -ForegroundColor Yellow
    Write-Host "2. Repository doesn't exist or you don't have access" -ForegroundColor Yellow
    Write-Host "3. Network issues" -ForegroundColor Yellow
    Write-Host "`nTry running: git push -u origin main" -ForegroundColor Cyan
    exit 1
}

Write-Host "`nDone!" -ForegroundColor Green
