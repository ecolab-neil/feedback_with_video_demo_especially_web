# GitHub Upload Procedure

This guide explains how to upload this Flutter project to GitHub.

## Prerequisites

1. **GitHub account** - Create one at https://github.com
2. **Git installed** - Check with `git --version`
3. **GitHub CLI (optional)** - For easier authentication

## Method 1: Using GitHub CLI (Recommended)

### Step 1: Install GitHub CLI (if not already installed)

**macOS:**
```bash
brew install gh
```

**Linux:**
```bash
sudo apt install gh
# or
sudo yum install gh
```

**Windows:**
Download from: https://cli.github.com/

### Step 2: Authenticate

```bash
gh auth login
```

Follow the prompts to authenticate via browser.

### Step 3: Create Repository and Push

```bash
# Navigate to project directory
cd /Users/warnene/code/feedback_with_video_demo_especially_web

# Initialize git (if not already done)
git init

# Create .gitignore if it doesn't exist
cat > .gitignore << 'EOF'
# Miscellaneous
*.class
*.log
*.pyc
*.swp
.DS_Store
.atom/
.buildlog/
.history
.svn/
migrate_working_dir/

# IntelliJ related
*.iml
*.ipr
*.iws
.idea/

# The .vscode folder contains launch configuration and tasks you configure in
# VS Code which you may wish to be included in version control, so this line
# is commented out by default.
#.vscode/

# Flutter/Dart/Pub related
**/doc/api/
**/ios/Flutter/.last_build_id
.dart_tool/
.flutter-plugins
.flutter-plugins-dependencies
.packages
.pub-cache/
.pub/
/build/

# Symbolication related
app.*.symbols

# Obfuscation related
app.*.map.json

# Android Studio will place build artifacts here
/android/app/debug
/android/app/profile
/android/app/release
EOF

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Flutter screen recording demo app"

# Create repository on GitHub and push
gh repo create feedback_with_video_demo_especially_web --public --source=. --remote=origin --push
```

**For private repository:**
```bash
gh repo create feedback_with_video_demo_especially_web --private --source=. --remote=origin --push
```

---

## Method 2: Using GitHub Web Interface

### Step 1: Create Repository on GitHub

1. Go to https://github.com/new
2. Repository name: `feedback_with_video_demo_especially_web`
3. Choose **Public** or **Private**
4. **Do NOT** initialize with README, .gitignore, or license (we already have files)
5. Click **Create repository**

### Step 2: Initialize Git Locally

```bash
# Navigate to project directory
cd /Users/warnene/code/feedback_with_video_demo_especially_web

# Initialize git (if not already done)
git init

# Create .gitignore (same as Method 1)
cat > .gitignore << 'EOF'
# Miscellaneous
*.class
*.log
*.pyc
*.swp
.DS_Store
.atom/
.buildlog/
.history
.svn/
migrate_working_dir/

# IntelliJ related
*.iml
*.ipr
*.iws
.idea/

# The .vscode folder contains launch configuration and tasks you configure in
# VS Code which you may wish to be included in version control, so this line
# is commented out by default.
#.vscode/

# Flutter/Dart/Pub related
**/doc/api/
**/ios/Flutter/.last_build_id
.dart_tool/
.flutter-plugins
.flutter-plugins-dependencies
.packages
.pub-cache/
.pub/
/build/

# Symbolication related
app.*.symbols

# Obfuscation related
app.*.map.json

# Android Studio will place build artifacts here
/android/app/debug
/android/app/profile
/android/app/release
EOF

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Flutter screen recording demo app"
```

### Step 3: Connect to GitHub and Push

GitHub will show you commands after creating the repo. Use these:

```bash
# Add remote (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/feedback_with_video_demo_especially_web.git

# Rename branch to main (if needed)
git branch -M main

# Push to GitHub
git push -u origin main
```

**For SSH (if you have SSH keys set up):**
```bash
git remote add origin git@github.com:YOUR_USERNAME/feedback_with_video_demo_especially_web.git
git branch -M main
git push -u origin main
```

---

## Method 3: Using Git GUI Tools

### GitHub Desktop

1. Download from: https://desktop.github.com/
2. Install and sign in with your GitHub account
3. File → Add Local Repository
4. Select project folder
5. Publish repository

### VS Code / Cursor

1. Open the project in VS Code/Cursor
2. Source Control panel (Ctrl+Shift+G / Cmd+Shift+G)
3. Click "Publish to GitHub"
4. Follow the prompts

---

## Verify Upload

After pushing, verify the upload:

1. Go to: `https://github.com/YOUR_USERNAME/feedback_with_video_demo_especially_web`
2. Check that all files are present
3. Verify the commit message appears

---

## Future Updates

To push future changes:

```bash
# Stage changes
git add .

# Commit changes
git commit -m "Your commit message here"

# Push to GitHub
git push
```

---

## Common Issues

### Authentication Required

If you get authentication errors:

**Option 1: Use Personal Access Token**
1. Go to GitHub → Settings → Developer settings → Personal access tokens
2. Generate new token with `repo` scope
3. Use token as password when prompted

**Option 2: Set up SSH keys**
```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your_email@example.com"

# Add to ssh-agent
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

# Copy public key
cat ~/.ssh/id_ed25519.pub

# Add to GitHub → Settings → SSH and GPG keys
```

### Large Files

If you accidentally commit large files:

```bash
# Remove from git history (use git filter-branch or BFG Repo-Cleaner)
# Or use Git LFS for large files
git lfs install
git lfs track "*.largefile"
```

### Existing Repository

If the repository already exists on GitHub:

```bash
# Pull existing content first
git pull origin main --allow-unrelated-histories

# Resolve any conflicts, then push
git push origin main
```

---

## Repository Settings (Optional)

After uploading, consider:

1. **Add description**: Go to repository → Settings → Edit description
2. **Add topics/tags**: Click "Add topics" on repository page
3. **Set up branch protection**: Settings → Branches
4. **Enable GitHub Actions**: For CI/CD if needed
5. **Add collaborators**: Settings → Collaborators

---

## Quick Reference

```bash
# Check status
git status

# View commits
git log

# View remote
git remote -v

# Update from remote
git pull

# Push to remote
git push
```

