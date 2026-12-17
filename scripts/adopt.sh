#!/usr/bin/env bash
# Antigravity Cockpit (son-skills) - Environment Adoption Script (macOS / Linux / WSL / Git Bash)
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
GEMINI_DIR="${HOME}/.gemini"
SKILLS_TARGET="${GEMINI_DIR}/config/skills"
PLUGINS_TARGET="${GEMINI_DIR}/config/plugins"
PDF_OUT_DIR="${HOME}/Documents/Antigravity-PDFs"

OS_RAW="$(uname -s 2>/dev/null || echo Unknown)"
case "$OS_RAW" in
  Darwin)               OS_LABEL="macOS" ;;
  Linux)
    if grep -qi microsoft /proc/version 2>/dev/null; then
      OS_LABEL="Windows WSL (Linux)"
    else
      OS_LABEL="Linux"
    fi
    ;;
  MINGW*|MSYS*|CYGWIN*) OS_LABEL="Windows (Git Bash)" ;;
  *)                    OS_LABEL="$OS_RAW" ;;
esac

echo "=========================================================="
echo "   ANTIGRAVITY COCKPIT (son-skills) - ENVIRONMENT ADOPTION"
echo "=========================================================="
echo "Detected OS       : $OS_LABEL"
echo "Source Repository : $REPO_DIR"
echo "Target Directory  : $GEMINI_DIR"

mkdir -p "$SKILLS_TARGET" "$PLUGINS_TARGET" "$PDF_OUT_DIR"

echo "[1/3] Installing Global Rules (GEMINI.md)..."
if [ -f "$GEMINI_DIR/GEMINI.md" ]; then
  BACKUP_PATH="$GEMINI_DIR/GEMINI.md.bak.$(date +%Y%m%d%H%M%S)"
  cp -f "$GEMINI_DIR/GEMINI.md" "$BACKUP_PATH"
  echo "      Backup saved -> $BACKUP_PATH"
fi
cp -f "$REPO_DIR/GEMINI.md" "$GEMINI_DIR/GEMINI.md"

echo "[2/3] Installing Curated Global Skills..."
if command -v rsync >/dev/null 2>&1; then
  rsync -a "$REPO_DIR/config/skills/" "$SKILLS_TARGET/"
else
  cp -R "$REPO_DIR/config/skills/." "$SKILLS_TARGET/"
fi

echo "[3/3] Installing Plugins..."
if command -v rsync >/dev/null 2>&1; then
  rsync -a "$REPO_DIR/config/plugins/" "$PLUGINS_TARGET/"
else
  cp -R "$REPO_DIR/config/plugins/." "$PLUGINS_TARGET/"
fi

SKILL_DIRS="$(find "$SKILLS_TARGET" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')"
PLUGIN_DIRS="$(find "$PLUGINS_TARGET" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')"
TOTAL_SKILLS="$(find "$SKILLS_TARGET" "$PLUGINS_TARGET" -name "SKILL.md" | wc -l | tr -d ' ')"

echo "=========================================================="
echo " [SUCCESS] Antigravity Cockpit adopted on $OS_LABEL!"
echo " - Global Rules  : $GEMINI_DIR/GEMINI.md"
echo " - Skill Folders : $SKILL_DIRS"
echo " - Plugins       : $PLUGIN_DIRS"
echo " - Total Skills  : $TOTAL_SKILLS (SKILL.md)"
echo " - PDF Output    : $PDF_OUT_DIR"
echo "=========================================================="
