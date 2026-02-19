# Git Setup Instructions

## Quick Setup (Run these commands in PowerShell)

```powershell
# Navigate to project directory
cd "e:\My Apps\Weather Forecast"

# Initialize git (if not already done)
git init

# Add remote repository
git remote add origin https://github.com/ManjunathPawar/weather-app.git
# If remote already exists, use: git remote set-url origin https://github.com/ManjunathPawar/weather-app.git

# Stage all files
git add .

# Commit
git commit -m "Initial commit: Weather Forecast app with glassmorphic UI"

# Set main branch
git branch -M main

# Push to GitHub
git push -u origin main
```

## Troubleshooting

### If you get "remote origin already exists":
```powershell
git remote remove origin
git remote add origin https://github.com/ManjunathPawar/weather-app.git
```

### If you get authentication errors:
1. Use GitHub Personal Access Token instead of password
2. Generate token: https://github.com/settings/tokens
3. Use token as password when prompted

### If you get "nothing to commit":
```powershell
# Check what files are tracked
git status

# Force add all files
git add -f .
```

### If git is not installed:
Download from: https://git-scm.com/download/win

## Files NOT pushed (protected by .gitignore):
- `.env` - Contains your API key (safe!)
- `node_modules/` - Dependencies
- `dist/` - Build output
- `*.log` - Log files
