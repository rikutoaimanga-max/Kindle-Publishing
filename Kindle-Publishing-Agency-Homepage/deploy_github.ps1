$ErrorActionPreference = "Stop"

Write-Host "Starting deployment to GitHub..."

# Initialize Git if not already
if (-not (Test-Path .git)) {
    Write-Host "Initializing Git repository..."
    git init
} else {
    Write-Host "Git repository already initialized."
}

# Configure User (if needed, locally for this repo)
# git config user.name "Your Name"
# git config user.email "you@example.com"

# Add all files
Write-Host "Staging files..."
git add .

# Commit
Write-Host "Committing files..."
try {
    git commit -m "Deploy to GitHub"
} catch {
    Write-Host "Nothing to commit or commit failed (might be clean)."
}

# Branch rename
Write-Host "Ensuring branch is 'main'..."
git branch -M main

# Remote setup
Write-Host "Configuring remote 'origin'..."
try {
    git remote remove origin
} catch {
    # Ignore error if origin doesn't exist
}
git remote add origin https://github.com/rikutoaimanga-max/Kindle-Publishing

# Push
Write-Host "Pushing to GitHub..."
Write-Host "NOTE: A browser window or authentication dialog may appear. Please check your taskbar."
git push -u origin main

Write-Host "Deployment script finished."
