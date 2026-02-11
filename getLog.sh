#!/bin/bash

# Define variables (replace with your actual IDs and log details)
DOWNLOAD_DIR="/Users/person/AEMCS-CDN-Log-Analysis-Tooling/ELK/logs/publish"
ENV_ID="1234567"
SERVICE="publish" # or publish, dispatcher, etc.
LOG_TYPE="cdn" # or aemaccess, requestlog, etc.

# Optional: specify number of days (default is 1)
DAYS=1

# Ensure download directory exists
mkdir -p "$DOWNLOAD_DIR"

# Navigate to the correct directory if needed and run the command
cd "$DOWNLOAD_DIR"

# Execute the download command
aio cloudmanager:environment:download-logs $ENV_ID $SERVICE $LOG_TYPE $DAYS >> ~/aio-download.log 2>&1
