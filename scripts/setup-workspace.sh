#!/bin/bash
set -e

REPO_DIR="${REPO_DIR:-$HOME/.openclaw/workspace/openclaw-multi-agen}"
TARGET_WORKSPACE="${TARGET_WORKSPACE:-$HOME/.openclaw/workspace}"

mkdir -p "$TARGET_WORKSPACE"
mkdir -p "$REPO_DIR/memory" "$REPO_DIR/tasks" "$REPO_DIR/systems" "$REPO_DIR/business" "$REPO_DIR/local/utama" "$REPO_DIR/local/teknis"

for file in AGENTS.md USER.md MEMORY.md TOOLS.md HEARTBEAT.md; do
  if [ -f "$REPO_DIR/$file" ]; then
    ln -sf "$REPO_DIR/$file" "$TARGET_WORKSPACE/$file"
  fi
done

mkdir -p "$TARGET_WORKSPACE/memory" "$TARGET_WORKSPACE/tasks" "$TARGET_WORKSPACE/systems" "$TARGET_WORKSPACE/business" "$TARGET_WORKSPACE/local"

for dir in memory tasks systems business; do
  rm -rf "$TARGET_WORKSPACE/$dir"
  ln -sf "$REPO_DIR/$dir" "$TARGET_WORKSPACE/$dir"
done

echo "Workspace linked to shared memory repo: $REPO_DIR"
