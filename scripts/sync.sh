#!/bin/bash
set -e

REPO_DIR="${REPO_DIR:-$HOME/.openclaw/workspace/openclaw-multi-agen}"
BRANCH="${BRANCH:-main}"
AGENT_NAME="${AGENT_NAME:-default}"

cd "$REPO_DIR"

echo "[sync] pulling latest from origin/$BRANCH"
git pull origin "$BRANCH" --rebase || {
  echo "[sync] pull failed, trying stash + retry"
  git stash || true
  git pull origin "$BRANCH" --rebase
  git stash pop || true
}

echo "[sync] sync complete"
