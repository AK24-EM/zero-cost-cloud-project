#!/bin/bash

set -e

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1"
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> ../activity-logs/ACTIVITY_LOG.txt
}

log "Starting deployment process..."

# Step 1: Copy website files
log "Deploying website files..."
sudo cp -r ../website-source/* /opt/zero-cloud-app/www/
sudo chown -R appuser:appuser /opt/zero-cloud-app/www
sudo chmod 755 /opt/zero-cloud-app/www/*

# Step 2: Set up application configuration
log "Setting up application configuration..."
cat > /tmp/app-config.conf << 'CONFIG'
APP_NAME=Zero-Cost-Cloud-App
APP_VERSION=1.0.0
APP_USER=appuser
APP_PORT=8080
LOG_LEVEL=INFO
CONFIG

sudo cp /tmp/app-config.conf /opt/zero-cloud-app/config/
sudo chown root:cloudops /opt/zero-cloud-app/config/app-config.conf
sudo chmod 640 /opt/zero-cloud-app/config/app-config.conf

# Step 3: Initialize application
log "Initializing application..."
sudo touch /var/log/zero-cloud-app/access.log
sudo touch /var/log/zero-cloud-app/error.log
sudo chown appuser:appuser /var/log/zero-cloud-app/*.log

log "Deployment complete! ✓"
echo "$(date): Deployment successful" >> ../docs/DEPLOYMENT_HISTORY.txt
