#!/usr/bin/env bash
# Manual deploy: merge the current branch into main and push. GitHub Pages builds main.
set -euo pipefail
cd "$(dirname "$0")/.."
branch=$(git branch --show-current)
[ -z "$(git status --porcelain)" ] || { echo "Commit or stash changes first." >&2; exit 1; }
scripts/test.sh
if [ "$branch" != main ]; then
  git checkout main
  git merge --no-ff "$branch"
fi
git push origin main
echo "Pushed. Pages will rebuild: https://sushantpadha.github.io"
