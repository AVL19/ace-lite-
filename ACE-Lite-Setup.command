#!/usr/bin/env bash
set -e
echo "Downloading ACE Lite (< 0.1 MB)..."
TARGET="$HOME/.ace-lite"
mkdir -p "$TARGET"
BASE="[https://raw.githubusercontent.com/AVL19/ace-lite-/main](https://raw.githubusercontent.com/AVL19/ace-lite-/main)"
for f in ace install.sh uninstall.sh version.json; do
  curl -fSL "$BASE/$f" -o "$TARGET/$f"
done
chmod +x "$TARGET/ace" "$TARGET/install.sh" "$TARGET/uninstall.sh"
bash "$TARGET/install.sh"
