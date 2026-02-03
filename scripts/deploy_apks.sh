#!/bin/bash

# Define colors for output
GREEN='\033[0;32m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== Starting Optimized Deployment for IDX ===${NC}"

# 1. Clean Environment (Critical for IDX Space)
echo -e "${GREEN}1. Cleaning workspace to free space...${NC}"
flutter clean
rm -rf deploy
mkdir -p deploy

# 2. Get Dependencies
echo -e "${GREEN}2. Fetching dependencies...${NC}"
flutter pub get

# 3. Build Production APK
echo -e "${GREEN}3. Building Production APK...${NC}"
# Using release mode and prod flavor
flutter build apk --flavor prod -t lib/main_prod.dart --release

# Check if build succeeded
if [ ! -f "build/app/outputs/flutter-apk/app-prod-release.apk" ]; then
    echo "Error: Build failed! APK not found."
    exit 1
fi

# 4. Prepare Deployment
echo -e "${GREEN}4. Preparing deployment...${NC}"
cp build/app/outputs/flutter-apk/app-prod-release.apk deploy/Guardian_App_Latest.apk

# 5. Push to GitHub
echo -e "${GREEN}5. Pushing to GitHub...${NC}"
# Configure git if needed (optional, assumes user is already logged in or configured)
git config --global user.email "idx-builder@example.com"
git config --global user.name "IDX Builder"

git add deploy/Guardian_App_Latest.apk
git commit -m "Deploy: New Release Build [$(date)]"
git push origin main

echo -e "${GREEN}=== Deployment Success! ===${NC}"
echo "Download your APK at: https://github.com/omna25data-afk/qlm_guardian_app/blob/main/deploy/Guardian_App_Latest.apk"
