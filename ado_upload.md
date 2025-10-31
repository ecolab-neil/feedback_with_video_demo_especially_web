# Azure DevOps (ADO) Upload Procedure

This guide explains how to upload this Flutter project to Azure DevOps repositories.

## Prerequisites

1. **Azure DevOps account** - Create one at https://dev.azure.com
2. **Git installed** - Check with `git --version`
3. **Azure DevOps CLI (optional)** - For easier authentication

---

## Method 1: Using Azure DevOps Web Interface (Recommended)

### Step 1: Create Repository in Azure DevOps

1. Go to https://dev.azure.com
2. Sign in or create an account
3. Click **New project** or select an existing organization
4. Fill in project details:
   - **Project name**: `feedback_with_video_demo_especially_web` (or your preferred name)
   - **Description**: "Flutter screen recording demo app"
   - **Visibility**: Private or Public
   - **Version control**: **Git** (default)
   - **Work item process**: Choose Agile, Scrum, or Basic
5. Click **Create**

### Step 2: Get Repository URL

After creating the project:

1. Go to **Repos** → **Files**
2. If the repository is empty, Azure DevOps will show you commands
3. Copy the repository URL (looks like):
   ```
   https://dev.azure.com/{organization}/{project}/_git/{repository}
   ```
   Or if you have a custom domain:
   ```
   https://{organization}@dev.azure.com/{organization}/{project}/_git/{repository}
   ```

### Step 3: Initialize Git Locally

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
**/doc/apianity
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

# Androidjan Studio will place build artifacts here
/android/app/debug
/android/app/profile
/android/app/release
EOF

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Flutter screen recording demo app"

# Rename branch to main (if needed)
git branch -M main
```

### Step 4: Connect and Push to Azure DevOps

```bash
# Add Azure DevOps remote (replace with your actual URL)
git remote add origin https://dev.azure.com/{organization}/{project}/_git/{repository}

# Push to Azure DevOps
git push -u origin main
```

**You will be prompted for credentials:**
- **Username**: Your Azure DevOps username or email
- **Password**: Use a **Personal Access Token (PAT)** - see below for how to create one

---

## Method 2: Using Personal Access Token (PAT)

### Step 1: Create Personal Access Token

1. Go to Azure DevOps → Click your profile icon (top right)
2. Select **Security** or go directly to: https://dev.azure.com/{organization}/_usersSettings/tokens
3. Click **New Token**
4. Configure token:
   - **Name**: `Flutter Project Upload`
   - **Organization**: Select your organization
   - **Expiration**: Choose expiration (recommend 90 days or custom)
   - **Scopes**: Select **Code (read & write)**
5. Click **Create**
6. **Copy the token immediately** (you won't see it again!)

### Step 2: Use Token for Authentication

When prompted for password during `git push`, paste the Personal Access Token.

**To avoid entering it every time:**

```bash
# Store credentials (Git will prompt once)
git config --global credential.helper osxkeychain  # macOS
# or
git config --global credential.helper wincred      # Windows
# or
git config --global credential.helper cache        # Linux
```

---

## Method 3: Using Azure DevOps CLI

### Step 1: Install Azure DevOps CLI

**macOS:**
```bash
brew install azure-cli
```

**Linux:**
```bash
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
```

**Windows:**
Download from: https://aka.ms/installazurecliwindows

### Step 2: Authenticate

```bash
# Login
az login

# Configure DevOps extension
az extension add --name azure-devops

# Set default organization
az devops configure --defaults organization=https://dev.azure.com/{organization}
```

### Step 3: Create Repository and Push

```bash
# Navigate to project
cd /Users/warnene/code/feedback_with_video_demo_especially_web

# Initialize git (if not already)
git init
git add .
git commit -m "Initial commit: Flutter screen recording demo app"

# Create repository in Azure DevOps
az repos create --name feedback_with_video_demo_especially_web --project {project-name}

# Add remote and push
git remote add origin https://dev.azure.com/{organization}/{project}/_git/feedback_with_video_demo_especially_web
git push -u origin main
```

---

## Method 4: Using SSH Authentication

### Step 1: Generate SSH Key

```bash
# Generate SSH key
ssh-keygen -t rsa -b 4096 -C "your_email@example.com"

# Start ssh-agent
eval "$(ssh-agent -s)"

# Add key to ssh-agent
ssh-add ~/.ssh/id_rsa

# Display public key
cat ~/.ssh/id_rsa.pub
```

### Step 2: Add SSH Key to Azure DevOps

1. Go to Azure DevOps → User Settings → SSH Public Keys
2. Click **New Key**
3. Paste your public key
4. Give it a name and save

### Step 3: Use SSH URL

```bash
# Add remote with SSH URL
git remote add origin git@ssh.dev.azure.com:v3/{organization}/{project}/{repository}

# Push
git push -u origin main
```

---

## Verify Upload

After pushing, verify:

1. Go to Azure DevOps → Your Project → Repos → Files
2. Check that all files are present
3. Verify the commit appears in **Commits** view

---

## Future Updates

To push future changes:

```bash
# Stage changes
git add .

# Commit changes
git commit -m "Your commit message here"

# Push to Azure DevOps
git push
```

---

## Common Issues

### Authentication Fails

**Solution**: Use Personal Access Token instead of password

1. Create PAT (see Method 2 above)
2. Use PAT as password when prompted
3. Or use SSH authentication (Method 4)

### Repository Already Exists

If repository was initialized on Azure DevOps:

```bash
# Pull existing content first
git pull origin main --allow-unrelated-histories

# Resolve conflicts if any
# Then push
git push origin main
```

### Permission Denied

**Check:**
1. Your account has permissions in the project
2. Project admin has granted you access
3. You're using the correct repository URL

**Request access:**
- Go to Project Settings → Permissions
- Or contact project administrator

### Large Files

Azure DevOps has file size limits:
- **Individual file**: 100MB limit
- **Repository**: Varies by tier

**For large files, use:**
- Git LFS (Large File Storage)
- Or exclude from repository

---

## Azure DevOps Features

After uploading, you can use:

1. **Pull Requests**: Create PRs for code review
2. **Pipelines**: Set up CI/CD (YAML or Classic)
3. **Boards**: Track work items and bugs
4. **Wiki**: Document your project
5. **Artifacts**: Store build outputs

---

## Setting Up CI/CD Pipeline (Optional)

### Create Basic Pipeline

1. Go to **Pipelines** → **New Pipeline**
2. Select **Azure Repos Git** (or your source)
3. Select your repository
4. Choose **Starter pipeline** or **Flutter** template
5. Edit YAML:

```yaml
trigger:
- main

pool:
  vmImage: 'macos-latest'  # or 'ubuntu-latest'

steps:
- task: UseFlutter@0
  inputs:
    channel: 'stable'

- script: |
    flutter pub get
    flutter analyze
    flutter test
  displayName: 'Run tests'

- script: |
    flutter build web --release
  displayName: 'Build web'
```

6. Save and run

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

# Clone existing repository
git clone https://dev.azure.com/{organization}/{project}/_git/{repository}
```

---

## Repository URL Format

Azure DevOps repository URLs follow this pattern:

**HTTPS:**
```
https://dev.azure.com/{organization}/{project}/_git/{repository}
```

**SSH:**
```
git@ssh.dev.azure.com:v3/{organization}/{project}/{repository}
```

**With Custom Domain:**
```
https://{organization}@dev.azure.com/{organization}/{project}/_git/{repository}
```

---

## Need Help?

- **Azure DevOps Docs**: https://docs.microsoft.com/azure/devops
- **Git Documentation**: https://git-scm.com/doc
- **Flutter CI/CD**: https://docs.flutter.dev/deployment/ci-cd

