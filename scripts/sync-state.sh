#!/usr/bin/env bash
# 把本仓库的 state/ 同步到私有仓库并推送
# 用法: bash scripts/sync-state.sh ../ai-learning-coach-private
set -euo pipefail

PRIVATE_DIR="${1:-../ai-learning-coach-private}"
SRC="$(cd "$(dirname "$0")/.." && pwd)/state"

[ -d "$PRIVATE_DIR/.git" ] || { echo "找不到私有仓库: $PRIVATE_DIR"; exit 1; }
[ -d "$SRC" ] || { echo "找不到 state/: $SRC"; exit 1; }

mkdir -p "$PRIVATE_DIR/state"
rsync -a --delete \
  --exclude '.git' --exclude 'README.md' --exclude 'Web/' \
  "$SRC/" "$PRIVATE_DIR/state/"

cd "$PRIVATE_DIR"
git add -A
if git diff --cached --quiet; then
  echo "无变更，跳过提交"
else
  git commit -m "sync: 学习进度快照 $(date +%Y-%m-%d)"
  git push origin main
fi
