#!/bin/bash
set -e

REPO_DIR="${REPO_DIR:-$HOME/.openclaw/workspace/openclaw-multi-agen}"
BRANCH="${BRANCH:-main}"
AGENT_NAME="${AGENT_NAME:-default}"
TARGET_WORKSPACE="${TARGET_WORKSPACE:-$HOME/.openclaw/workspace}"

cd "$REPO_DIR"

echo "[full-sync] pull latest"
git pull origin "$BRANCH" --rebase || {
  echo "[full-sync] pull failed, trying stash + retry"
  git stash || true
  git pull origin "$BRANCH" --rebase
  git stash pop || true
}

echo "[full-sync] relink workspace"
"$REPO_DIR/scripts/setup-workspace.sh"

echo "[full-sync] done for agent: $AGENT_NAME"
