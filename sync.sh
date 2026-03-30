#!/usr/bin/env bash
# Claude Code Skills Sync
# Pulls latest skills from jotavede/claude-code-skills into ~/.claude/commands/

set -e

REPO="https://github.com/jotavede/claude-code-skills.git"
CACHE_DIR="$HOME/.claude/skills-cache"
COMMANDS_DIR="$HOME/.claude/commands"
LOG="$HOME/.claude/skills-sync.log"

log() {
  echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG"
}

mkdir -p "$COMMANDS_DIR"

if [ -d "$CACHE_DIR/.git" ]; then
  log "Updating skills from GitHub..."
  cd "$CACHE_DIR"
  git pull --quiet origin main >> "$LOG" 2>&1 && log "Skills updated." || log "Already up to date."
else
  log "Cloning skills repository..."
  mkdir -p "$CACHE_DIR"
  git clone --quiet "$REPO" "$CACHE_DIR" >> "$LOG" 2>&1
  log "Skills cloned."
fi

# Copy all .md files preserving category subdirs
for category in tools workflows agents; do
  src="$CACHE_DIR/skills/$category"
  dest="$COMMANDS_DIR/$category"
  if [ -d "$src" ]; then
    mkdir -p "$dest"
    cp -u "$src"/*.md "$dest/" 2>/dev/null && log "Synced: $category" || true
  fi
done

log "Sync complete. Skills available in: $COMMANDS_DIR"
