#!/usr/bin/env bash
# Push using gh token. Default repo: cleometungstentitawin-sys (expert). Override with METRICS_RELAY_GITHUB.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
REPO="${METRICS_RELAY_GITHUB:-cleometungstentitawin-sys/metrics-relay-fixture}"
BRANCH="$(git branch --show-current)"
OWNER="${REPO%%/*}"

if [[ -z "$BRANCH" || "$BRANCH" == *"#"* ]]; then
  echo "Invalid branch '$BRANCH'. Run: git checkout fix/single-production-path"
  exit 1
fi

LOGIN="$(gh api user -q .login 2>/dev/null || true)"
if [[ "$LOGIN" != "$OWNER" ]]; then
  echo "gh active account is '$LOGIN' but repo is $REPO."
  echo "Run: gh auth switch -u $OWNER"
  exit 1
fi

TOKEN="$(gh auth token)"
URL="https://x-access-token:${TOKEN}@github.com/${REPO}.git"
echo "Pushing branch $BRANCH to $REPO (gh user $LOGIN)..."
git push "$URL" "HEAD:refs/heads/${BRANCH}" "$@"