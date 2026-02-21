# 📥 Install Git on Windows - Step by Step

## ❌ Error You're Seeing

```
git : The term 'git' is not recognized...
```

This means Git is NOT installed on your computer.

---

## ✅ Solution: Install Git

### Step 1: Download Git

**Go to**: https://git-scm.com/download/win

The download should start automatically.

**File name**: `Git-2.xx.x-64-bit.exe` (around 50MB)

---

### Step 2: Install Git

1. **Run the downloaded file** (Git-2.xx.x-64-bit.exe)
2. Click **"Next"** through the installation
3. **Use these settings** (or just keep defaults):

**Select Components:**
- ✅ Windows Explorer integration
- ✅ Git Bash Here
- ✅ Git GUI Here
- ✅ Associate .git* files

**Choosing the default editor:**
- Select: **"Use Notepad as Git's default editor"** (easiest)

**Adjusting PATH environment:**
- Select: **"Git from the command line and also from 3rd-party software"** (recommended)

**Choosing HTTPS transport:**
- Select: **"Use the OpenSSL library"**

**Configuring line endings:**
- Select: **"Checkout Windows-style, commit Unix-style"**

**Configuring terminal emulator:**
- Select: **"Use MinTTY"**

**Extra options:**
- ✅ Enable file system caching
- ✅ Enable Git Credential Manager

4. Click **"Install"**
5. Wait for installation (1-2 minutes)
6. Click **"Finish"**

---

### Step 3: Verify Installation

**Close and reopen** Command Prompt or PowerShell (important!)

Then run:
```bash
git --version
```

You should see:
```
git version 2.xx.x
```

✅ Git is now installed!

---

### Step 4: Configure Git

Run these commands (replace with your info):
```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

Example:
```bash
git config --global user.name "Asfak"
git config --global user.email "asfak@example.com"
```

---

### Step 5: Now Push to GitHub

Navigate to your project:
```bash
cd C:\xampp\htdocs\AshTha
```

Run these commands:
```bash
git init
git add .
git commit -m "Initial commit: AshTha anniversary website"
```

Then create GitHub repository and push:
```bash
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
git push -u origin master
```

---

## 🎯 Quick Installation Summary

1. Download: https://git-scm.com/download/win
2. Install with default settings
3. Close and reopen terminal
4. Run: `git --version` to verify
5. Configure with your name and email
6. Start using Git!

---

## 📱 Alternative: GitHub Desktop (No Git Installation Needed)

If you prefer a visual interface:

### Download GitHub Desktop
**Go to**: https://desktop.github.com/

### Install and Use
1. Download and install GitHub Desktop
2. Login with your GitHub account
3. Click **"Add"** → **"Add existing repository"**
4. Browse to: `C:\xampp\htdocs\AshTha`
5. Click **"Publish repository"**
6. Choose **"Private"** repository
7. Click **"Publish"**
8. Done! ✅

**Benefits:**
- No command line needed
- Visual interface
- Easier for beginners
- Includes Git automatically

---

## 🆘 Troubleshooting

### Git still not recognized after install?
1. Close ALL terminal windows
2. Open NEW Command Prompt
3. Try `git --version` again

### Still not working?
1. Restart your computer
2. Try again

### Want to check if Git is in PATH?
Run:
```bash
where git
```

Should show: `C:\Program Files\Git\cmd\git.exe`

---

## ✅ After Git is Installed

Follow these guides:
- **GIT_PUSH_GUIDE.md** - Complete Git guide
- **GITHUB_COMMANDS.txt** - Quick command reference

---

**Choose your method:**
- **Option A**: Install Git (command line) - More powerful
- **Option B**: Install GitHub Desktop (GUI) - Easier for beginners

Both work perfectly! Which do you prefer?
