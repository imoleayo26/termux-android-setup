#!/bin/bash

# Termux Android Environment Setup Script
# By PEMTS Brothers - Peter Talabi
# This script automates the installation of a full Android development environment on Termux.

echo "🔧 PEMTS Brothers - Termux Android Setup 🔧"
echo "Starting the automated setup..."

# Phase 1: Update and Install Dependencies
echo "[1/4] Updating packages and installing dependencies..."
pkg update -y && pkg upgrade -y
pkg install -y openjdk-21 wget unzip android-tools

# Phase 2: Setup Android SDK Directory
echo "[2/4] Setting up Android SDK directory..."
mkdir -p ~/android-sdk
cd ~/android-sdk

# Download and extract Android Command Line Tools
echo "Downloading Android Command Line Tools..."
wget https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip
unzip commandlinetools-linux-*.zip

# Create the required directory structure
mkdir -p cmdline-tools/latest
mv cmdline-tools/* cmdline-tools/latest/

# Phase 3: Environment Configuration
echo "[3/4] Configuring environment variables..."

# Add Android paths to ~/.bashrc
echo '' >> ~/.bashrc
echo '# Android SDK Paths' >> ~/.bashrc
echo 'export ANDROID_HOME=$HOME/android-sdk' >> ~/.bashrc
echo 'export PATH=$PATH:$ANDROID_HOME/cmdline-tools/latest/bin' >> ~/.bashrc
echo '# Note: platform-tools is not added to PATH to avoid conflict with Termux android-tools' >> ~/.bashrc

# Reload the shell configuration
source ~/.bashrc

# Phase 4: Install SDK Packages
echo "[4/4] Installing essential Android SDK packages (this may take a while)..."
yes | sdkmanager --sdk_root=$ANDROID_HOME "platform-tools" "build-tools;34.0.0" "platforms;android-34"

echo "✅ Setup complete! 🎉"
echo ""
echo "Quick verification commands:"
echo "  - Java: java -version"
echo "  - ADB:  adb version"
echo "  - SDK:  sdkmanager --list --sdk_root=\$ANDROID_HOME | grep Installed"
echo ""
echo "Remember to run 'source ~/.bashrc' or restart Termux session if needed."
