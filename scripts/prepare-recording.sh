#!/usr/bin/env bash
# Reset repo to broken baseline (deliverables/input 1–4) for task 160t1354 recording.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
D="$ROOT/deliverables"
DESKTOP_D="${HOME}/Desktop/deliverables-160t1354"
BRANCH="${1:-fix/single-production-path}"
if [[ -z "$BRANCH" || "$BRANCH" == *"#"* || "$BRANCH" == "@"* ]]; then
  echo "Usage: $0 [branch-name]   (default: fix/single-production-path)"
  echo "Do not paste shell comments (# ...) as the branch name."
  exit 1
fi

mkdir -p "$D"
for f in "input 1.yml" "input 2.yml" "input 3.md" "input 4.md"; do
  if [[ ! -f "$D/$f" && -f "$DESKTOP_D/$f" ]]; then
    cp "$DESKTOP_D/$f" "$D/$f"
  fi
  if [[ ! -f "$D/$f" ]]; then
    git show a951a41:"deliverables/$f" > "$D/$f" 2>/dev/null || true
  fi
  [[ -f "$D/$f" ]] || { echo "Missing $D/$f (copy inputs to Desktop/deliverables-160t1354)"; exit 1; }
done

git checkout -B "$BRANCH"

cp "$D/input 1.yml" "$ROOT/.github/workflows/deploy-production-main.yml"
cp "$D/input 2.yml" "$ROOT/.github/workflows/deploy-production-stabilization.yml"
rm -f "$ROOT/.github/workflows/deploy-production.yml"

cp "$D/input 3.md" "$ROOT/docs/release-notes-draft.md"
cp "$D/input 4.md" "$ROOT/docs/branch-comparison.md"
rm -f "$ROOT/docs/release-runbook.md"

# Broken runtime on main (stabilization fixes land on camera via edits).
sed -i '' 's/"1.4.2-hotfix.1"/"1.4.0"/g; s/8000/5000/g' "$ROOT/src/config.js" 2>/dev/null || true
perl -i -pe 's/appVersion: process\.env\.APP_VERSION \|\| "[^"]+"/appVersion: process.env.APP_VERSION || "1.4.0"/' "$ROOT/src/config.js"
perl -i -pe 's/upstreamTimeoutMs: Number\(process\.env\.UPSTREAM_TIMEOUT_MS\) \|\| \d+/upstreamTimeoutMs: Number(process.env.UPSTREAM_TIMEOUT_MS) || 5000/' "$ROOT/src/config.js"
perl -i -pe 's/"version": "[^"]+"/"version": "1.4.0"/' "$ROOT/package.json"

echo "Recording baseline ready on branch $BRANCH"
echo "  workflows: deploy-production-main.yml + deploy-production-stabilization.yml (both -> production)"
echo "  app version 1.4.0, timeout 5000"
echo "Next: gh auth switch -u cleometungstentitawin-sys && git pe"
echo "PR: https://github.com/cleometungstentitawin-sys/metrics-relay-fixture/pulls"