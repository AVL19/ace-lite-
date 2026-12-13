#!/usr/bin/env bash
set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OS_NAME="$(uname -s)"

has_valid_python() {
  command -v "$1" >/dev/null 2>&1 && "$1" -c 'import sys; sys.exit(0 if sys.version_info >= (3, 10) else 1)' >/dev/null 2>&1
}

echo "=========================================="
echo "  Installing ACE Lite (Standalone CLI)"
echo "=========================================="

if ! has_valid_python python3; then
  echo "[1/3] Python 3.10+ not found. Installing Python 3.13..."
  if [[ "$OS_NAME" == "Darwin" ]]; then
    if command -v brew >/dev/null 2>&1; then
      brew install python@3.13
    else
      PKG_TMP="/tmp/python-3.13.18-macos11.pkg"
      curl -fSL "https://www.python.org/ftp/python/3.13.18/python-3.13.18-macos11.pkg" -o "$PKG_TMP"
      sudo installer -pkg "$PKG_TMP" -target /
      rm -f "$PKG_TMP"
    fi
  elif command -v apt-get >/dev/null 2>&1; then
    sudo apt-get update && sudo apt-get install -y python3
  elif command -v dnf >/dev/null 2>&1; then
    sudo dnf install -y python3
  elif command -v pacman >/dev/null 2>&1; then
    sudo pacman -Sy --noconfirm python
  elif command -v zypper >/dev/null 2>&1; then
    sudo zypper install -y python3
  fi
else
  echo "[1/3] Python 3.10+ already installed."
fi

echo "[2/3] Installing ace to ~/.local/bin..."
mkdir -p "$HOME/.local/bin"
cp "$DIR/ace" "$HOME/.local/bin/ace"
chmod +x "$HOME/.local/bin/ace"

for RC in "$HOME/.zshrc" "$HOME/.bashrc"; do
  if [[ -f "$RC" ]] && ! grep -q '\.local/bin' "$RC"; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$RC"
  fi
done

echo "[3/3] Creating Desktop shortcut..."
if [[ -d "$HOME/Desktop" ]]; then
  if [[ "$OS_NAME" == "Darwin" ]]; then
    printf '#!/usr/bin/env bash\nexec "$HOME/.local/bin/ace"\n' > "$HOME/Desktop/ACE Lite.command"
    chmod +x "$HOME/Desktop/ACE Lite.command"
  else
    cat > "$HOME/Desktop/ACE Lite.desktop" << DESK
[Desktop Entry]
Type=Application
Name=ACE Lite
Comment=Launch ACE Lite CLI
Exec=$HOME/.local/bin/ace
Terminal=true
Categories=Utility;
DESK
    chmod +x "$HOME/Desktop/ACE Lite.desktop"
  fi
fi

echo "=========================================="
echo "  ACE Lite installed! (< 0.1 MB)"
echo "=========================================="
read -r -p "Do you want to open ACE Lite now? [Y/n]: " LAUNCH
if [[ ! "$LAUNCH" =~ ^[Nn]$ ]]; then
  exec "$HOME/.local/bin/ace"
fi
