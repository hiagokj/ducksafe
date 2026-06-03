#!/bin/bash
set -e

echo "Installing Flutter SDK..."

# Install dependencies
apt-get update
apt-get install -y git curl wget unzip

# Download Flutter SDK
cd $HOME
git clone https://github.com/flutter/flutter.git --depth 1 -b stable

# Add Flutter to PATH
export PATH="$HOME/flutter/bin:$PATH"

# Run flutter doctor
flutter doctor -v

# Get pub dependencies
cd /workspaces/ducksafe
flutter pub get

echo "✅ Flutter SDK installed and dependencies resolved!"
