#!/bin/bash

# Zero-Cost Cloud Project - Setup Script
# This script initializes the entire environment

set -e  # Exit on any error

# Logging function
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> ../activity-logs/ACTIVITY_LOG.txt
}

log "Starting Zero-Cost Cloud Project Setup"

# Step 1: Verify directories
log "Verifying directory structure..."
for dir in /opt/zero-cloud-app /var/log/zero-cloud-app /backup/zero-cloud-app; do
    if [ -d "$dir" ]; then
        log "✓ Directory exists: $dir"
    else
        log "✗ Directory missing: $dir - Creating..."
        sudo mkdir -p "$dir"
    fi
done

# Step 2: Verify users
log "Verifying Linux users..."
for user in cloudops appuser backupuser; do
    if id "$user" &>/dev/null; then
        log "✓ User exists: $user"
    else
        log "✗ User missing: $user - Creating..."
        sudo useradd -m -s /bin/bash "$user"
    fi
done

# Step 3: Check permissions
log "Verifying permissions..."
sudo chown -R cloudops:cloudops /opt/zero-cloud-app
sudo chown -R appuser:appuser /opt/zero-cloud-app/www
sudo chmod 755 /opt/zero-cloud-app

# Step 4: Install dependencies
log "Installing required packages..."
sudo apt-get update -qq
sudo apt-get install -y git curl wget sed grep

# Step 5: Initialize git repository
log "Initializing version control..."
if [ ! -d ".git" ]; then
    git init
    git config user.email "cloudops@zero-cloud.local"
    git config user.name "Cloud Ops Engineer"
fi

# Step 6: Create .gitignore
log "Creating .gitignore..."
cat > ../.gitignore << 'GITIGNORE'
*.log
*.tmp
*.bak
.DS_Store
*.swp
activity-logs/*.txt
backup-data/*
screenshots/*
GITIGNORE

# Step 7: Initial commit
log "Creating initial git commit..."
git add -A 2>/dev/null || true
git commit -m "Initial project setup" 2>/dev/null || true

# Step 8: Create deployment history
log "Creating deployment history..."
touch ../docs/DEPLOYMENT_HISTORY.txt

log "Setup Complete! ✓"
log "Environment ready for application deployment"
