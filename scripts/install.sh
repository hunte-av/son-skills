#!/usr/bin/env bash
# One-line installer for macOS & Linux:
#   curl -fsSL https://raw.githubusercontent.com/hunte-av/son-skills/main/scripts/install.sh | bash
set -euo pipefail

REPO_URL="https://github.com/hunte-av/son-skills.git"
INSTALL_DIR="${HOME}/.antigravity-son-skills"

if ! command -v git >/dev/null 2>&1; then
  echo "[ERROR] git is not installed. Please install git first (macOS: xcode-select --install)."
  exit 1
fi

if [ -d "$INSTALL_DIR/.git" ]; then
  echo "Updating existing repository in $INSTALL_DIR..."
  git -C "$INSTALL_DIR" pull --ff-only
else
  echo "Cloning $REPO_URL into $INSTALL_DIR..."
  git clone --depth 1 "$REPO_URL" "$INSTALL_DIR"
fi

bash "$INSTALL_DIR/scripts/adopt.sh"
