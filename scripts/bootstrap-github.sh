#!/usr/bin/env bash
# Creates a public GitHub repo and seeds workflow run history for the Dawn recording.
# Usage: ./scripts/bootstrap-github.sh YOUR_GITHUB_USERNAME/metrics-relay-fixture
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

REMOTE="${1:-}"
if [[ -z "$REMOTE" ]]; then
  echo "Usage: $0 <github-owner>/metrics-relay-fixture"
  exit 1
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "GitHub CLI (gh) is required. Install and run: gh auth login"
  exit 1
fi

if [[ ! -d .git ]]; then
  "$ROOT/scripts/init-fixture-git.sh"
fi

gh repo create "${REMOTE##*/}" --public --source=. --remote=origin --push=false 2>/dev/null || \
  git remote add origin "https://github.com/${REMOTE}.git" 2>/dev/null || \
  git remote set-url origin "https://github.com/${REMOTE}.git"

# GitHub Environments (production + staging for dry run later)
gh api "repos/${REMOTE}/environments/production" -X PUT -f wait_timer=0 >/dev/null || true
gh api "repos/${REMOTE}/environments/staging" -X PUT -f wait_timer=0 >/dev/null || true

git push -u origin main
git push -u origin release/stabilization

echo ""
echo "Seeding overlapping production deploys (empty commits)..."
git checkout release/stabilization
git commit --allow-empty -m "chore: trigger stabilization production deploy (fixture)"
git push origin release/stabilization

git checkout main
git commit --allow-empty -m "chore: trigger main production deploy (fixture)"
git push origin main

echo ""
echo "Open: https://github.com/${REMOTE}/actions"
echo "You should see Deploy production runs from both branches."