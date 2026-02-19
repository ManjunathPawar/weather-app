# Quick verification script
Write-Host "=== Project Verification ===" -ForegroundColor Cyan

# Check required files
$requiredFiles = @(
    "package.json",
    "vite.config.js",
    "index.html",
    ".gitignore",
    "src/main.jsx",
    "src/App.jsx",
    "src/api/weatherstack.js"
)

Write-Host "`nChecking files..." -ForegroundColor Yellow
$missing = @()
foreach ($file in $requiredFiles) {
    if (Test-Path $file) {
        Write-Host "  ✓ $file" -ForegroundColor Green
    } else {
        Write-Host "  ✗ $file MISSING" -ForegroundColor Red
        $missing += $file
    }
}

if ($missing.Count -eq 0) {
    Write-Host "`n✓ All required files present!" -ForegroundColor Green
} else {
    Write-Host "`n✗ Missing files: $($missing -join ', ')" -ForegroundColor Red
}

# Check .env
Write-Host "`nChecking .env..." -ForegroundColor Yellow
if (Test-Path ".env") {
    $envContent = Get-Content ".env" -Raw
    if ($envContent -match "VITE_WEATHERSTACK_ACCESS_KEY") {
        Write-Host "  ✓ .env file exists with API key" -ForegroundColor Green
    } else {
        Write-Host "  ⚠ .env exists but API key not found" -ForegroundColor Yellow
    }
} else {
    Write-Host "  ⚠ .env file not found (create from .env.example)" -ForegroundColor Yellow
}

# Check git
Write-Host "`nChecking git..." -ForegroundColor Yellow
try {
    $gitVersion = git --version 2>&1
    Write-Host "  ✓ Git installed: $gitVersion" -ForegroundColor Green
    
    if (Test-Path ".git") {
        Write-Host "  ✓ Git repository initialized" -ForegroundColor Green
        
        $remotes = git remote -v 2>&1
        if ($remotes -match "weather-app") {
            Write-Host "  ✓ GitHub remote configured" -ForegroundColor Green
        } else {
            Write-Host "  ⚠ GitHub remote not configured" -ForegroundColor Yellow
            Write-Host "    Run: git remote add origin https://github.com/ManjunathPawar/weather-app.git" -ForegroundColor Cyan
        }
    } else {
        Write-Host "  ⚠ Git repository not initialized" -ForegroundColor Yellow
        Write-Host "    Run: git init" -ForegroundColor Cyan
    }
} catch {
    Write-Host "  ✗ Git not found" -ForegroundColor Red
    Write-Host "    Download from: https://git-scm.com/download/win" -ForegroundColor Yellow
}

Write-Host "`n=== Done ===" -ForegroundColor Cyan
