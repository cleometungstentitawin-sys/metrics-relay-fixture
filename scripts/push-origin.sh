#!/usr/bin/env bash
# Push current branch using gh token (avoids wrong SSH key). Default: namanjain2202/metrics-relay-fixture
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
REPO="${METRICS_RELAY_GITHUB:-namanjain2202/metrics-relay-fixture}"
BRANCH="${1:-$(git branch --show-current)}"
OWNER="${REPO%%/*}"

if [[ "$BRANCH" == *"#"* || "$BRANCH" == "#" ]]; then
  echo "Invalid branch '$BRANCH'. Run: git checkout fix/single-production-path"
  exit 1
fi

LOGIN="$(gh api user -q .login 2>/dev/null || true)"
if [[ "$LOGIN" != "$OWNER" ]]; then
  echo "gh active account is '$LOGIN' but repo is $REPO (owner must be '$OWNER')."
  echo "Run: gh auth switch -u $OWNER"
  exit 1
fi

TOKEN="$(gh auth token)"
URL="https://x-access-token:${TOKEN}@github.com/${REPO}.git"
echo "Pushing $BRANCH to $REPO (gh user $LOGIN)..."
git push "$URL" "HEAD:refs/heads/${BRANCH}" "${@:2}"