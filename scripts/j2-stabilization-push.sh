#!/usr/bin/env bash
# J2: align release/stabilization with expert/main and push (no vim, no merge conflicts).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [[ -d deliverables ]]; then
  DEST="${HOME}/Desktop/deliverables-160t1354"
  mkdir -p "$DEST"
  cp -R deliverables/. "$DEST/" 2>/dev/null || true
  rm -rf deliverables
fi

git fetch expert
git checkout release/stabilization
git merge --abort 2>/dev/null || true
git reset --hard expert/main
git push expert release/stabilization --force-with-lease
git checkout fix/single-production-path-take3 2>/dev/null || git checkout -

echo "OK: release/stabilization matches expert/main; staging workflow should run on push."