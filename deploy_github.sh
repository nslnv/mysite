#!/usr/bin/env bash
set -euo pipefail

# Usage: ./deploy_github.sh [repo-name] [public|private]
REPO_NAME="${1:-nikita-site}"
VISIBILITY="${2:-public}"

if ! command -v git >/dev/null; then
  echo "Требуется git. Установите и повторите." >&2; exit 1
fi
if ! command -v gh >/dev/null; then
  echo "Требуется GitHub CLI (gh). Установите: https://cli.github.com/ и выполните 'gh auth login'." >&2; exit 1
fi

git init
git add .
git commit -m "Initial commit: сайт Никиты Соленова"
gh repo create "$REPO_NAME" --source=. --remote=origin --"$VISIBILITY" --push

echo "Репозиторий создан и загружен. Откройте Actions — начнётся автодеплой в GitHub Pages."
gh repo view "$REPO_NAME" --web || true
