# 🚀 Push to GitHub Using Git - Complete Guide

## 📋 Prerequisites

1. **Git installed** on your computer
   - Download from: https://git-scm.com/downloads
   - Install with default settings

2. **GitHub account**
   - Sign up at: https://github.com/

3. **Git configured** with your details

---

## 🔧 Step 1: Install and Configure Git

### Check if Git is Installed
Open Command Prompt or Git Bash and run:
```bash
git --version
```

If you see a version number, Git is installed. If not, download and install it.

### Configure Git (First Time Only)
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

## 📦 Step 2: Create GitHub Repository

### On GitHub Website:
1. Go to: https://github.com/
2. Click the **"+"** icon (top right)
3. Select **"New repository"**
4. Fill in details:
   - **Repository name**: `AshTha-Love-Website` (or any name)
   - **Description**: `Romantic anniversary website for AshTha`
   - **Visibility**: Choose **Private** (to keep it secret!)
   - **DO NOT** check "Initialize with README"
5. Click **"Create repository"**

### Save Your Repository URL
You'll see something like:
```
https://github.com/YOUR_USERNAME/AshTha-Love-Website.git
```
Copy this URL!

---

## 💻 Step 3: Initialize Git in Your Project

### Open Git Bash or Command Prompt
Navigate to your project folder:
```bash
cd C:\xampp\htdocs\AshTha
```

### Initialize Git Repository
```bash
git init
```

You should see: `Initialized empty Git repository`

---

## 📝 Step 4: Add Files to Git

### Check Current Status
```bash
git status
```

This shows all files in your project.

### Add All Files
```bash
git add .
```

The `.` means "add everything"

### Verify Files Added
```bash
git status
```

You should see files in green (staged for commit)

---

## 💾 Step 5: Create First Commit

### Commit Your Files
```bash
git commit -m "Initial commit: AshTha anniversary website"
```

The `-m` flag adds a commit message.

---

## 🔗 Step 6: Connect to GitHub

### Add Remote Repository
```bash
git remote add origin https://github.com/YOUR_USERNAME/AshTha-Love-Website.git
```

Replace `YOUR_USERNAME` with your actual GitHub username!

### Verify Remote Added
```bash
git remote -v
```

You should see your GitHub URL listed.

---

## 🚀 Step 7: Push to GitHub

### Push Your Code
```bash
git push -u origin master
```

Or if using main branch:
```bash
git push -u origin main
```

### Enter GitHub Credentials
- **Username**: Your GitHub username
- **Password**: Your GitHub personal access token (NOT your password!)

**Note**: GitHub no longer accepts passwords. You need a Personal Access Token.

---

## 🔑 Step 8: Create Personal Access Token (If Needed)

If push fails asking for token:

### Create Token on GitHub:
1. Go to: https://github.com/settings/tokens
2. Click **"Generate new token"** → **"Generate new token (classic)"**
3. Give it a name: `AshTha Project`
4. Select scopes: Check **"repo"** (full control)
5. Click **"Generate token"**
6. **COPY THE TOKEN** (you won't see it again!)

### Use Token as Password
When Git asks for password, paste your token instead.

---

## ✅ Step 9: Verify Upload

### Check GitHub
1. Go to your repository: `https://github.com/YOUR_USERNAME/AshTha-Love-Website`
2. You should see all your files!
3. ✅ Success!

---

## 🔄 Future Updates (After First Push)

### When You Make Changes:

1. **Check what changed**:
```bash
git status
```

2. **Add changed files**:
```bash
git add .
```

3. **Commit changes**:
```bash
git commit -m "Updated gallery photos"
```

4. **Push to GitHub**:
```bash
git push
```

---

## 📋 Complete Command Summary

```bash
# One-time setup
cd C:\xampp\htdocs\AshTha
git init
git config --global user.name "Your Name"
git config --global user.email "your@email.com"

# Add files
git add .
git commit -m "Initial commit"

# Connect to GitHub
git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git

# Push to GitHub
git push -u origin master

# Future updates
git add .
git commit -m "Your message"
git push
```

---

## 🔒 Security Notes

### Files NOT Pushed to GitHub (in .gitignore):
- ✅ `db/config.php` (contains database password)
- ✅ `ADMIN_ACCESS.txt` (contains admin credentials)
- ✅ `DATABASE_CREDENTIALS.txt` (sensitive info)

### Files INCLUDED:
- ✅ `db/config.sample.php` (template without passwords)
- ✅ All HTML, CSS, JS files
- ✅ Images in assets/images/
- ✅ Database schema (ashtha_love.sql)

---

## 🆘 Troubleshooting

### Error: "git is not recognized"
**Solution**: Install Git from https://git-scm.com/downloads

### Error: "Permission denied"
**Solution**: Use Personal Access Token instead of password

### Error: "Repository not found"
**Solution**: Check repository URL is correct

### Error: "Failed to push"
**Solution**: 
```bash
git pull origin master --allow-unrelated-histories
git push origin master
```

### Want to Remove a File from Git?
```bash
git rm --cached filename
git commit -m "Removed file"
git push
```

---

## 🎯 Quick Start (Copy-Paste Commands)

Replace `YOUR_USERNAME` and `YOUR_REPO` with your details:

```bash
cd C:\xampp\htdocs\AshTha
git init
git add .
git commit -m "Initial commit: AshTha anniversary website"
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO.git
git push -u origin master
```

---

## 📱 Using GitHub Desktop (Alternative)

If you prefer GUI instead of commands:

1. Download **GitHub Desktop**: https://desktop.github.com/
2. Install and login
3. Click **"Add"** → **"Add existing repository"**
4. Select your folder: `C:\xampp\htdocs\AshTha`
5. Click **"Publish repository"**
6. Choose **Private** repository
7. Click **"Publish"**
8. Done! ✅

---

## 🌟 After Pushing to GitHub

### Deploy to Vercel from GitHub:
1. Go to: https://vercel.com/
2. Click **"Add New Project"**
3. Select **"Import Git Repository"**
4. Choose your GitHub repository
5. Click **"Deploy"**
6. Done! Your site is live!

### Benefits of GitHub:
- ✅ Version control (track all changes)
- ✅ Backup of your code
- ✅ Easy deployment to Vercel/Netlify
- ✅ Collaborate if needed
- ✅ Professional portfolio piece

---

## ✅ Success Checklist

- [ ] Git installed and configured
- [ ] GitHub account created
- [ ] Repository created on GitHub
- [ ] Git initialized in project folder
- [ ] Files added and committed
- [ ] Remote repository connected
- [ ] Code pushed to GitHub
- [ ] Verified files on GitHub website

---

**You're ready to push to GitHub! Follow the steps above and let me know if you get stuck.** 🚀
