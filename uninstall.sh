#!/usr/bin/env bash
set -e
echo "Removing ACE Lite binaries, Desktop shortcut, and config..."
rm -f "$HOME/.local/bin/ace" "$HOME/.local/bin/aceplorer.py"
rm -f "$HOME/Desktop/ACE Lite.command" "$HOME/Desktop/ACE Lite.desktop"
rm -rf "$HOME/.config/ace" "$HOME/.ace-lite" "$HOME/.ace-ai"
echo "✓ ACE Lite uninstalled cleanly."
