#!/bin/bash
set -e

echo "Installing mini-screen-recorder..."

# Install dependencies
if ! command -v brew &>/dev/null; then
    echo "Homebrew required. Install from https://brew.sh"
    exit 1
fi

if ! command -v ffmpeg &>/dev/null; then
    echo "Installing ffmpeg..."
    brew install ffmpeg
fi

if ! [ -d "/Applications/SwiftBar.app" ]; then
    echo "Installing SwiftBar..."
    brew install --cask swiftbar
fi

# Create plugins directory
mkdir -p ~/Library/Application\ Support/SwiftBar/Plugins

# Download plugin
curl -fsSL -o ~/Library/Application\ Support/SwiftBar/Plugins/screen-recorder.1d.sh \
    https://raw.githubusercontent.com/hanxiao/mini-screen-recorder/main/screen-recorder.1d.sh
chmod +x ~/Library/Application\ Support/SwiftBar/Plugins/screen-recorder.1d.sh

# Disable screenshot thumbnail for instant save
defaults write com.apple.screencapture show-thumbnail -bool false

# Start SwiftBar
open -a SwiftBar

echo "Done! Click 🎬 in menu bar to record."
