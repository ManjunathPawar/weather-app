# Troubleshooting Guide

## Common Issues and Solutions

### Issue 1: Terminal Shows Exit Code -1073740791

**What it means:**
- This is a Windows error code (STATUS_STACK_BUFFER_OVERRUN)
- Usually indicates the terminal environment has issues or commands aren't executing properly
- The terminal might not be returning output correctly

**Solution:**
Run the diagnostic script to see actual output:
```powershell
.\DIAGNOSE.ps1
```

---

### Issue 2: Git Not Found

**Symptoms:**
- "git: command not found"
- "Git is not installed"

**Solution:**
1. Download Git: https://git-scm.com/download/win
2. Install with default settings
3. Restart PowerShell/terminal
4. Verify: `git --version`

---

### Issue 3: Authentication Failed

**Symptoms:**
- "remote: Invalid username or password"
- "Authentication failed"

**Solution:**
GitHub no longer accepts passwords. Use a Personal Access Token:

1. Go to: https://github.com/settings/tokens
2. Click "Generate new token" → "Generate new token (classic)"
3. Name it (e.g., "Weather App")
4. Select scope: **`repo`** (full control of private repositories)
5. Click "Generate token"
6. **Copy the token immediately** (you won't see it again!)
7. When pushing, use:
   - **Username:** Your GitHub username
   - **Password:** Paste the token (not your GitHub password)

---

### Issue 4: Repository Not Initialized

**Symptoms:**
- "not a git repository"
- No `.git` folder

**Solution:**
```powershell
git init
```

---

### Issue 5: Remote Not Configured

**Symptoms:**
- "No remote configured"
- "fatal: No such remote 'origin'"

**Solution:**
```powershell
git remote add origin https://github.com/ManjunathPawar/weather-app.git
```

If remote exists but wrong URL:
```powershell
git remote set-url origin https://github.com/ManjunathPawar/weather-app.git
```

---

### Issue 6: Nothing to Commit

**Symptoms:**
- "nothing to commit, working tree clean"
- Files already committed

**Solution:**
This is OK! Just push:
```powershell
git push -u origin main
```

---

### Issue 7: Branch Name Issues

**Symptoms:**
- "fatal: A branch named 'main' already exists"
- Branch is named 'master' instead of 'main'

**Solution:**
```powershell
git branch -M main
```

---

### Issue 8: Push Rejected - Unrelated Histories

**Symptoms:**
- "refusing to merge unrelated histories"
- Repository has existing content (README, license, etc.)

**Solution:**
```powershell
git pull origin main --allow-unrelated-histories
git push -u origin main
```

---

### Issue 9: Files Not Staged

**Symptoms:**
- Files exist but git doesn't see them
- "nothing added to commit"

**Solution:**
```powershell
git add .
git status  # Verify files are staged
git commit -m "Initial commit"
```

---

### Issue 10: Git User Not Configured

**Symptoms:**
- "Please tell me who you are"
- Commit fails with user error

**Solution:**
```powershell
git config user.name "Your Name"
git config user.email "your-email@example.com"
```

---

## Quick Fix Script

Run this to fix most issues automatically:
```powershell
.\FIX_AND_PUSH.ps1
```

## Diagnostic Script

To see what's wrong:
```powershell
.\DIAGNOSE.ps1
```

## Manual Step-by-Step

If scripts don't work, run these commands one by one:

```powershell
# 1. Navigate to project
cd "e:\My Apps\Weather Forecast"

# 2. Initialize git (if needed)
git init

# 3. Configure user (if needed)
git config user.name "Your Name"
git config user.email "your-email@example.com"

# 4. Add remote
git remote add origin https://github.com/ManjunathPawar/weather-app.git

# 5. Stage files
git add .

# 6. Commit
git commit -m "Initial commit: Weather Forecast app"

# 7. Set branch
git branch -M main

# 8. Push (use Personal Access Token as password)
git push -u origin main
```

---

## Still Having Issues?

1. Run `.\DIAGNOSE.ps1` and share the output
2. Check browser console (F12) if app has errors
3. Verify GitHub repository exists and you have access
4. Ensure you're using Personal Access Token, not password
