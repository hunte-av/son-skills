#!/usr/bin/env bash
# Antigravity Cockpit - Universal Environment Adoption Script (Linux / macOS / WSL)
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
GEMINI_DIR="$HOME/.gemini"

echo "=========================================================="
echo "     ANTIGRAVITY COCKPIT - ENVIRONMENT ADOPTION           "
echo "=========================================================="
echo "Source Repository : $REPO_DIR"
echo "Target Directory  : $GEMINI_DIR"

mkdir -p "$GEMINI_DIR/config/skills"
mkdir -p "$GEMINI_DIR/config/plugins"

echo "[1/3] Installing Global Rules (GEMINI.md)..."
if [ -f "$GEMINI_DIR/GEMINI.md" ]; then
  cp -f "$GEMINI_DIR/GEMINI.md" "$GEMINI_DIR/GEMINI.md.bak.$(date +%Y%m%d%H%M%S)"
fi
cp -f "$REPO_DIR/GEMINI.md" "$GEMINI_DIR/GEMINI.md"

echo "[2/3] Installing Curated Global Skills..."
cp -rf "$REPO_DIR/config/skills/"* "$GEMINI_DIR/config/skills/"

echo "[3/3] Installing Plugins..."
cp -rf "$REPO_DIR/config/plugins/"* "$GEMINI_DIR/config/plugins/"

echo "=========================================================="
echo " [SUCCESS] Antigravity Cockpit adopted successfully!"
echo " - Global Rules : ~/.gemini/GEMINI.md"
echo " - Skills       : $(ls -1 "$GEMINI_DIR/config/skills" | wc -l) skill folders"
echo " - Plugins      : $(ls -1 "$GEMINI_DIR/config/plugins" | wc -l) plugin folders"
echo "=========================================================="
