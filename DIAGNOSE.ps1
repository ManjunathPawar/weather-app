# Comprehensive Diagnostic Script
# This will help identify the exact issue

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  GIT DIAGNOSTIC REPORT" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$ErrorActionPreference = "Continue"
Set-Location $PSScriptRoot

# 1. Check current directory
Write-Host "[1] Current Directory:" -ForegroundColor Yellow
Write-Host "    $(Get-Location)" -ForegroundColor White
Write-Host ""

# 2. Check if Git is installed
Write-Host "[2] Git Installation:" -ForegroundColor Yellow
try {
    $gitVersion = git --version 2>&1
    Write-Host "    ✓ Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "    ✗ Git NOT found: $_" -ForegroundColor Red
    Write-Host "    → Solution: Install Git from https://git-scm.com/download/win" -ForegroundColor Yellow
}
Write-Host ""

# 3. Check if repository is initialized
Write-Host "[3] Git Repository Status:" -ForegroundColor Yellow
if (Test-Path .git) {
    Write-Host "    ✓ Git repository initialized" -ForegroundColor Green
    
    # Check git status
    Write-Host "    Checking git status..." -ForegroundColor Gray
    $status = git status 2>&1
    Write-Host "    $status" -ForegroundColor White
} else {
    Write-Host "    ✗ Git repository NOT initialized" -ForegroundColor Red
    Write-Host "    → Solution: Run 'git init'" -ForegroundColor Yellow
}
Write-Host ""

# 4. Check remote configuration
Write-Host "[4] Remote Configuration:" -ForegroundColor Yellow
$remotes = git remote -v 2>&1
if ($remotes -match "weather-app") {
    Write-Host "    ✓ Remote configured:" -ForegroundColor Green
    Write-Host "    $remotes" -ForegroundColor White
} else {
    Write-Host "    ✗ Remote NOT configured" -ForegroundColor Red
    Write-Host "    → Solution: Run 'git remote add origin https://github.com/ManjunathPawar/weather-app.git'" -ForegroundColor Yellow
}
Write-Host ""

# 5. Check staged/unstaged files
Write-Host "[5] File Status:" -ForegroundColor Yellow
if (Test-Path .git) {
    $staged = git diff --cached --name-only 2>&1
    $unstaged = git diff --name-only 2>&1
    $untracked = git ls-files --others --exclude-standard 2>&1
    
    if ($staged) {
        Write-Host "    ✓ Staged files: $($staged.Count)" -ForegroundColor Green
    } else {
        Write-Host "    ⚠ No staged files" -ForegroundColor Yellow
    }
    
    if ($unstaged) {
        Write-Host "    ⚠ Unstaged files: $($unstaged.Count)" -ForegroundColor Yellow
    }
    
    if ($untracked) {
        Write-Host "    ⚠ Untracked files: $($untracked.Count)" -ForegroundColor Yellow
        Write-Host "    → Solution: Run 'git add .' to stage files" -ForegroundColor Yellow
    }
} else {
    Write-Host "    ⚠ Cannot check (repository not initialized)" -ForegroundColor Yellow
}
Write-Host ""

# 6. Check commits
Write-Host "[6] Commit History:" -ForegroundColor Yellow
if (Test-Path .git) {
    $commits = git log --oneline -5 2>&1
    if ($commits -and -not ($commits -match "fatal")) {
        Write-Host "    ✓ Recent commits:" -ForegroundColor Green
        Write-Host "    $commits" -ForegroundColor White
    } else {
        Write-Host "    ⚠ No commits yet" -ForegroundColor Yellow
        Write-Host "    → Solution: Run 'git commit -m \"Initial commit\"'" -ForegroundColor Yellow
    }
} else {
    Write-Host "    ⚠ Cannot check (repository not initialized)" -ForegroundColor Yellow
}
Write-Host ""

# 7. Check branch
Write-Host "[7] Branch Information:" -ForegroundColor Yellow
if (Test-Path .git) {
    $branch = git branch --show-current 2>&1
    $allBranches = git branch 2>&1
    if ($branch) {
        Write-Host "    ✓ Current branch: $branch" -ForegroundColor Green
        Write-Host "    All branches:" -ForegroundColor Gray
        Write-Host "    $allBranches" -ForegroundColor White
    } else {
        Write-Host "    ⚠ No branch set" -ForegroundColor Yellow
        Write-Host "    → Solution: Run 'git branch -M main'" -ForegroundColor Yellow
    }
} else {
    Write-Host "    ⚠ Cannot check (repository not initialized)" -ForegroundColor Yellow
}
Write-Host ""

# 8. Check .gitignore
Write-Host "[8] .gitignore Status:" -ForegroundColor Yellow
if (Test-Path .gitignore) {
    Write-Host "    ✓ .gitignore exists" -ForegroundColor Green
    $envInIgnore = Select-String -Path .gitignore -Pattern "\.env" -Quiet
    if ($envInIgnore) {
        Write-Host "    ✓ .env is properly ignored (safe!)" -ForegroundColor Green
    } else {
        Write-Host "    ⚠ .env might not be ignored" -ForegroundColor Yellow
    }
} else {
    Write-Host "    ✗ .gitignore missing" -ForegroundColor Red
}
Write-Host ""

# 9. Test push (dry run)
Write-Host "[9] Push Test:" -ForegroundColor Yellow
if (Test-Path .git) {
    $remote = git remote get-url origin 2>&1
    if ($remote -and -not ($remote -match "fatal")) {
        Write-Host "    Remote URL: $remote" -ForegroundColor White
        Write-Host "    → To push: Run 'git push -u origin main'" -ForegroundColor Cyan
        Write-Host "    → If auth fails: Use Personal Access Token from https://github.com/settings/tokens" -ForegroundColor Cyan
    } else {
        Write-Host "    ⚠ Remote not configured" -ForegroundColor Yellow
    }
} else {
    Write-Host "    ⚠ Cannot test (repository not initialized)" -ForegroundColor Yellow
}
Write-Host ""

# 10. Summary and recommendations
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  SUMMARY & RECOMMENDATIONS" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

$issues = @()
$fixes = @()

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    $issues += "Git is not installed"
    $fixes += "Install Git from https://git-scm.com/download/win"
}

if (-not (Test-Path .git)) {
    $issues += "Repository not initialized"
    $fixes += "Run: git init"
}

if (Test-Path .git) {
    $remotes = git remote -v 2>&1
    if (-not ($remotes -match "weather-app")) {
        $issues += "Remote not configured"
        $fixes += "Run: git remote add origin https://github.com/ManjunathPawar/weather-app.git"
    }
    
    $status = git status --porcelain 2>&1
    if ($status -and -not ($status -match "fatal")) {
        $issues += "Files not staged/committed"
        $fixes += "Run: git add . && git commit -m \"Initial commit\""
    }
}

if ($issues.Count -eq 0) {
    Write-Host "✓ Everything looks good! Ready to push." -ForegroundColor Green
    Write-Host "`nRun: git push -u origin main" -ForegroundColor Cyan
} else {
    Write-Host "Issues found:" -ForegroundColor Yellow
    foreach ($issue in $issues) {
        Write-Host "  • $issue" -ForegroundColor Red
    }
    Write-Host "`nFixes:" -ForegroundColor Yellow
    foreach ($fix in $fixes) {
        Write-Host "  → $fix" -ForegroundColor Cyan
    }
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
